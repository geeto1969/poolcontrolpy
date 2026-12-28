# Contributing

Contributions are welcome, and they are greatly appreciated! Every little bit
helps, and credit will always be given.

## Types of Contributions

### Report Bugs

If you are reporting a bug, please include:

* Your operating system name and version.
* Any details about your local setup that might be helpful in troubleshooting.
* Detailed steps to reproduce the bug.

### Fix Bugs

Look through the GitHub issues for bugs. Anything tagged with "bug" and "help
wanted" is open to whoever wants to implement it.

### Implement Features

Look through the GitHub issues for features. Anything tagged with "enhancement"
and "help wanted" is open to whoever wants to implement it.

### Write Documentation

You can never have enough documentation! Please feel free to contribute to any
part of the documentation, such as the official docs, docstrings, or even
on the web in blog posts, articles, and such.

### Submit Feedback

If you are proposing a feature:

* Explain in detail how it would work.
* Keep the scope as narrow as possible, to make it easier to implement.
* Remember that this is a volunteer-driven project, and that contributions
  are welcome :)

## Get Started!

Ready to contribute? Here's how to set up `poolcontrolpy` for local development.

1. Download a copy of `poolcontrolpy` locally.
2. Open it in the development container, as described below. Everything you need is installed there.

3. Use `git` (or similar) to create a branch for local development and make your changes:

    ```console
    $ git checkout -b name-of-your-bugfix-or-feature
    ```

4. When you're done making changes, run all the checks:

    ```console
    $ ./scripts/validate.sh
    ```

5. Commit your changes and open a pull request.

## The Development Container

All development happens in a container, so nothing uses or changes the Python on your own computer.

1. Install Docker, [Visual Studio Code](https://code.visualstudio.com/) and its [Dev Containers extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers).
2. Open the `poolcontrolpy` folder in VS Code. Press F1 and choose **Dev Containers: Reopen in Container**. The first time takes a few minutes.
3. In a VS Code terminal, run `./scripts/validate.sh`. It should end with `RESULT   pass`.

Commit inside the container too, because the checks that run on each commit are installed there. The first commit takes about a minute longer.

Python packages are kept inside the container, not in a `.venv` in the project folder. To use Claude Code, run `claude` and sign in. Its sign-in and settings are kept in the Docker volume `poolcontrolpy-claude-config`, so they survive a rebuild.

To use GitHub, run `gh auth login` in the container once, and paste a fine-grained token that reaches only the repositories you need. Git uses the same sign-in. It is kept in the Docker volume `poolcontrolpy-gh-config`, so it survives a rebuild too. Set up your computer first, as [new-computer.md](https://github.com/geeto1969/poolcontrolpy/blob/main/.devcontainer/new-computer.md) explains: otherwise programs in the container may be able to use your own SSH keys and GitHub login. A check warns about that each time VS Code connects.

`.devcontainer/Dockerfile` sets the exact version of each tool, and `uv.lock` those of the Python packages, so everyone gets the same ones. After a version in the Dockerfile changes, press F1 and choose **Dev Containers: Rebuild Container**.

## Pull Request Guidelines

Before you submit a pull request, check that it meets these guidelines:

1. The pull request should include additional tests if appropriate.
2. If the pull request adds functionality, the docs should be updated.
3. The pull request should work for all currently supported operating systems and versions of Python.

## Releasing

For the maintainer. Merging a pull request that raises the version number in `pyproject.toml` publishes it to PyPI and creates the tag. Any other merge publishes nothing. A published version can be withdrawn, but not replaced.

Once, before the first release this way:

1. On GitHub, under Settings, Environments, create the environment `pypi`, and allow only the branch `main` to use it.
2. On PyPI, under the project's Publishing page, add a trusted publisher for GitHub: this repository, the workflow `release.yml` and the environment `pypi`. No password or token is stored.

## Code of Conduct

Please note that the `poolcontrolpy` project is released with a
Code of Conduct. By contributing to this project you agree to abide by its terms.
