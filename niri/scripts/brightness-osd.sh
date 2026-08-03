#!/bin/bash
# Brightness OSD using SwayOSD
ACTION="$1"  # raise, lower

case "$ACTION" in
    raise)
        swayosd-client --brightness raise
        ;;
    lower)
        swayosd-client --brightness lower
        ;;
esac
