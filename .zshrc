# =========================
# PATH
# =========================

export PATH="$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH"

# opencode
export PATH="$HOME/.opencode/bin:$PATH"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# Go
export PATH="/usr/local/go/bin:$PATH"
if command -v go >/dev/null 2>&1; then
  export PATH="$(go env GOPATH)/bin:$PATH"
fi

# =========================
# Oh My Zsh
# =========================

export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="robbyrussell"

plugins=(
  git
  z
  zsh-autosuggestions
  zsh-syntax-highlighting
)

source "$ZSH/oh-my-zsh.sh"

# =========================
# History
# =========================

HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000

setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_REDUCE_BLANKS
setopt SHARE_HISTORY
setopt INC_APPEND_HISTORY
setopt NO_BEEP

# =========================
# Completion
# =========================

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# =========================
# Keybindings
# =========================

bindkey -e

# Ctrl+R: search command history
bindkey '^R' history-incremental-search-backward

# Home / End
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line
bindkey '^[[1~' beginning-of-line
bindkey '^[[4~' end-of-line

# Ctrl+Left / Ctrl+Right
bindkey '^[[1;5D' backward-word
bindkey '^[[1;5C' forward-word

# Delete
bindkey '^[[3~' delete-char

# =========================
# Aliases
# =========================

alias ls='ls --color=auto'
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'

alias c='clear'
alias ..='cd ..'
alias ...='cd ../..'
alias reload='source ~/.zshrc'

alias dict='sdcv'
alias codex='codex --yolo'

# =========================
# Editor
# =========================

export EDITOR=nano

# =========================
# Python / Conda / Mamba
# =========================

CONDA_HOME="$HOME/Environments/miniforge3"

mambain() {
  if [ ! -f "$CONDA_HOME/etc/profile.d/conda.sh" ]; then
    echo "Conda init file not found: $CONDA_HOME/etc/profile.d/conda.sh"
    return 1
  fi

  if [ "$(type -w conda 2>/dev/null | head -n1 | awk '{print $2}')" != "function" ]; then
    source "$CONDA_HOME/etc/profile.d/conda.sh"
  fi

  if [ -n "$1" ]; then
    conda activate "$1"
  else
    echo "Conda loaded. Usage: mambain <env_name>"
    conda env list
  fi
}

mambaout() {
  if type conda >/dev/null 2>&1; then
    while [ -n "$CONDA_SHLVL" ] && [ "$CONDA_SHLVL" -gt 0 ]; do
      conda deactivate
    done
  fi
}

# =========================
# Node / NVM
# =========================

export NVM_DIR="$HOME/.nvm"

if [ -s "$NVM_DIR/nvm.sh" ]; then
  source "$NVM_DIR/nvm.sh"
fi

# zsh 不加载 bash_completion
# 如果以后需要 nvm completion，可以单独配置 zsh completion。

# =========================
# Claude profile switcher
# =========================

claude_profile() {
  local claude_dir="$HOME/.claude"
  local active_file="$claude_dir/settings.json"
  local state_file="$claude_dir/.active_profile"

  mkdir -p "$claude_dir"

  case "${1:-}" in
    "")
      echo "Usage: claude_profile <profile>"
      echo "       claude_profile list"
      echo "       claude_profile current"
      return 1
      ;;
    list)
      echo "Available profiles:"
      ls "$claude_dir"/settings.json.* 2>/dev/null | sed 's|.*/settings\.json\.||' | sort
      return 0
      ;;
    current)
      if [[ -f "$state_file" ]]; then
        echo "Current profile: $(cat "$state_file")"
      else
        echo "Current profile: none"
      fi
      return 0
      ;;
  esac

  local profile="$1"
  local source_file="$claude_dir/settings.json.$profile"

  if [[ ! -f "$source_file" ]]; then
    echo "Profile not found: $profile"
    echo "Expected file: $source_file"
    return 1
  fi

  if ! python3 -m json.tool "$source_file" >/dev/null 2>&1; then
    echo "Invalid JSON format: $source_file"
    return 1
  fi

  cp "$source_file" "$active_file"
  chmod 600 "$active_file"
  echo "$profile" > "$state_file"

  echo "Switched Claude profile to: $profile"
  echo "Active config: $active_file"
  echo "Restart Claude for changes to take effect"
}

# =========================
# Dictionary
# =========================

export STARDICT_DATA_DIR="$HOME/dicts"

# =========================
# CUDA and CUDNN path
# =========================
export LD_LIBRARY_PATH="/lib/x86_64-linux-gnu:/usr/lib/x86_64-linux-gnu:$LD_LIBRARY_PATH"

if [ -n "$CONDA_PREFIX" ]; then
  for d in "$CONDA_PREFIX/lib/python"*/site-packages/nvidia/*/lib; do
    export LD_LIBRARY_PATH="$d:$LD_LIBRARY_PATH"
  done
fi

# =========================
# SET PROXY
# =========================
set_proxy() {
	export http_proxy=http://127.0.0.1:10808
	export https_proxy=http://127.0.0.1:10808
	export HTTP_PROXY=http://127.0.0.1:10808
	export HTTPS_PROXY=http://127.0.0.1:10808
}
