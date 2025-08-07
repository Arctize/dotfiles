#!/bin/bash

# Check for screen sharing via PipeWire nodes (optimized for frequent polling)
if command -v pw-cli >/dev/null 2>&1; then
    # Look for xdg-desktop-portal-hyprland Video/Source nodes (indicates active screen sharing)
    pw_output=$(pw-cli ls Node 2>/dev/null)

    # Try to identify the app consuming the stream
    if echo "$pw_output" | grep -A3 "xdg-desktop-portal-hyprland" | grep -q "Video/Source"; then
        # Only extract app name if portal is active (avoid unnecessary processing)
        app_name=$(echo "$pw_output" | grep -B2 -A2 "Stream/Input/Video" | grep "node.name" | head -1 | sed 's/.*= "\(.*\)"/\1/')

        if [[ -n "$app_name" && "$app_name" != "xdg-desktop-portal-hyprland" ]]; then
            echo "{\"text\": \"🔴\", \"class\": \"screen-sharing\", \"tooltip\": \"$app_name is sharing your screen\"}"
        else
            echo "{\"text\": \"🔴\", \"class\": \"screen-sharing\", \"tooltip\": \"Screen sharing active\"}"
        fi
    else
        echo "{\"text\": \"\", \"class\": \"idle\", \"tooltip\": \"No screen sharing active\"}"
    fi
else
    echo "{\"text\": \"❌\", \"class\": \"error\", \"tooltip\": \"pw-cli not available\"}"
fi
