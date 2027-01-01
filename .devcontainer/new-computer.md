# Set up a computer for development containers

Do this once on each computer, before you open a project in its container.

By default, VS Code shares the computer's SSH keys and GitHub login with every container. Any program in the container can then use them, including a package you install or Claude Code. The container's settings hide them, but **only the computer can withhold them**. So the aim is that the computer has nothing to share except a limited token.

**What protects your GitHub account is step 4, replacing the saved login.** The VS Code settings in step 1 don't: with all three in place, VS Code still hands the saved login to any program in the container that asks for it.

## On Windows: work in Ubuntu

WSL 2 is the part of Windows that runs Linux. Ubuntu is the Linux used here. Keep new projects in Ubuntu's own folders, such as `~/src`: files there are faster in a container, and scripts stay runnable. Projects that are already in a Windows folder can stay there.

1. In the Windows command prompt, run `wsl --list --verbose`. It should list `Ubuntu` with version 2. If it doesn't, run `wsl --install -d Ubuntu`, and restart Windows if it asks.
2. In Docker Desktop, under Settings, Resources, WSL integration, turn on **Ubuntu** and apply.
3. In the Windows command prompt, run `wsl -d Ubuntu`. Everything from here on is in Ubuntu. First run `cd ~`, because Ubuntu may open in a Windows folder.
4. Run `docker version`. It should show a part called `Server`.
5. Ubuntu doesn't know the name and email that Git uses in Windows. Set them before you create a container, which copies them:

   ```bash
   git config --global user.name "YOUR NAME"
   git config --global user.email "YOUR EMAIL"
   ```

6. Install the [GitHub CLI](https://github.com/cli/cli/blob/trunk/docs/install_linux.md), the program `gh`. You sign in with it in step 5 below.

To open a project, go to its folder in Ubuntu and run `code .`, then choose **Reopen in Container**.

Windows and Ubuntu each have their own SSH agent and saved logins. Do steps 2 and 4 below in both.

## 1. VS Code settings

Press F1, choose **Preferences: Open User Settings (JSON)**, and add these lines. They must be in your user settings: a project can't set them for you.

```json
"dev.containers.gitCredentialHelperConfigLocation": "none",
"github.gitAuthentication": false,
"git.terminalAuthentication": false
```

They only stop Git in the container from using your computer's login by itself. They don't protect the login: VS Code still gives it to any other program that asks. Step 4 is what protects it.

## 2. SSH keys

An SSH agent is a program that keeps your unlocked SSH keys ready for use. VS Code shares it with containers, and has no setting to stop that. Never leave the key of a server loaded in it.

- See what is loaded, on the computer: `ssh-add -l`
- Remove one key: `ssh-add -d PATH-TO-THE-KEY`. Remove all: `ssh-add -D`

The key file stays where it is. `ssh` can still use it without the agent, and asks for its passphrase if it has one. If the key comes back by itself, look for `AddKeysToAgent` in your SSH configuration, or for a password manager that acts as an SSH agent.

## 3. The dev token

Each computer gets its own fine-grained token, so that you can withdraw one without touching the others. Only that token goes in a container. Review and merge in the browser.

It needs exactly this on GitHub:

| Setting | Value |
| --- | --- |
| Resource owner | Your personal account |
| Repository access | **Only select repositories**: the projects you work on with this computer, and `project-template` if you run `copier update` there |
| Contents | Read and write (to push) |
| Pull requests | Read and write |
| Issues | Read and write (also for labels and statuses) |
| Workflows | Read and write (to push changes in `.github/workflows`, which template updates can contain) |
| Actions | Read-only (to see why a check failed) |
| Metadata | Read-only (GitHub adds it by itself) |
| Everything else, such as Administration, Secrets and Environments | No access |

Also give it an expiration date. A token that can push can also merge a pull request, so "review and merge in the browser" is an agreement, not something GitHub enforces.

## 4. The GitHub login saved on the computer

**Until you replace this login, any program in the container can get it from VS Code, even with the settings from step 1.** It usually reaches everything your account can. Afterwards, VS Code can hand over only the dev token.

### First check what else uses it

Don't change anything yet. On the computer:

1. See which program keeps the login: `git config --show-origin --get-regexp "^credential"`. `manager` is Git Credential Manager, the usual one on Windows. `osxkeychain` is the Mac's keychain. `gh auth git-credential` is the GitHub CLI.
2. See which accounts it has:
   - Git Credential Manager: `git credential-manager github list`
   - Mac: open Keychain Access and search for `github.com`
   - GitHub CLI: `gh auth status`
3. Think of every other repository on this computer, such as those for work. In each, `git remote -v` shows its address. Those starting with `https://github.com/` use a saved login. Those starting with `git@` use an SSH key, and are not affected.

Then choose:

| What you found | What to do |
| --- | --- |
| Only your personal account, only for these projects | Replace it, as below |
| Your personal account, also for other personal repositories | Replace it. The dev token must include those repositories, or Git on this computer can't reach them any more. |
| Your personal account and a separate work account | Replace only the personal one. Then read "If you can't separate them", because the work login stays available to containers. |
| One account for both, or you aren't sure | Change nothing. Read "If you can't separate them". |

### Replace only your personal account's login

1. Remove it:
   - **Git Credential Manager:** `git credential-manager github logout YOUR-PERSONAL-ACCOUNT`. Run the `list` command again: any other account must still be there.
   - **Mac keychain:** in Keychain Access, open each `github.com` entry and look at its account name. Delete only the one with your personal account. If there is no account name, or you can't tell, stop.
   - **GitHub CLI:** `gh auth logout --hostname github.com --user YOUR-PERSONAL-ACCOUNT`
2. If you still want to use Git on the computer itself, sign in again with the dev token, never through the browser. In Git Credential Manager, run `git credential-manager github login` and choose **Token**. On a Mac, the next `git pull` asks: enter your account name, and the token as the password. In the GitHub CLI, run `gh auth login` and choose **Paste an authentication token**.
3. Check that your other repositories still work: run `git fetch` in one of them.

If you skip step 2, a GitHub sign-in window may open when VS Code connects to a container, because the check asks for a login. Close it. Don't sign in there.

### If you can't separate them

This is so when one account or one saved login serves both, or when a work login has to stay on this computer. VS Code can hand any of them to a container.

- **Best:** make a separate user account on the computer, for example under Settings, Accounts on Windows, and use it only for these projects. It has its own saved logins, SSH agent and VS Code settings. Do the steps on this page there, with only the dev token.
- **Or:** use another computer for these projects.
- **Otherwise**, leave the login as it is and know the risk: a program in the container may get that login, with everything it reaches. The check keeps warning, and it is right. If the login belongs to an employer, ask them first.

## 5. Sign in, and check

Run `gh auth login`. Choose GitHub.com, HTTPS and **Paste an authentication token**, and paste the dev token. It may ask whether to authenticate Git with your GitHub credentials. The answer depends on where you are:

| Where | Answer | Why |
| --- | --- | --- |
| In Ubuntu on Windows, once per computer | Yes | Nothing else tells Git there to use this sign-in |
| In a container, once per project | No | The container's settings already do |

Each container has its own sign-in, which is kept in a Docker volume, so it survives a rebuild. The token is stored there as readable text, which is another reason to limit it.

Each time VS Code connects, a check runs in a terminal. To run it yourself:

```bash
bash .devcontainer/check-sign-ins.sh
```

It should end with `RESULT   nothing found`. It never shows a token. What it can't do:

- It looks once. A key you load afterwards is available at once.
- It sees only the GitHub login VS Code offers first, not a second account.
- It accepts any fine-grained token from your computer. It can tell whether that is the one this container uses, but not what the token may do.
- It doesn't look at Docker logins or GPG keys, which VS Code can share too.
