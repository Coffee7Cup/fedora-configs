#!/bin/bash

current=$(asusctl leds get | awk '{print $5}')

# 2. Check and Set
if [ "$current" = "Off" ]; then
  echo '{"text": "", "alt": "off", "tooltip": "Backlights are off", "class": "off"}'
else
  # This handles "Performance" or any fallback
  echo '{"text": "󰌌", "alt": "on", "tooltip": "backlights are on", "class": "on"}'
fi
