export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
source "$ZSH/oh-my-zsh.sh"

export PATH="$HOME/.local/bin:$HOME/bin:$PATH"

HISTSIZE=100000
SAVEHIST=100000
HISTFILE="$HOME/.zsh_history"

setopt APPEND_HISTORY
setopt INC_APPEND_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_REDUCE_BLANKS

alias ..='cd ..'
alias ...='cd ../..'
alias .4='cd ../../../..'
alias .5='cd ../../../../..'

alias gits='git status'
alias gaa='git add --all'
alias gc='git commit -m'
alias gp='git push origin HEAD'
alias gl='git log --oneline --graph --decorate'

# alias for running typescript servers
alias tss='npx tsx watch index.ts'

#alias for openclaw
alias openclaw-start='systemctl --user start openclaw-gateway.service'
alias openclaw-stop='systemctl --user stop openclaw-gateway.service'
alias openclaw-status='systemctl --user status openclaw-gateway.service'

#functions
hg() {
    history | grep --color=auto "$1"
}

port() {
  sudo ss -lntp | grep "$1"
}

if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init zsh)"
fi

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

export EDITOR=nvim
export DISPLAY=:1
export ELECTRON_OZONE_PLATFORM_HINT=wayland

# Android Development
export ANDROID_HOME="$HOME/Android/Sdk"
export ANDROID_SDK_ROOT="$ANDROID_HOME"
export PATH="$PATH:$ANDROID_HOME/cmdline-tools/latest/bin"
export PATH="$PATH:$ANDROID_HOME/platform-tools"
export PATH="$PATH:$ANDROID_HOME/emulator"

# bun completions
[ -s "/home/rudraksh/.bun/_bun" ] && source "/home/rudraksh/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# pnpm
export PNPM_HOME="/home/rudraksh/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

# go 
export PATH="$(go env GOPATH)/bin:$PATH"

export PATH=$PATH:/home/rudraksh/.spicetify
export PATH=$PATH:~/.spicetify

# >>> termium >>>
case ":$PATH:" in *:'/home/rudraksh/.local/bin':*) ;; *) export PATH='/home/rudraksh/.local/bin':"$PATH" ;; esac
# <<< termium <<<

. "$HOME/.cargo/env"

# opencode
export PATH=/home/rudraksh/.opencode/bin:$PATH


# Added by Antigravity CLI installer
export PATH="/home/rudraksh/.local/bin:$PATH"

# flutter path
export PATH="$HOME/fvm/default/bin:$PATH"
