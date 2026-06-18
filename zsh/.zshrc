# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="powerlevel10k/powerlevel10k"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/opt/homebrew/Caskroom/miniconda/base/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/opt/homebrew/Caskroom/miniconda/base/etc/profile.d/conda.sh" ]; then
        . "/opt/homebrew/Caskroom/miniconda/base/etc/profile.d/conda.sh"
    else
        export PATH="/opt/homebrew/Caskroom/miniconda/base/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

# Visual Studio Code alias
alias vsc="code"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# fzf
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# Set up fzf key bindings and fuzzy completion
source <(fzf --zsh)

# FZF options
#export FZF_DEFAULT_OPTS='--height=40% --preview="cat {}" --preview-window=right:60%:wrap'
export FZF_DEFAULT_OPTS='--style=full --preview="fzf-preview.sh {}" --bind="focus:transform-header:file ---brief {}"'

export PATH=$PATH:/Users/s2569857/Codes/git-filter-repo

# Homebrew
export HOMEBREW_PREFIX="/opt/homebrew";
export HOMEBREW_CELLAR="/opt/homebrew/Cellar";
export HOMEBREW_REPOSITORY="/opt/homebrew";
fpath[1,0]="/opt/homebrew/share/zsh/site-functions";
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin${PATH+:$PATH}";
[ -z "${MANPATH-}" ] || export MANPATH=":${MANPATH#:}";
export INFOPATH="/opt/homebrew/share/info:${INFOPATH:-}";

# Toggle whether the computer should sleep or not when the lid is closed
alias LidCloseSleepDisable='sudo pmset disablesleep 1'
alias LidCloseSleepEnable='sudo pmset disablesleep 0'
export PATH="$HOME/.local/bin:$PATH"

# ============================================================
# dotfiles additions (from template). Appended after oh-my-zsh
# + p10k so they take precedence. Theme/prompt untouched.
# ============================================================

# Git (note: these override the oh-my-zsh git plugin's gc/gp/gl/gd defaults)
alias gs="git status"
alias ga="git add ."
alias gc="git commit -m"
alias gp="git push"
alias gpl="git pull"
alias gd="git diff"
alias gl="git log --oneline --graph"

# Claude Code
alias cc="claude"
alias ccdsp="claude --allowedTools 'Bash,Glob,Grep,Read,Edit,Write,NotebookEdit,WebFetch,WebSearch,Task,TaskOutput,TaskStop,TodoWrite,AskUserQuestion,EnterPlanMode,ExitPlanMode,Skill'"

# Tmux
alias tmux="TERM=xterm-256color tmux"

# Navigation
alias ..="cd .."
alias ...="cd ../.."
alias ll="ls -lah"

# Symlink dotfiles into current project for easy editing
symhere() {
    ln -sf ~/dotfiles/claude .claude
    ln -sf ~/.secrets .secrets
    echo "Linked .claude and .secrets"
}

# Open remote dev server with interactive folder selection
# Usage: remote user@host [-p port] [-i identity_file]
remote() {
    local user_host=""
    local port="22"
    local identity="$HOME/.ssh/id_ed25519"

    while [[ $# -gt 0 ]]; do
        case "$1" in
            -p) port="$2"; shift 2 ;;
            -i) identity="$2"; shift 2 ;;
            ssh) shift ;;
            *@*) user_host="$1"; shift ;;
            *) shift ;;
        esac
    done

    if [[ -z "$user_host" ]]; then
        echo "Usage: remote user@host [-p port] [-i identity_file]"
        return 1
    fi

    local ssh_opts=(-p "$port" -i "$identity" -o ServerAliveInterval=60 -o ServerAliveCountMax=3)

    echo "Connecting to $user_host:$port..."

    local folder_list=$(ssh "${ssh_opts[@]}" "$user_host" "ls -d /workspace/*/ 2>/dev/null | xargs -n1 basename")
    local -a folders
    folders=("${(f)folder_list}")

    if [[ -z "$folder_list" ]]; then
        local final_path="/workspace"
    else
        local chosen_folder=""
        if [[ ${#folders[@]} -eq 1 ]]; then
            chosen_folder="${folders[1]}"
            echo "Found: $chosen_folder"
        else
            echo "Select folder:"
            for i in {1..${#folders[@]}}; do
                echo "  $i) ${folders[$i]}"
            done
            read "choice?Enter number: "
            chosen_folder="${folders[$choice]}"
        fi

        local final_path="/workspace/$chosen_folder"

        if [[ "$chosen_folder" == *worktree* ]]; then
            local branch_list=$(ssh "${ssh_opts[@]}" "$user_host" "ls -d /workspace/$chosen_folder/*/ 2>/dev/null | xargs -n1 basename")
            local -a branches
            branches=("${(f)branch_list}")

            if [[ -z "$branch_list" ]]; then
                echo "No branches found in $chosen_folder"
                return 1
            elif [[ ${#branches[@]} -eq 1 ]]; then
                final_path="/workspace/$chosen_folder/${branches[1]}"
                echo "Found branch: ${branches[1]}"
            else
                echo "Select branch:"
                for i in {1..${#branches[@]}}; do
                    echo "  $i) ${branches[$i]}"
                done
                read "choice?Enter number: "
                final_path="/workspace/$chosen_folder/${branches[$choice]}"
            fi
        fi
    fi

    ssh "${ssh_opts[@]}" "$user_host" "mkdir -p ~/.ssh && chmod 700 ~/.ssh"
    scp -P "$port" -i "$identity" "$identity" "$user_host:~/.ssh/id_ed25519"
    ssh "${ssh_opts[@]}" "$user_host" "chmod 600 ~/.ssh/id_ed25519"

    echo "Setting up remote environment..."
    ssh "${ssh_opts[@]}" "$user_host" '
        if [ ! -d ~/dotfiles ]; then
            git clone https://github.com/achiefa/dotfiles.git ~/dotfiles
        else
            cd ~/dotfiles && git pull
        fi
        ~/dotfiles/scripts/setup-remote.sh
        cd ~/dotfiles && ./install.sh
    '

    local session_name=$(basename "$final_path" | tr '.' '_' | tr '-' '_')
    echo "Connecting to $final_path (tmux session: $session_name)..."
    ssh "${ssh_opts[@]}" "$user_host" -t "cd $final_path && (tmux attach -t $session_name 2>/dev/null || tmux new -s $session_name)"
}

# Run python script with nohup, auto-naming output from config
run() {
    local config="$1"
    local name=$(basename "$config" .yaml)
    nohup uv run python main.py -c "$config" > "${name}.out" 2>&1 &
    echo "Started PID $! → ${name}.out"
}

# Auto-activate .venv: check cwd first, then walk up to find one
activate_venv() {
    [[ -n "$VIRTUAL_ENV" ]] && return
    local dir="$PWD"
    while [[ "$dir" != "/" ]]; do
        if [[ -f "$dir/.venv/bin/activate" ]]; then
            source "$dir/.venv/bin/activate"
            return
        fi
        dir="$(dirname "$dir")"
    done
}
activate_venv
