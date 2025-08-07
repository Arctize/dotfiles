#!/bin/bash

# PipeWire-based screen sharing monitor daemon
# Watches for xdg-desktop-portal-hyprland Video/Source nodes in real-time

STATUSFILE="/tmp/waybar-screencast-status"

# Function to update status
update_status() {
    local sharing="$1"
    local app_name="$2"
    
    if [[ "$sharing" == "true" ]]; then
        if [[ -n "$app_name" && "$app_name" != "xdg-desktop-portal-hyprland" ]]; then
            echo "{\"text\": \"🔴\", \"class\": \"screen-sharing\", \"tooltip\": \"$app_name is sharing your screen\"}" > "$STATUSFILE"
        else
            echo "{\"text\": \"🔴\", \"class\": \"screen-sharing\", \"tooltip\": \"Screen sharing active\"}" > "$STATUSFILE"
        fi
    else
        echo "{\"text\": \"\", \"class\": \"idle\", \"tooltip\": \"No screen sharing active\"}" > "$STATUSFILE"
    fi
    
    # Signal waybar to update
    pkill -RTMIN+8 waybar 2>/dev/null
}

# Initialize with current state
sharing="false"
app_name=""

# Check initial state
pw_output=$(pw-cli ls Node 2>/dev/null)
if echo "$pw_output" | grep -A3 "xdg-desktop-portal-hyprland" | grep -q "Video/Source"; then
    sharing="true"
    app_name=$(echo "$pw_output" | grep -B2 -A2 "Stream/Input/Video" | grep "node.name" | head -1 | sed 's/.*= "\(.*\)"/\1/')
fi
update_status "$sharing" "$app_name"

# Monitor PipeWire events in real-time
pw-mon --color=never 2>/dev/null | while read -r line; do
    # Look for xdg-desktop-portal-hyprland node events
    if echo "$line" | grep -q "xdg-desktop-portal-hyprland"; then
        # Node added/removed, check current state
        sleep 0.1  # Brief delay to let PipeWire settle
        pw_output=$(pw-cli ls Node 2>/dev/null)
        
        new_sharing="false"
        new_app_name=""
        
        if echo "$pw_output" | grep -A3 "xdg-desktop-portal-hyprland" | grep -q "Video/Source"; then
            new_sharing="true"
            new_app_name=$(echo "$pw_output" | grep -B2 -A2 "Stream/Input/Video" | grep "node.name" | head -1 | sed 's/.*= "\(.*\)"/\1/')
        fi
        
        # Only update if state changed
        if [[ "$new_sharing" != "$sharing" ]] || [[ "$new_app_name" != "$app_name" ]]; then
            sharing="$new_sharing"
            app_name="$new_app_name"
            update_status "$sharing" "$app_name"
        fi
    fi
done
