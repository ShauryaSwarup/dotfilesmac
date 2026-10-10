# 060-aliases.zsh — command shortcuts.

alias cd='z'          # zoxide navigation
alias cdi='zi'        # interactive zoxide (fzf)
alias zz='z'          # explicit zoxide alias
alias ls='ls -G'
alias lg='lazygit'
alias python='python3'
alias tmux='tmux -u'
alias dbeaver="/Applications/DBeaver.app/Contents/MacOS/dbeaver"
alias oksleep="sudo pmset -a disablesleep 0"
alias nosleep="sudo pmset -a disablesleep 1"

# pretty cat if bat is available
command -v bat &>/dev/null && alias cat='bat'
