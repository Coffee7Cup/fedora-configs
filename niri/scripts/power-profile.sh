#!/bin/bash
# Toggle power profiles using powerprofilesctl or asusctl
if command -v powerprofilesctl >/dev/null 2>&1; then
  current=$(powerprofilesctl get)
  if [ "$current" == "power-saver" ]; then
    powerprofilesctl set balanced
    notify-send -t 2000 "Power Profile" "Balanced Mode" -i battery-good-symbolic
  elif [ "$current" == "balanced" ]; then
    powerprofilesctl set performance
    notify-send -t 2000 "Power Profile" "Performance Mode" -i battery-full-symbolic
  else
    powerprofilesctl set power-saver
    notify-send -t 2000 "Power Profile" "Power Saver Mode" -i battery-low-symbolic
  fi
elif command -v asusctl >/dev/null 2>&1; then

  current=$(asusctl profile get | head -n 1 | awk '{print $3}')

  # 2. Check and Set
  if [ "$current" = "Quiet" ]; then
    next="Balanced"
  elif [ "$current" = "Balanced" ]; then
    next="Performance"
  else
    # This handles "Performance" or any fallback
    next="Quiet"
  fi

  # 3. Execute the set command
  # Note: if "set" doesn't work, try "-p" or "--profile"
  asusctl profile set "$next"

  # 4. Notify the user
  notify-send --app-name="Asus Control" -u low "Asus Control" "From: $current → To: $next"
else
  notify-send "Power Profiles" "Neither powerprofilesctl nor asusctl found."
fi

pkill -RTMIN+10 waybar
