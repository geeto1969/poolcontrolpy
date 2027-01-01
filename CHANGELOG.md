# Changelog

Newest first.

## Unreleased

- There is now a fixed place for planning documents: `docs/requirements.md` and `docs/design.md`, both optional. The instructions for setting up a computer explain how to work in Ubuntu on Windows. This comes with project template 1.12.0. Nothing changes for users (#NN)
- Progress on an issue is now recorded only in the issue, so `STATUS.md` no longer goes out of date. Claude reads test results from GitHub in a way its token allows. This comes with project template 1.11.0. Nothing changes for users (#16)
- The Python checks in `./scripts/validate.sh` run only in the development container and on GitHub. Anywhere else, they are skipped with a warning, so the project's code no longer runs directly on a computer. Claude also ticks the to-dos in an issue as they are done. This comes with project template 1.10.1. Nothing changes for users (#15)
- Claude deletes a branch by itself once it is merged, after checking that everything in it is in `main`. This comes with project template 1.9.0. Nothing changes for users (#13)
- Merging a pull request no longer closes an issue by accident: Claude links issues only in a way that can't close them, and asks before closing one. It also plans each change before editing files, without being asked. This comes with project template 1.8.0. Nothing changes for users (#12)
- The GitHub sign-in in the development container survives a rebuild. The container hides the computer's SSH keys, and warns if programs in it can still use them or the computer's GitHub login. This comes with project template 1.6.0. Nothing changes for users (#10)
- The check for secret files now fails when Git can't read the repository. Before, it passed without checking anything. The check for breaking changes had the same fault. Nothing changes for users (#7)
- The development container has pre-commit, so the checks on each commit run there. Nothing changes for users (#7)
- Development now happens in a container with Python 3.13 and uv, replacing an outdated one based on conda. Every tool has an exact version, so everyone gets the same environment. Nothing changes for users (#6)
- This project's own rules for Claude moved to `.claude/rules/project.md`, with project template 1.4.0. Nothing changes for users (#5)
- The pull request template has examples that fit a Python library. Nothing changes for users (#4)

## v0.3.0 (2026-12-27)

- Python 3.11 or newer is now required. Older versions no longer get security fixes (#2)
- Removed the `asyncio` package from what gets installed. It is part of Python itself (#2)
- Moved from Poetry to uv, and from releasing on every merge to releasing only when the version number is raised (#2)
- The documentation is built only on Python 3.13 or newer, which avoids a docutils version with known security problems (#3)

## v0.2.16 (2023-09-22)


## v0.2.15 (2023-09-06)


## v0.2.14 (2023-08-27)


## v0.2.13 (2023-08-25)


## v0.2.12 (2023-08-25)


## v0.2.11 (2023-08-25)


## v0.2.10 (2023-07-20)


## v0.2.9 (2023-07-15)


## v0.2.8 (2023-06-08)


## v0.2.7 (2023-05-25)


## v0.2.6 (2023-05-25)


## v0.2.5 (2023-02-23)


## v0.2.4 (2023-02-11)


## v0.2.3 (2023-02-08)


## v0.2.2 (2023-02-08)


## v0.2.1 (2023-02-07)


## v0.2.0 (2022-08-01)
### Feature
* Add config fetching ([`c3145eb`](https://github.com/geeto1969/poolcontrolpy/commit/c3145eb4d0bb1aa58b428143aba7bbb7fd18a58b))

## v0.1.7 (2022-07-26)


## v0.1.6 (2022-07-26)


## v0.1.5 (2022-07-26)


## v0.1.4 (2022-07-25)


## v0.1.3 (2022-07-24)
### Documentation
* Updated Read the Docs config ([#2](https://github.com/geeto1969/poolcontrolpy/issues/2)) ([`694cb77`](https://github.com/geeto1969/poolcontrolpy/commit/694cb77a0080369ede8a2528c981a3aa0cd2cf80))

## v0.1.2 (2022-07-24)
### Documentation
* Update notebook examples to fix notebook issue ([`7aef112`](https://github.com/geeto1969/poolcontrolpy/commit/7aef112e52362454413579d380a0de02d6555aca))

## v0.1.1 (2022-07-24)
### Documentation
* Add example to notebook ([`cf3f698`](https://github.com/geeto1969/poolcontrolpy/commit/cf3f698a5434c620dc8e641216f50b5c8cff95e0))
* Add basic example to README ([`eb4b9c2`](https://github.com/geeto1969/poolcontrolpy/commit/eb4b9c2137da46d2735146e0d7750f91b6c713fe))

## v0.1.0 (2022-07-23)
### Feature
* Add CI/CD workflow ([`d193abd`](https://github.com/geeto1969/poolcontrolpy/commit/d193abda97a78b45b2f02178778c76637c6e6f41))
* Add Controller and _RequestsHandler classes ([`14c6824`](https://github.com/geeto1969/poolcontrolpy/commit/14c682444d63f13d812bad11e85a14e3aa573e24))

### Fix
* Add init for exception class ([`eda0fa5`](https://github.com/geeto1969/poolcontrolpy/commit/eda0fa5a026f7d0167fba58b8faf1f52b847a86d))

### Documentation
* Changed initial commit version number ([`0d9742b`](https://github.com/geeto1969/poolcontrolpy/commit/0d9742b3cf5b517bf76e909b51694687792629f2))

## v0.0.0 (17/07/2022)

- Repository setup of `poolcontrolpy`!