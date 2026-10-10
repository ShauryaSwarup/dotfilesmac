# 050-keybindings.zsh — vi mode + word traversal.

bindkey -v

# word navigation (Option-based, macOS Terminal/it2/Ghostty keycodes)
bindkey '^[^?' backward-kill-word     # Option+Backspace — delete word back
bindkey '^[d' kill-word               # Option+d — delete word forward
bindkey '^[[1;3D' backward-word       # Option+Left
bindkey '^[[1;3C' forward-word        # Option+Right
bindkey '^[b' backward-word
bindkey '^[f' forward-word
bindkey '^[[3;3~' kill-word           # Option+Fn+Delete
