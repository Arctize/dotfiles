#!/usr/bin/env bash
line="$1"

IFS=$'\t' read -r addr _ <<< "$line"
dim=${FZF_PREVIEW_COLUMNS}x${FZF_PREVIEW_LINES}

# Get window info using hyprctl
window_info=$(hyprctl -j clients | jq -r ".[] | select(.address == \"$addr\") | \"\(.workspace.id),\(.at[0]),\(.at[1]),\(.size[0])x\(.size[1]),\(.class),\(.title)\"")

if [ -n "$window_info" ]; then
    IFS=',' read -r workspace_id x y size class title <<< "$window_info"
    current_workspace=$(hyprctl -j monitors | jq -r '.[] | select(.focused == true) | .activeWorkspace.id')
    
    if [ "$workspace_id" = "$current_workspace" ] && [ "$workspace_id" != "-1" ]; then
        # Window is on current workspace and visible, take screenshot
        geometry="$x,$y $size"
        grim -t png -l 0 -g "$geometry" "$HOME/.config/hypr/scripts/alttab/preview.png"
        chafa --animate false -s "$dim" "$HOME/.config/hypr/scripts/alttab/preview.png"
    else
        # Window is on different workspace or special workspace, show info instead
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo "📱 Window Preview"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo "🏷️  Class: $class"
        echo "📝 Title: $title"
        if [ "$workspace_id" = "-1" ]; then
            echo "📍 Location: Special workspace"
        else
            echo "📍 Location: Workspace $workspace_id"
        fi
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    fi
else
    # Fallback: show a simple text message if window not found
    echo "❌ Window preview not available"
fi
