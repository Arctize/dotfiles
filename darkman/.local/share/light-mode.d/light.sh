#!/bin/bash

# Code
sed -i -e 's/"workbench.colorTheme": ".*"/"workbench.colorTheme": "Default Light Modern"/g' "$HOME/.config/Code - OSS/User/settings.json"
sed -i -e 's/"workbench.colorTheme": ".*"/"workbench.colorTheme": "Default Light Modern"/g' "$HOME/.config/Code/User/settings.json"

# GTK
gsettings set org.gnome.desktop.interface gtk-theme "Adwaita"
gsettings set org.gnome.desktop.interface color-scheme "default"

# notify waybar module
pkill -RTMIN+9 waybar

# Wallpaper
WALLPAPER="$HOME/Pictures/wallpapers/macos/BigSur-Day.jpg"
swaymsg output DP-1 bg "${WALLPAPER}" fill

# Sway
#       class                   │ border │ background │ text   │ indicator │ child_border
# swaymsg client.focused           '#ff0000   #ffffff     #000000   #2e9ef4     #285577'
# swaymsg client.focused_inactive  '#ffffff   #333333     #000000   #292d2e     #222222'
# swaymsg client.unfocused         '#aaaaaa   #aaaaaa     #000000   #aaaaaa     #333333'
