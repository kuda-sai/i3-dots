#!/bin/bash

# Enable FFCP when booting into i3 to help reduce CPU load
if [ "$DESKTOP_SESSION" = "i3" ] || [ "$XDG_CURRENT_DESKTOP" = "i3" ]; then
    RAW_MM=$(nvidia-settings -t -q CurrentMetaMode | tr -d '\n' | sed 's/^.*:: //')
    NEW_MM=$(echo "$RAW_MM" | sed 's/}/, ForceFullCompositionPipeline=On}/g')
    nvidia-settings --assign CurrentMetaMode="$NEW_MM"
else
    RAW_MM=$(nvidia-settings -t -q CurrentMetaMode | tr -d '\n' | sed 's/^.*:: //')
    NEW_MM=$(echo "$RAW_MM" | sed 's/}/, ForceFullCompositionPipeline=Off}/g')
    nvidia-settings --assign CurrentMetaMode="$NEW_MM"
fi
