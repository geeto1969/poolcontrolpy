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
2. Install [uv](https://docs.astral.sh/uv/), then use it to install `poolcontrolpy` and its tools:

    ```console
    $ uv sync
    ```

3. Use `git` (or similar) to create a branch for local development and make your changes:

    ```console
    $ git checkout -b name-of-your-bugfix-or-feature
    ```

4. When you're done making changes, run all the checks:

    ```console
    $ ./scripts/validate.sh
    ```

5. Commit your changes and open a pull request.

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
