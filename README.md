# Dotfiles

Personal dotfiles managed with symlinks. Structure and workflow adapted from a
template ([wusche1/dotfiles](https://github.com/wusche1/dotfiles), itself based
on [vossenwout/pookie-dotfiles](https://github.com/vossenwout/pookie-dotfiles)),
with my own existing config merged in.

## Installation

```bash
git clone https://github.com/achiefa/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

`install.sh` backs up any existing target to `<file>.backup.<timestamp>` and
then symlinks the repo version over it. It is idempotent — re-running skips
targets that are already linked here, and never merges at install time (the
repo files already contain everything).

## Structure

```
dotfiles/
├── install.sh            # Backup-then-symlink installer
├── zsh/.zshrc .zshenv    # oh-my-zsh + p10k, aliases, functions
├── git/.gitconfig        # identity + osxkeychain credential helper
├── tmux/.tmux.conf       # Kanagawa theme, C-Space prefix, F12 nested toggle
├── nvim/                 # LazyVim config
├── iterm2/               # Kanagawa color preset (imported manually)
├── vscode/settings.json  # editor + Copilot + LaTeX/CMake + Claude Code
├── claude/               # Claude Code settings, rules, agents, skills
├── scripts/              # tmux-worktree, tmux-sessions, setup-remote.sh
└── secrets/              # age-encrypted env files (none committed yet)
```

## How it works

Symlinks point from your home directory into this repo, so edits in either
place are reflected in both. Anything the installer would overwrite is first
backed up with a timestamp suffix, so nothing is lost.

iTerm2 is the terminal; its config is a binary plist and is **not** symlinked —
see `iterm2/README.md` to import the Kanagawa theme once.

## Remote development

`remote user@host [-p port] [-i key]` (defined in `zsh/.zshrc`) copies your SSH
key over, clones+pulls this repo on the remote, runs `scripts/setup-remote.sh`
+ `install.sh`, then attaches a tmux session. Press **F12** to toggle the local
tmux prefix off so `C-Space` passes through to the remote tmux.

## Secrets

`secrets/*.env.age` are age-encrypted to your SSH key and decrypted into
`~/.secrets/` by the installer. Create `~/.secrets/*.env`, then run
`secrets/encrypt.sh` to (re-)encrypt and commit the `.age` files. No secrets are
committed in this repo yet.
