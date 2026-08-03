#!/bin/bash
# Volume OSD using SwayOSD
ACTION="$1"  # raise, lower, mute

case "$ACTION" in
    raise)
        swayosd-client --output-volume raise
        ;;
    lower)
        swayosd-client --output-volume lower
        ;;
    mute)
        swayosd-client --output-volume mute-toggle
        ;;
esac
