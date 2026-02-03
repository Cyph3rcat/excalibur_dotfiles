#!/bin/bash

CONFIG_DIR="$HOME/.config/alacritty"
ALACRITTY_CONFIG="$CONFIG_DIR/alacritty.toml"

# Use pywal to load the catppuccin-mocha theme
# This gives us all the benefits of pywal (sequences, terminal reloads, etc.)
wal --theme catppuccin-mocha -q

# Ensure alacritty.toml imports from the pywal cache location
if [ -f "$ALACRITTY_CONFIG" ]; then
    if ! grep -q 'import = \["~/.cache/wal/colors-alacritty.toml"\]' "$ALACRITTY_CONFIG"; then
        sed -i 's|^\(general\.\)\?import = \[.*\]|import = ["~/.cache/wal/colors-alacritty.toml"]|' "$ALACRITTY_CONFIG"
    fi
fi

echo "Alacritty reset to Catppuccin Mocha theme"
notify-send "Alacritty Config" "Reset to Catppuccin Mocha theme"
