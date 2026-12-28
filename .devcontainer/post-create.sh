#!/usr/bin/env bash
# Runs once, inside the container, after it is created.
#
# About devcontainer.json, which cannot hold comments:
# - UV_PROJECT_ENVIRONMENT is outside the workspace, so a .venv on the host is
#   never used or changed.
# - CLAUDE_CONFIG_DIR also puts .claude.json in the volume. Without it, part of
#   Claude Code's sign-in is lost on a rebuild.
# - Extensions with a minus sign are ones the image adds and this project leaves out.
set -euo pipefail

# Docker creates a new volume owned by root.
sudo chown "$(id -u):$(id -g)" "$CLAUDE_CONFIG_DIR"

sudo apt-get update
sudo apt-get install -y --no-install-recommends shellcheck

curl -LsSf https://astral.sh/uv/install.sh | sudo env UV_INSTALL_DIR=/usr/local/bin UV_NO_MODIFY_PATH=1 sh

uv sync --locked
