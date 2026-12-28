#!/usr/bin/env bash
# Compares the library's public functions with the last release.
# A breaking change is only a warning until the version number is raised. Then the
# number must be big enough: the first part, or the middle part before 1.0.
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1

no_release() { echo "No release to compare with yet."; exit 0; }
# "No release" must mean that Git worked and found no version tag, or that there is no repository.
if ! tags="$(git tag --list 'v[0-9]*' 2>&1)"; then
    folder="$PWD"
    until [[ -e "$folder/.git" || -z "$folder" ]]; do folder="${folder%/*}"; done
    [[ -e "$folder/.git" ]] || no_release
    echo "Git can't read this repository, so nothing was compared. Git says:"
    echo "$tags"
    exit 1
fi
[[ -n "$tags" ]] || no_release
# A release made after this branch was started doesn't count.
tags="$(git tag --list 'v[0-9]*' --merged HEAD)" || exit 1
[[ -n "$tags" ]] || no_release
tag="$(git describe --tags --abbrev=0 --match 'v[0-9]*')" || exit 1
new="$(uv version --short)" || exit 1
old="${tag#v}"

found="$(uv run --locked griffe check --search src --against "$tag" poolcontrolpy 2>&1)"
case $? in
    0) exit 0 ;;
    1) ;;
    *) echo "$found"; echo "Griffe could not compare with $tag."; exit 1 ;;
esac

echo "Breaking changes since $tag:"
echo "$found"
if [[ "$new" == "$old" ]]; then
    echo "WARNING  the next release must raise the version enough for these."
    exit 0
fi
IFS=. read -r old_first old_middle _ <<<"$old"
IFS=. read -r new_first new_middle _ <<<"$new"
if ((new_first > old_first)) || ((old_first == 0 && new_first == 0 && new_middle > old_middle)); then
    echo "Version $new is a big enough step from $old."
    exit 0
fi
echo "Version $new is too small a step from $old for a breaking change."
exit 1
