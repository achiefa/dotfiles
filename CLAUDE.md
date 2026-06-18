# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

Personal dotfiles, symlink-managed (no stow/nix). Structure adapted from a template ([wusche1/dotfiles](https://github.com/wusche1/dotfiles)); my own existing config is merged into the repo files.

## Commands

- `./install.sh` — Back up each existing target to `<file>.backup.<timestamp>`, then symlink the repo version. Idempotent; skips already-linked targets. No merging happens at install time — the repo files are the source of truth.
- `secrets/encrypt.sh` / `secrets/decrypt.sh` — Encrypt `~/.secrets/*.env` → `secrets/*.env.age` (with your SSH **public** key) / decrypt back (with the **private** key).
- `scripts/setup-remote.sh` — Bootstrap a remote Linux (apt) box: age, git, direnv, uv, zsh, node, claude-code, gh, tmux 3.5a, neovim 0.11.
- nvim formatting: `stylua` (config `nvim/stylua.toml`). No build/test suite — this is config.

## Architecture

- **Merge-at-authoring, not at-install.** The installer is a dumb backup+symlink. Anything that needed to combine the template's features with my existing setup was baked into the repo files when they were created. So if a config needs to change, edit the repo file — don't add merge logic to `install.sh`.
- **Shell split**: `zsh/.zshenv` (all invocations — PATH/env, guarded tool hooks) vs. `zsh/.zshrc` (interactive — oh-my-zsh + Powerlevel10k, aliases, functions). Template aliases/functions are appended at the **end** of `.zshrc` so they take precedence over oh-my-zsh; the p10k prompt at the top is untouched.
- **Guarded env**: `nvim`, `direnv`, and `uv` are referenced in `.zshenv` only behind `command -v`/`-f` guards, because they may not be installed.
- **tmux workflow**: one project = one session (`prefix S`), one feature = one git worktree + window (`prefix W` → `scripts/tmux-worktree`). Prefix `C-Space`; vim `hjkl` nav everywhere. **F12** toggles the local prefix off for nested SSH tmux.
- **iTerm2** is the terminal. Its config is a binary plist and is intentionally **not** symlinked; the repo only ships `iterm2/kanagawa.itermcolors` (imported once via GUI).
- **Secrets**: age-encrypted, keyed to the SSH key. `claude/settings.json` denies reading any secrets path as a guardrail.

## Conventions when editing

- Identity is `achiefa <amedeochiefa@gmail.com>`; GitHub repo `achiefa/dotfiles` (used by `remote()` and `setup-remote.sh`).
- Don't pull the template's `claude/settings.json` `env.PATH` (it hardcodes another user's home dirs).
- Don't disable Copilot in `vscode/settings.json` — the per-language `github.copilot.enable` map is deliberate.
