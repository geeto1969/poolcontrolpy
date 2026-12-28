#!/usr/bin/env bash
# Runs each time VS Code connects: can this container use your computer's own sign-ins?
# Ends with an error if it can, or if something could not be checked. Never prints a token.
#
# It checks, but can't prevent. VS Code offers these sign-ins to every container, and only
# your computer can withhold them: see new-computer.md. It doesn't cover the other things
# VS Code shares, such as Docker logins and GPG keys.
set +x -uo pipefail

warnings=0
unknown=0
good() { echo "ok       $*"; }
warn() { echo "WARNING  $*"; warnings=1; }
unsure() { echo "UNKNOWN  $*"; unknown=1; }
question=$'protocol=https\nhost=github.com\n'
password() { sed -n 's/^password=//p' <<<"$1" | head -1; }
# GitHub starts every fine-grained token with this.
fine_grained() { [[ "$1" == github_pat_* ]]; }

echo "Can this container use your computer's own sign-ins?"

# --- SSH keys. Look for the agent's socket too: an empty SSH_AUTH_SOCK only hides it.
sockets=()
while IFS= read -r -d '' socket; do sockets+=("$socket"); done < <({
    [[ -z "${SSH_AUTH_SOCK:-}" ]] || printf '%s\0' "$SSH_AUTH_SOCK"
    find /tmp /run ~/.ssh -type s -path '*ssh*' -print0 2>/dev/null
} | sort -zu)
keys=""
unclear=""
for socket in ${sockets[@]+"${sockets[@]}"}; do
    said="$(SSH_AUTH_SOCK="$socket" LC_ALL=C timeout 10 ssh-add -l 2>&1)"
    case $? in
        0) keys+="$said"$'\n' ;;
        # No keys, or nothing answers on your computer's side.
        1) [[ "$said" == *"no identities"* || "$said" == *"communication with agent failed"* ]] || unclear=1 ;;
        2) ;; # left over from an earlier connection
        *) unclear=1 ;;
    esac
done
if [[ -n "$keys" ]]; then
    warn "SSH keys: programs here can use these keys from your computer:"
    sort -u <<<"$keys" | sed '/^$/d; s/^/           /'
    echo "         Remove them from your computer's SSH agent: ssh-add -d, or ssh-add -D for all."
elif [[ -n "$unclear" ]]; then
    unsure "SSH keys: an SSH agent is there, but did not give a clear answer."
else
    good "SSH keys: none can be used now. A key you load on your computer later could be."
fi

# --- The container's own GitHub sign-in.
own="$(timeout 20 gh auth token --hostname github.com 2>/dev/null)"
if [[ -z "$own" ]]; then
    good "GitHub, in this container: not signed in. Run 'gh auth login' and paste this computer's dev token."
elif fine_grained "$own"; then
    good "GitHub, in this container: signed in with a fine-grained token."
else
    warn "GitHub, in this container: signed in, but not with a fine-grained token, so it may reach everything"
    echo "         you can. Run 'gh auth logout', then 'gh auth login', and paste this computer's dev token."
fi

# --- What Git would use here. It must not ask anyone.
used="$(password "$(GIT_TERMINAL_PROMPT=0 GIT_ASKPASS=/bin/false timeout 20 git credential fill <<<"$question" 2>/dev/null)")"
if [[ "$used" == "$own" ]]; then
    [[ -z "$own" ]] || good "Git: uses that same sign-in."
elif [[ -z "$used" ]]; then
    unsure "Git: does not get the GitHub CLI's sign-in. Rebuild the container, then look here again."
else
    warn "Git: uses another GitHub login than the GitHub CLI's. Rebuild the container, then look here again."
fi

# --- Your computer's GitHub login. VS Code hands it to any program that asks, even with
# "gitCredentialHelperConfigLocation": "none". So ask, as a program would. Only ask at the
# socket, and never start VS Code's own files in /tmp: one of them replaces its sockets.
sockets=()
while IFS= read -r -d '' socket; do sockets+=("$socket"); done < <({
    [[ -z "${REMOTE_CONTAINERS_IPC:-}" ]] || printf '%s\0' "$REMOTE_CONTAINERS_IPC"
    find /tmp -maxdepth 1 -type s -name 'vscode-remote-containers-ipc-*' -print0 2>/dev/null
} | sort -zu)
request='{"args":["git-credential-helper","get"],"stdin":"protocol=https\nhost=github.com\n\n"}'
# The answer is JSON. This prints Git's part of it, or fails if it isn't what VS Code sends.
read_answer='
import json, sys
answer = json.load(sys.stdin)
if answer["code"] == 0:
    print(answer["stdout"])
elif "terminal prompts disabled" in answer["stderr"] or "could not read" in answer["stderr"]:
    print("no login")
else:
    sys.exit(1)
'
full="" fine="" none="" slow=""
for socket in ${sockets[@]+"${sockets[@]}"}; do
    said="$(curl --silent --fail --max-time 20 --unix-socket "$socket" --data "$request" http://localhost/ 2>/dev/null)"
    [[ $? != 28 ]] || slow=1
    said="$(python3 -I -c "$read_answer" <<<"$said" 2>/dev/null)" || continue
    theirs="$(password "$said")"
    if [[ "$said" == "no login" ]]; then none=1
    elif [[ -z "$theirs" ]]; then continue
    elif fine_grained "$theirs"; then fine="$theirs"
    else full=1; fi
done
if [[ -n "$full" ]]; then
    warn "GitHub, on your computer: programs here can get your computer's GitHub login from VS Code, and it"
    echo "         is not a fine-grained token, so it may reach everything you can."
elif [[ -n "$fine" && "$fine" == "$own" ]]; then
    good "GitHub, on your computer: VS Code hands over only the token this container already has."
elif [[ -n "$fine" ]]; then
    good "GitHub, on your computer: VS Code hands over a fine-grained token. Make sure it is this computer's dev token."
elif [[ -n "$none" ]]; then
    good "GitHub, on your computer: VS Code hands over no login."
elif [[ -n "$slow" ]]; then
    unsure "GitHub, on your computer: no answer in time. If a GitHub sign-in window opened on your computer, close it."
elif ((${#sockets[@]} == 0)) && ! compgen -G "$HOME/.vscode-server*" >/dev/null; then
    good "GitHub, on your computer: VS Code is not connected, so it hands over nothing."
else
    unsure "GitHub, on your computer: VS Code gave no clear answer. A VS Code update may have changed how it answers."
fi

if ((warnings)); then
    echo "RESULT   WARNING: this container can use more than it should. See .devcontainer/new-computer.md"
elif ((unknown)); then
    echo "RESULT   could not check everything. See .devcontainer/new-computer.md"
else
    echo "RESULT   nothing found"
fi
((warnings + unknown == 0))
