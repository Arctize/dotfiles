#!/bin/bash

# Fast status reader for waybar
STATUSFILE="/tmp/waybar-screencast-status"

if [[ -f "$STATUSFILE" ]]; then
    cat "$STATUSFILE"
else
    echo "{\"text\": \"\", \"class\": \"idle\", \"tooltip\": \"Monitor not running\"}"
fi
