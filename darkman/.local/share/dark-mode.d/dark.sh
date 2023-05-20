#!/bin/bash

# Code
sed -i -e 's/"workbench.colorTheme": ".*"/"workbench.colorTheme": "Default Dark Modern"/g' "$HOME/.config/Code - OSS/User/settings.json"
sed -i -e 's/"workbench.colorTheme": ".*"/"workbench.colorTheme": "Default Dark Modern"/g' "$HOME/.config/Code/User/settings.json"

# GTK
gsettings set org.gnome.desktop.interface gtk-theme "Adwaita-dark"
gsettings set org.gnome.desktop.interface color-scheme "prefer-dark"

# notify waybar module
pkill -RTMIN+9 waybar

# Wallpaper
WALLPAPER="$HOME/Pictures/wallpapers/macos/BigSur-Night.jpg"
swaymsg output DP-1 bg "${WALLPAPER}" fill

# Sway
#       class                   │ border │ background │ text   │ indicator │ child_border
# swaymsg client.focused           '#4c7899   #285577     #ffffff   #2e9ef4     #285577'
# swaymsg client.focused_inactive  '#333333   #5f676a     #ffffff   #484e50     #5f676a'
# swaymsg client.unfocused         '#333333   #222222     #888888   #292d2e     #222222'
