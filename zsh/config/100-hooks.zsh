# 100-hooks.zsh — shell exit hooks and terminal integration.

# Ghostty: remember the window size of the session you close, so the next
# window opens with the same dimensions (writes into the ghostty config).
save_ghostty_dimensions() {
    if [ "$TERM_PROGRAM" = "ghostty" ] && [ -t 0 ]; then
        read -r rows cols <<< "$(stty size)"
        config_file="$HOME/.config/ghostty/config"

        if [ -f "$config_file" ]; then
            # 1. Update the terminal row/column dimensions
            sed -i '' "s/^window-width = .*/window-width = $cols/" "$config_file" 2>/dev/null || \
            sed -i "s/^window-width = .*/window-width = $cols/" "$config_file"

            sed -i '' "s/^window-height = .*/window-height = $rows/" "$config_file" 2>/dev/null || \
            sed -i "s/^window-height = .*/window-height = $rows/" "$config_file"

            # 2. Force the next window launch to center on the screen
            if ! grep -q "^window-position-x =" "$config_file"; then
                echo "window-position-x = center" >> "$config_file"
            else
                sed -i '' "s/^window-position-x = .*/window-position-x = center/" "$config_file" 2>/dev/null || \
                sed -i "s/^window-position-x = .*/window-position-x = center/" "$config_file"
            fi

            if ! grep -q "^window-position-y =" "$config_file"; then
                echo "window-position-y = center" >> "$config_file"
            else
                sed -i '' "s/^window-position-y = .*/window-position-y = center/" "$config_file" 2>/dev/null || \
                sed -i "s/^window-position-y = .*/window-position-y = center/" "$config_file"
            fi
        fi
    fi
}

autoload -Uz add-zsh-hook
add-zsh-hook zshexit save_ghostty_dimensions
