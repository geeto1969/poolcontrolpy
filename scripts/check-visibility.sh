#!/usr/bin/env bash
# Blocks secret files from Git, according to the "Visibility:" line in CLAUDE.md.
#   ./scripts/check-visibility.sh                    checks files Git is about to commit
#   ./scripts/check-visibility.sh --actual public    also compares with GitHub's setting
set -euo pipefail
cd "$(dirname "$0")/.."

failed=0
fail() { echo "BLOCKED: $*" >&2; failed=1; }

marking="$(sed -n 's/^Visibility:[[:space:]]*//p' CLAUDE.md 2>/dev/null | tr -d '\r' || true)"
case "$marking" in
    private | public) ;;
    *)
        fail "CLAUDE.md needs exactly one line reading 'Visibility: private' or 'Visibility: public'."
        marking="unmarked"
        ;;
esac

if [[ "${1:-}" == "--actual" ]]; then
    if [[ "${2:-}" != "$marking" ]]; then
        fail "CLAUDE.md says '$marking' but GitHub says '${2:-nothing}'."
        if [[ "${2:-}" == "public" ]]; then
            echo "  Make the repository private again now, then replace any secret it ever held." >&2
        fi
    fi
fi

# Without a repository there is nothing more to check. But if there is a .git here or
# in a folder above, and Git can't read it, nothing below would be checked: fail.
if ! problem="$(git ls-files 2>&1 >/dev/null)"; then
    folder="$PWD"
    until [[ -e "$folder/.git" || -z "$folder" ]]; do folder="${folder%/*}"; done
    [[ -e "$folder/.git" ]] || exit "$failed"
    fail "Git can't read this repository, so its files were not checked. Git says:"
    echo "$problem" >&2
    exit 1
fi

# Files that are never allowed, public or private.
while IFS= read -r -d '' file; do
    name="${file##*/}"
    if [[ "/$file" == */secrets/* ]]; then
        fail "$file is in a secrets folder and must never be in Git. Remove it with: git rm --cached '$file'"
        continue
    fi
    case "$name" in
        .env.example) ;;
        .env | .env.* | .htpasswd | acme.json | keys.txt | *.key | *.pem)
            fail "$file must never be in Git. Remove it with: git rm --cached '$file'"
            ;;
        secrets.sops.env)
            if [[ "$marking" != "private" ]]; then
                fail "$file is only allowed in a project marked private (this one is $marking)."
            fi
            # Check the staged copy: every value must be encrypted.
            content="$(git show ":$file")"
            plain="$(grep -vE '^(#|sops_|[[:space:]]*$)|^[^=]+=(ENC\[.*)?$' <<<"$content" || true)"
            if [[ -n "$plain" ]] || ! grep -q '^sops_mac=ENC\[' <<<"$content"; then
                fail "$file is not encrypted. Run ./scripts/secrets.sh save"
            fi
            ;;
    esac
done < <(git ls-files -z)

# In a public project the history matters too, because anyone can read it.
if [[ "$marking" == "public" || "${2:-}" == "public" ]]; then
    if ! found="$(git log --all --format=%h -- 'secrets.sops.env' '**/secrets.sops.env')"; then
        fail "Git can't read this repository's history, so it was not checked."
    elif [[ -n "$found" ]]; then
        fail "secrets.sops.env is in this repository's history. Do not publish it; start a new repository."
    fi
fi

exit "$failed"
