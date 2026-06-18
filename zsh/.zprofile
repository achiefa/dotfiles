# Sourced on LOGIN shells, AFTER /etc/zprofile runs path_helper.
# This is the macOS-correct place to assert PATH *precedence*: path_helper has
# already pushed /usr/bin etc. to the front, so we re-prepend our dirs here.

# Homebrew first (also set in .zshenv for non-login shells; re-asserted here so
# /opt/homebrew/bin wins over /usr/bin on login shells after path_helper).
[[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"

# Personal PATH
export PATH="$HOME/.local/bin:$PATH"
export PATH="$PATH:$HOME/Codes/git-filter-repo"
