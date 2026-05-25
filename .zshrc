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

#functions
hg() {
    history | grep --color=auto "$1"
}

pg() {
    ps aux | grep --color=auto "$1"
}

lg() {
    ls -a | grep --color=auto "$1"
}

lrg() {
    find . | grep --color=auto "$1"
}

#sends a notification after n minute
alert() {
  sleep $(("$1" * 60)) && notify-send "Reminder" "$2"
}

#pomo config
declare -A pomo_options
pomo_options[work]=45
pomo_options[break]=10

pomodoro () {
  local val="$1"

  if [[ -n "$val" && -n "${pomo_options[$val]}" ]]; then
    echo "$val" 
    timer "${pomo_options[$val]}m"
    alert 0 "Session Completed."
  fi
}

alias work="pomodoro work"
alias br="pomodoro break"

if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init zsh)"
fi

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
