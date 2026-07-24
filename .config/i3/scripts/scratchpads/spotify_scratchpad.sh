#!/bin/bash

# Check if Spotify is the currently focused window
FOCUSED=$(i3-msg -t get_tree | grep -Po '(?<="class":"Spotify",)[^}]*?"focused":true')

if [ -n "$FOCUSED" ]; then
    # HIDING: Shrink and hide
    i3-msg "[class=\"Spotify\"] resize set 600 400, move scratchpad"
else
    # SHOWING:
    # OPTION A: Force Spotify to open on a specific monitor
    # i3-msg "[class=\"Spotify\"] scratchpad show, move container to output DP-5, resize set 1700 956, move position center"
    # i3-msg "[class=\"Spotify\"] scratchpad show, move container to output HDMI-0, resize set 1700 956, move position center"

    # OPTION B: Open on active workspace
    i3-msg "[class=\"Spotify\"] scratchpad show, resize set 1700 956, move position center"
fi
