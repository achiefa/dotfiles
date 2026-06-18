# Sourced by ALL zsh invocations (interactive and non-interactive)
# Keep this minimal - only PATH and essential environment variables

# Rust / cargo (kept from your existing setup)
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

# Homebrew (macOS) — for non-login shells (scripts). Login shells re-assert in
# ~/.zprofile after path_helper to guarantee /opt/homebrew/bin beats /usr/bin.
[[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"

# Secrets
[ -f ~/.secrets/personal.env ] && source ~/.secrets/personal.env
export CLAUDE_ENV_FILE=~/.secrets/claude.env

# Personal config
# export WANDB_ENTITY="<your-wandb-entity>"   # set if/when you use Weights & Biases

# Editor: only set to nvim once it's installed (you currently use VS Code)
if command -v nvim >/dev/null 2>&1; then
    export EDITOR=nvim
    export VISUAL=nvim
fi

# Direnv (guarded: only hook if installed)
command -v direnv >/dev/null 2>&1 && eval "$(direnv hook zsh)"

# uv / local bin env file (created by uv installer)
[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"
