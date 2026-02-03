#!/usr/bin/env bash

TERM="alacritty"

# (optional but recommended) pause autotiling brain
swaymsg 'set $autotiling_enabled false'

# 1. Spawn base terminal (this becomes LEFT half)
swaymsg exec "$TERM"
sleep 0.5

# 2. Split vertically (left|right) → htop on RIGHT half
swaymsg splitv
swaymsg exec "$TERM -e htop"
sleep 0.5

# 2a. Focus to htop (right side) and split horizontally for cmatrix
swaymsg focus right
sleep 0.2
swaymsg splith
swaymsg exec "$TERM -e cmatrix -C cyan"
sleep 0.5

# 2b. Resize: cmatrix (current focus) to 1/3 height, htop gets 2/3
swaymsg resize set height 33 ppt
sleep 0.2

# 3. Focus back to LEFT half
swaymsg focus left
sleep 0.2

# 4. Split horizontally (top/bottom) on LEFT half → top for asciiquarium
swaymsg splith
swaymsg exec "$TERM -e asciiquarium --transparent"
sleep 0.5

# 5. Focus to bottom-left
swaymsg focus down
sleep 0.2

# 6. Split vertically (left|right) on bottom-left → tty-clock on left
swaymsg splitv
swaymsg exec "$TERM -e tty-clock -c -C 6"
sleep 0.5

# # 7. Focus to bottom-right (for fastfetch)
# swaymsg focus right
# sleep 0.2
# swaymsg exec "$TERM -e bash -c 'fastfetch; exec bash'"

# restore autotiling
swaymsg 'set $autotiling_enabled true'
