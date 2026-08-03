#!/bin/bash

# If swayidle is running, kill it to INHIBIT sleep (Caffeine ON)
if pgrep -x swayidle >/dev/null; then
  pkill -x swayidle
  notify-send --app-name="Caffeine" -u low "Caffeine" "System will stay awake" -i coffee
else
  # If swayidle is not running, start it (Caffeine OFF)
  swayidle -w \
    timeout 600 'swaylock --config ~/.config/swaylock/config -f' \
    timeout 601 'niri msg action power-off-monitors' \
    resume 'niri msg action power-on-monitors' \
    before-sleep 'swaylock --config ~/.config/swaylock/config -f' &
  notify-send --app-name="Caffeine" -u low "Caffeine" "System can now sleep"
fi

# Send signal to Waybar to update the custom module (using RTMIN+9)
pkill -RTMIN+9 waybar
