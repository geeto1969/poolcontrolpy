#!/usr/bin/env bash
# Runs once, inside the container, after it is created.
#
# About devcontainer.json, which cannot hold comments:
# - UV_PROJECT_ENVIRONMENT is outside the workspace, so a .venv on the host is
#   never used or changed.
# - CLAUDE_CONFIG_DIR also puts .claude.json in the volume. Without it, part of
#   Claude Code's sign-in is lost on a rebuild.
# - DISABLE_AUTOUPDATER keeps Claude Code at the version set in the Dockerfile.
# - Extensions with a minus sign are ones the image adds and this project leaves out.
set -euo pipefail

# Docker can create a new volume owned by root.
sudo chown "$(id -u):$(id -g)" "$CLAUDE_CONFIG_DIR"

# On Windows, the project folder appears to belong to root, and Git refuses to
# work in a folder owned by someone else. Trust this one folder.
sudo git config --system --add safe.directory "$PWD"

# Docker Desktop on Windows remembers which Linux user created a file. If that was
# root, in another container, nothing can be created here.
if [[ ! -w . ]]; then
    echo "ERROR    $(id -un) can't create files in this folder, because another user owns it. To fix that, run:" >&2
    echo "         sudo chown -R $(id -un) . && bash .devcontainer/post-create.sh" >&2
    exit 1
fi

# A new project has no uv.lock yet, so create it. After that, use exactly what it lists.
if [[ -f uv.lock ]]; then uv sync --locked; else uv sync; fi

# Turn on the checks that run on each commit. This also replaces a hook installed on
# Windows, which can't run here. It needs sudo because pre-commit changes the hook's
# permissions, and on Windows the hook appears to belong to root.
if [[ ! -e .git ]]; then
    echo "WARNING  no Git repository yet. After 'git init', run: pre-commit install"
elif ! command -v pre-commit >/dev/null; then
    echo "WARNING  pre-commit is not in .devcontainer/Dockerfile, so no checks run on commit here."
else
    sudo env "PATH=$PATH" pre-commit install
fi
