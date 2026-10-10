# 080-tools.zsh — tool inits that hook into the shell.

# zoxide (cd alias comes from 060-aliases)
eval "$(zoxide init zsh)"

# direnv
eval "$(direnv hook zsh)"

# nvm (eager load keeps `node` on PATH; switch to lazy if startup feels slow)
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && . "$NVM_DIR/bash_completion"

# terraform via tfenv (homebrew)
path=(/opt/homebrew/opt/tfenv/bin $path)
eval "$(tfenv init -)"

# fzf keybindings/completion (file exists when fzf's installer ran)
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# Angular CLI completion
command -v ng &>/dev/null && source <(ng completion script)

# Scarb (Starknet) completion
command -v scarb &>/dev/null && eval "$(scarb completions zsh)"
