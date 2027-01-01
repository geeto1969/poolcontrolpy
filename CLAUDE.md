# poolcontrolpy

Package for accessing nodejs-poolController

Visibility: public

## Rules

- Anyone can read this repository. Never add `secrets.sops.env`, real hostnames, IP addresses, home details or personal data, even encrypted.
- Do not change the `Visibility:` line. Kevin changes it, by running `copier update`.
- Work on a branch and open a pull request. Never merge it; Kevin merges.
- As soon as Kevin says that a pull request is merged, and before the next step, delete its branch as `/prepare-change` describes under "After merging". Don't ask first, but keep the branch if anything in it is not in `main`.
- Before any change beyond a small documentation fix, run the `prepare-change` skill yourself, as soon as Kevin has agreed to the work and before editing a file. Don't wait for him to type it. If the change isn't routine, show him the plan and wait for his approval.
- Never ask for, print or write a real password, token or key.
- GitHub issues are the backlog: every later task, open question and known problem is an issue, in the repository where the change will be made. Check for an existing issue first. Label it `waiting` if it depends on a date or an event.
- Issue statuses show where work stands. Todo means Kevin has chosen it to do next: only he sets it. Never assign an issue to a person, because GitHub then moves it from Backlog to Todo.
- Never close an issue, or set it to Done, Not planned or Duplicate, unless Kevin has said so in this conversation. His saying that the finished work works is enough. Issues you create only for testing are the exception.
- Tick a to-do box in an issue as soon as that item is done and checked, without being asked. Leave the box empty if it isn't, or if you can't confirm it. Before closing an issue, compare every box with what was done. If an item is unfinished or was dropped, say so and ask Kevin first.
- In a pull request or commit message, never write "close", "fix" or "resolve", in any form, before an issue number, not even in a longer sentence such as "don't close" or "close later". GitHub ignores the rest of the sentence and may close the issue on merging. Link it with `Refs #N`.
- `STATUS.md` describes only the present: current state, temporary measures, and links to the In progress and Todo lists. Say what each linked issue or pull request is, not just its number.
- Progress on an issue is recorded only in that issue, never in `STATUS.md`. When you stop with it unfinished, add a comment: what is done, where it stopped, and the next step.
- `docs/decisions/` explains past choices. Read the relevant record before reversing one.
- `docs/requirements.md` says what the project must do, what it won't do and how we know it works. `docs/design.md` says how it works now. Both are optional. If they exist, a pull request that changes what they describe also updates them. Keep people's names and confidential details out.
- If Kevin starts with one larger planning document, split it: requirements and design into those files, choices into `docs/decisions/`, and tasks, open questions and rollout steps into issues. Show him where each part went before deleting the original.
- This project's own rules are in `.claude/rules/project.md`. Add new ones there. This file and the skills come from the template, and lines added to them conflict with its updates.

## Commands

- Check everything: `./scripts/validate.sh`

## Python

- Run Python, uv and the tests only in the development container (`.devcontainer/`), on a local Docker such as Docker Desktop. Never run them directly on a computer, or on a machine that runs live services.
- Outside the container (`echo "$UV_PROJECT_ENVIRONMENT"` prints nothing) you may read and edit files. `./scripts/validate.sh` skips the Python checks there, with a warning. Leave them to the container or GitHub Actions, and say that you did not run them.
- Never give the container access to Docker itself, such as its socket. That would let it control every other container.
- In the container, use only the GitHub CLI's own sign-in. Never look for or use the computer's SSH agent or GitHub login. If `bash .devcontainer/check-sign-ins.sh` warns, tell Kevin.
- Use uv for everything: `uv add NAME`, `uv run pytest`, `uv run ruff check`. Never edit `uv.lock` by hand.
- Support Python 3.11 and newer. GitHub also tests the oldest version in `pyproject.toml`.
- Other people install this. Merging a new version number publishes it to PyPI, and a published version can never be replaced. Change the number only when Kevin wants a release, and give the reason in the pull request.
- Propose the number: the last part for a fix, the middle for an addition that breaks nothing, the first for anything that could break existing users' code. Before 1.0, a breaking change raises the middle part instead.
- `./scripts/check-breaking.sh` compares the public functions with the last release. It cannot see a function that keeps its name but behaves differently, so think about that yourself.
- Never publish by hand.
