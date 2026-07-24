#!/bin/bash
# Part of the Spotify module by https://github.com/PrayagS/polybar-spotify
# Edited to dynamically change colors to Rosé Pine colorscheme +
# hide the module when there is no player open

PARENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
GET_STATUS="$PARENT_DIR/get_spotify_status.sh"

# Rosé Pine Colors
COLOR_PLAYING="%{F#e0def4}"
COLOR_PAUSED="%{F#6e6a86}"
RESET="%{F-}"

# Start zscroll to handle moving text in Polybar
# Adjust "delay" to change the scrolling speed
zscroll -l 30 \
    --delay 0.2 \
    --scroll-padding "    " \
    --update-interval 0.5 \
    --match-command "$GET_STATUS --status" \
    --match-text "Playing" "--before-text '$COLOR_PLAYING  %{O3}' --after-text '$RESET' --scroll 1" \
    --match-text "Paused" "--before-text '$COLOR_PAUSED  %{O3}' --after-text '$RESET' --scroll 0" \
    --match-text "No player is running" "--before-text '' --after-text '' --scroll 0" \
    --update-check true "$GET_STATUS" &

wait
