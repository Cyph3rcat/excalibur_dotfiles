#!/bin/bash

# Wallpaper directory
WALLPAPER_DIR="$HOME/Pictures/walls"

# Check if directory exists
if [ ! -d "$WALLPAPER_DIR" ]; then
    notify-send "Wallpaper Error" "$WALLPAPER_DIR does not exist"
    exit 1
fi

# Detect if running in a terminal or from rofi/launcher
if [ -t 0 ]; then
    # Running in terminal: use fzf with preview
    SELECTED=$(find "$WALLPAPER_DIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) | \
        fzf --preview 'chafa --size 50x30 {} 2>/dev/null' \
            --preview-window=right:50% \
            --prompt="Select Wallpaper: " \
            --border \
            --height=100%)
else
    # Running from rofi/launcher: spawn terminal with fzf
    TERM="${TERM:-alacritty}"
    SELECTED=$(find "$WALLPAPER_DIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) | \
        rofi -dmenu -i -p "Select Wallpaper" -format s -theme-str 'window {width: 50%;}')
fi

# Exit if no selection was made
if [ -z "$SELECTED" ]; then
    exit 0
fi

# Check if swww-daemon is running, start it if not
if ! pgrep -x swww-daemon > /dev/null; then
    swww-daemon &
    sleep 1
fi

# Set wallpaper with swww
swww img "$SELECTED" --transition-type fade --transition-duration 2

# Apply pywal color scheme - this generates colors-alacritty.toml
wal -i "$SELECTED" -q

# Ensure alacritty.toml imports from the pywal cache location
ALACRITTY_CONFIG="$HOME/.config/alacritty/alacritty.toml"
if [ -f "$ALACRITTY_CONFIG" ]; then
    # Make sure import points to pywal cache (if it doesn't already)
    if ! grep -q 'import = \["~/.cache/wal/colors-alacritty.toml"\]' "$ALACRITTY_CONFIG"; then
        sed -i 's|^\(general\.\)\?import = \[.*\]|import = ["~/.cache/wal/colors-alacritty.toml"]|' "$ALACRITTY_CONFIG"
    fi
    
    # Verify the pywal color file was generated
    if [ -f "$HOME/.cache/wal/colors-alacritty.toml" ]; then
        echo "Wallpaper and pywal theme applied"
        # Touch config to trigger reload in all open alacritty instances
        touch "$ALACRITTY_CONFIG"
    else
        notify-send "Wallpaper Warning" "Pywal colors not generated properly"
    fi
fi

notify-send "Wallpaper" "Wallpaper and theme set: $(basename "$SELECTED")"
