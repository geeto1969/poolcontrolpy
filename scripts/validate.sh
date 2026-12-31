#!/usr/bin/env bash
# The one command that says pass or fail. Claude must pass it before finishing.
# Keep it fast: it also runs each time Claude stops.
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1

failed=0
pass() { echo "ok       $*"; }
warn() { echo "WARNING  $*"; }
fail() { echo "FAIL     $*"; failed=1; }
# A missing tool is a warning on your computer, but a failure on GitHub.
missing() { if [[ -n "${CI:-}" ]]; then fail "$1 is not installed"; else warn "$1 is not installed; skipped: $2"; fi; }

if ./scripts/check-visibility.sh; then pass "public/private marking and secret files"; else fail "public/private marking and secret files"; fi

bad=0
folders=(scripts)
[[ ! -d .devcontainer ]] || folders+=(.devcontainer)
while IFS= read -r -d '' script; do
    bash -n "$script" || bad=1
    if command -v shellcheck >/dev/null; then shellcheck --severity=warning "$script" || bad=1; fi
done < <(find "${folders[@]}" -name '*.sh' -print0)
command -v shellcheck >/dev/null || missing shellcheck "detailed shell script checks"
if ((bad)); then fail "shell scripts"; else pass "shell scripts"; fi

# On Windows, Git doesn't notice that a script may be run, and GitHub then can't run it.
locked=""
while read -r mode _ _ script; do
    [[ "$mode" != 100644 || "$(head -c 2 "$script" 2>/dev/null)" != "#!" ]] || locked+=" $script"
done < <(git ls-files --stage -- 'scripts/*.sh' 2>/dev/null) # if Git can't read them, the first check failed
[[ -z "$locked" ]] || fail "Git has these scripts as not executable. Run: git add --chmod=+x$locked"

# The container sets UV_PROJECT_ENVIRONMENT, and GitHub sets CI. Anywhere else, the
# project's code must not run, and uv would create a .venv folder here.
if [[ -z "${UV_PROJECT_ENVIRONMENT:-}${CI:-}" ]]; then
    warn "not in the development container; skipped: Python checks. Run this there, or leave them to GitHub"
elif ! command -v uv >/dev/null; then
    missing uv "Python checks"
else
    # Shows the details only when something is wrong.
    check() { local name="$1" out; shift; if out="$("$@" 2>&1)"; then pass "$name"; else echo "$out"; fail "$name"; fi; }
    check "uv.lock matches pyproject.toml" uv lock --check
    check "Ruff finds no mistakes" uv run --locked ruff check
    check "tests" uv run --locked pytest -q
    if ./scripts/check-breaking.sh; then pass "breaking changes"; else fail "breaking changes"; fi
fi

if ((failed)); then
    echo "RESULT   fail"
    exit 1
fi
echo "RESULT   pass"
