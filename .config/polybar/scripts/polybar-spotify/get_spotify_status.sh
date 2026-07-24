#!/bin/bash
# Spotify module by https://github.com/PrayagS/polybar-spotify
# Slightly edited to support dynamic coloring with Rosé Pine colorscheme

# The name of polybar bar which houses the main spotify module and the control modules.
mybar="now-playing"
mybar_PID=$(pgrep -a "polybar" | grep "$mybar" | cut -d" " -f1)

PLAYER="spotify"
FORMAT="{{ title }} - {{ artist }}"

# Rosé Pine colors
COLOR_PLAYING="#e0def4" # Text
COLOR_PAUSED="#6e6a86"  # Muted

update_hooks() {
    while IFS= read -r id; do
        polybar-msg -p "$id" hook spotify-play-pause $2 1>/dev/null 2>&1
    done < <(echo "$1")
}

PLAYERCTL_STATUS=$(playerctl --player=$PLAYER status 2>/dev/null)
EXIT_CODE=$?

# If playerctl exits successfully (code 0), use the status; otherwise, assume no player
if [ $EXIT_CODE -eq 0 ]; then
    STATUS=$PLAYERCTL_STATUS
else
    STATUS="No player is running"
fi

# Check if the script was called with the --status flag
if [ "$1" == "--status" ]; then
    echo "$STATUS"
else
    # Fetch the specific song metadata defined in the FORMAT variable
    METADATA=$(playerctl --player=$PLAYER metadata --format "$FORMAT" 2>/dev/null)
    # Hide output if the player is stopped or not found; otherwise, print the song info
    if [ "$STATUS" = "Stopped" ] || [ "$STATUS" = "No player is running" ]; then
        echo ""
    else
        echo "$METADATA"
    fi
fi
