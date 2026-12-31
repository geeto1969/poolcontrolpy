# Status: poolcontrolpy

This page describes only the present. Work in progress, later tasks, open questions and known problems are in [the issues](https://github.com/geeto1969/poolcontrolpy/issues). Keep it under one page. Each change updates it in its own pull request. `/wrap-up` records anything that came up outside one.

**Last updated:** 2026-12-31

## Temporary measures

None. Anything closed, turned off or worked around for safety is listed here, with its issue.

## Current state

- A Python library for reading a [nodejs-poolController](https://github.com/tagyoureit/nodejs-poolController). It can check the connection and fetch the configuration.
- Merging a new version number publishes it. [PyPI](https://pypi.org/project/poolcontrolpy/) shows the latest published version, and [CHANGELOG.md](CHANGELOG.md) says what changed.
- It uses uv and the shared project template. `.copier-answers.yml` names the version.
- Development happens in a container, separate from Python on the computer itself. [CONTRIBUTING.md](CONTRIBUTING.md) explains how to open it and sign in to GitHub there. The sign-in survives a rebuild, and a check warns if programs in the container can use the computer's own SSH keys or GitHub login.
- [CONTRIBUTING.md](CONTRIBUTING.md) also explains releases and their one-time setup, which was done on 2026-12-27.

## Issues

- [In progress](https://github.com/geeto1969/poolcontrolpy/issues?q=is%3Aissue%20is%3Aopen%20status%3A%22In%20progress%22): what is being worked on. The latest comment in each issue says where it stands.
- [Todo](https://github.com/geeto1969/poolcontrolpy/issues?q=is%3Aissue%20is%3Aopen%20status%3ATodo): what Kevin has chosen to do next.
