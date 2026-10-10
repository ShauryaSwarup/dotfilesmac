# 010-omz.zsh — Oh My Zsh framework and prompt theme.
# zsh-syntax-highlighting stays LAST in plugins (zsh requirement when using OMZ).

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(
  git
  sudo
  jsontools
  zsh-autosuggestions
  fzf-tab
  zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh
