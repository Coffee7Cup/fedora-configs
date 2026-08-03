#!/bin/bash

# If swayidle is NOT running -> caffeine is ON
if pgrep -x swayidle > /dev/null; then
  # swayidle is running -> allowed to sleep
  echo '{"text": "󰒲", "alt": "deactivated", "tooltip": "Caffeine Mode: OFF", "class": "deactivated"}'
else
  # swayidle is not running -> kept awake
  echo '{"text": "", "alt": "activated", "tooltip": "Caffeine Mode: ON (Screen will stay awake)", "class": "activated"}'
fi
