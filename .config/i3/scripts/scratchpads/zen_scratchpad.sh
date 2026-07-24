#!/bin/bash

# Check if zen is the currently focused window
FOCUSED=$(i3-msg -t get_tree | grep -Po '(?<="class":"zen",)[^}]*?"focused":true')

if [ -n "$FOCUSED" ]; then
    # HIDING: Shrink and hide
    i3-msg "[class=\"zen\"] resize set 600 400, move scratchpad"
else
    # SHOWING: Open on active workspace (Don't change this, otherwise even non-scratchpad zen instances warp to different monitors)
    i3-msg "[class=\"zen\"] scratchpad show, resize set 1700 956, move position center"
fi

# Note to self:
# To cycle through multiple zen instances, use mod + h or l to cycle through (like a deck).
# The most recently saved browser instance stays on top. (Maybe I can find a bind to swap order? -- So far can't get it to change.)
