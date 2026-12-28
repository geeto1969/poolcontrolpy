# The development machine. Every tool has an exact version, so everyone who
# clones this repository gets the same one. uv.lock does the same for the
# Python packages. Renovate proposes new versions; rebuild after merging one.
# The "renovate:" lines tell it where to look. Template updates never change this file.
# After an "@" is the digest: a fingerprint of that version's exact contents.

FROM mcr.microsoft.com/devcontainers/python:3.3.4-3.13-trixie@sha256:5bbf05ac5b550e812a3f7fb3c35c5e99131567f24fdb3e2d29525e5e1c6972a2

# Stop the build if any part of a command fails, such as a download.
SHELL ["/bin/bash", "-euo", "pipefail", "-c"]

COPY --from=ghcr.io/astral-sh/uv:0.14.0@sha256:63f073253f2826c7776cfd6072c08003422c4ada0ed87c7edc734ad2358f2c7f /uv /uvx /usr/local/bin/
COPY --from=koalaman/shellcheck:v0.12.0@sha256:58f379f5dc85dd049c9795f66706745f7cf9c8638f5149f4a5b87c0d42de4149 /bin/shellcheck /usr/local/bin/

# renovate: datasource=github-releases depName=cli/cli extractVersion=^v(?<version>.+)$
ARG GH_VERSION=2.108.0
RUN name="gh_${GH_VERSION}_linux_$(dpkg --print-architecture)"; \
    url="https://github.com/cli/cli/releases/download/v${GH_VERSION}"; \
    cd "$(mktemp -d)"; \
    curl -fsSLO "$url/$name.tar.gz"; \
    curl -fsSL "$url/gh_${GH_VERSION}_checksums.txt" | grep " $name.tar.gz\$" | sha256sum -c -; \
    tar -xzf "$name.tar.gz" -C /usr/local/bin --no-same-owner --strip-components=2 "$name/bin/gh"; \
    rm -r "$PWD"

# Claude Code's own installer. The dev container feature needs Node.js, which
# this image lacks. devcontainer.json turns off self-updating.
# renovate: datasource=npm depName=@anthropic-ai/claude-code
ARG CLAUDE_CODE_VERSION=2.1.358
USER vscode
RUN curl -fsSL https://claude.ai/install.sh | HOME=/home/vscode bash -s "$CLAUDE_CODE_VERSION"

# Runs the checks on each commit. post-create.sh turns them on.
# renovate: datasource=pypi depName=pre-commit
ARG PRE_COMMIT_VERSION=4.7.0
RUN HOME=/home/vscode uv tool install --no-cache "pre-commit==$PRE_COMMIT_VERSION"
USER root
ENV PATH="${PATH}:/home/vscode/.local/bin"
