#!/bin/zsh

set -e

DOTFILES_DIR="$(cd "$(dirname "${0}")" && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"

# Back up any existing target (real file OR symlink) to <dest>.backup.<timestamp>,
# then symlink the repo version over it. Idempotent: skips if already linked here.
link() {
    local src="$1"
    local dest="$2"

    if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
        echo "Already linked: $dest"
        return
    fi

    if [ -e "$dest" ] || [ -L "$dest" ]; then
        local backup="$dest.backup.$STAMP"
        mv "$dest" "$backup"
        echo "Backed up $dest -> $backup"
    fi

    mkdir -p "$(dirname "$dest")"
    ln -s "$src" "$dest"
    echo "Linked $src -> $dest"
}

echo "Installing dotfiles from $DOTFILES_DIR..."

# symlink repo to ~/dotfiles (skip if already there)
[[ "$DOTFILES_DIR" != "$HOME/dotfiles" ]] && link "$DOTFILES_DIR" "$HOME/dotfiles"

# zsh
link "$DOTFILES_DIR/zsh/.zshenv" "$HOME/.zshenv"
link "$DOTFILES_DIR/zsh/.zprofile" "$HOME/.zprofile"
link "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"

# git
link "$DOTFILES_DIR/git/.gitconfig" "$HOME/.gitconfig"

# tmux
link "$DOTFILES_DIR/tmux/.tmux.conf" "$HOME/.tmux.conf"

# nvim
link "$DOTFILES_DIR/nvim" "$HOME/.config/nvim"

# claude
link "$DOTFILES_DIR/claude/settings.json" "$HOME/.claude/settings.json"
link "$DOTFILES_DIR/claude/rules" "$HOME/.claude/rules"
link "$DOTFILES_DIR/claude/agents" "$HOME/.claude/agents"
link "$DOTFILES_DIR/claude/skills" "$HOME/.claude/skills"

# vscode
if [[ "$OSTYPE" == "darwin"* ]]; then
    VSCODE_DIR="$HOME/Library/Application Support/Code/User"
else
    VSCODE_DIR="$HOME/.config/Code/User"
fi
link "$DOTFILES_DIR/vscode/settings.json" "$VSCODE_DIR/settings.json"
# vscode-server (for remote SSH connections)
if [ -d "$HOME/.vscode-server/data/User" ]; then
    link "$DOTFILES_DIR/vscode/settings.json" "$HOME/.vscode-server/data/User/settings.json"
fi

# scripts
mkdir -p "$HOME/.local/bin"
link "$DOTFILES_DIR/scripts/tmux-worktree" "$HOME/.local/bin/tmux-worktree"
link "$DOTFILES_DIR/scripts/tmux-sessions" "$HOME/.local/bin/tmux-sessions"
link "$DOTFILES_DIR/scripts/tmux-bind-sessions" "$HOME/.local/bin/tmux-bind-sessions"

# iTerm2: not symlinked (config lives in a binary plist). Import the theme once:
echo ""
echo "iTerm2: import the Kanagawa theme manually (one-time):"
echo "  Settings > Profiles > Colors > Color Presets > Import"
echo "  -> $DOTFILES_DIR/iterm2/kanagawa.itermcolors"
echo "  then select 'Kanagawa' from the Color Presets dropdown."
echo ""

# secrets
if ls "$DOTFILES_DIR/secrets"/*.env.age 1>/dev/null 2>&1; then
    echo "Decrypting secrets..."
    "$DOTFILES_DIR/secrets/decrypt.sh"
else
    echo "No encrypted secrets found. Create ~/.secrets/*.env files and run secrets/encrypt.sh"
    mkdir -p "$HOME/.secrets"
    chmod 700 "$HOME/.secrets"
fi

# git credentials (from GITHUB_TOKEN in secrets)
if [ -f "$HOME/.secrets/personal.env" ]; then
    source "$HOME/.secrets/personal.env"
    if [ -n "$GITHUB_TOKEN" ]; then
        echo "https://token:${GITHUB_TOKEN}@github.com" > "$HOME/.git-credentials"
        chmod 600 "$HOME/.git-credentials"
        echo "Configured git credentials"
    fi
fi

echo "Done!"
