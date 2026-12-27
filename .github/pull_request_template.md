## What and why

Linked issue: `Closes #N` only if merging finishes it. `Refs #N` if it still needs a release or a check.

## Type

- [ ] Routine: documentation, tests or a minor update
- [ ] Standard: new feature, bug fix or major update
- [ ] High risk: could break users' code, or changes the release process or how passwords and sign-in are handled

## How it was tested

Paste the command and its result.

## Rollback

How to undo this. A published version can be withdrawn, but not replaced.

## After merging

What Kevin must do or check, or "nothing".

## Before merging

- [ ] `STATUS.md` and `CHANGELOG.md` updated in this pull request, without claiming a release has happened
- [ ] Version number raised only if merging should publish a release
- [ ] Decision record added, if this would be hard to reverse
