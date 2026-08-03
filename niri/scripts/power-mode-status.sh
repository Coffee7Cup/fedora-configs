#!/bin/bash

current=$(asusctl profile get | head -n 1 | awk '{print $3}')

# 2. Check and Set
if [ "$current" = "Quiet" ]; then
  echo '{"text": "󰾆", "alt": "quiet", "tooltip": "power profile is Quiet", "class": "quiet"}'
elif [ "$current" = "Balanced" ]; then
  echo '{"text": "󰾅", "alt": "balanced", "tooltip": "power profile is Balanced", "class": "balanced"}'
else
  # This handles "Performance" or any fallback
  echo '{"text": "󰓅", "alt": "performance", "tooltip": "power profile is Performance", "class": "performance"}'
fi
