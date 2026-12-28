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

uv sync --locked
