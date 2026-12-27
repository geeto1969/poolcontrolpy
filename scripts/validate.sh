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
while IFS= read -r -d '' script; do
    bash -n "$script" || bad=1
    if command -v shellcheck >/dev/null; then shellcheck --severity=warning "$script" || bad=1; fi
done < <(find scripts -name '*.sh' -print0)
command -v shellcheck >/dev/null || missing shellcheck "detailed shell script checks"
if ((bad)); then fail "shell scripts"; else pass "shell scripts"; fi

if ! command -v uv >/dev/null; then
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
