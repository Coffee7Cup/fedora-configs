#!/bin/bash

# Define the Main Menu
MAIN_OPTIONS="Dismiss Last\nDismiss All\nRestore Last\nHistory\nToggle DND"

# First Wofi Window
CHOICE=$(echo -e "$MAIN_OPTIONS" | wofi -dni --prompt "Mako Control" --cache-file "$HOME/.config/wofi/wofi-mako-cache")

case "$CHOICE" in
"Dismiss Last") makoctl dismiss ;;
"Dismiss All") makoctl dismiss -a ;;
"Restore Last") makoctl restore ;;

"Toggle DND")
  # 1. Check current state BEFORE toggling
  CURRENT_MODES=$(makoctl mode)

  if echo "$CURRENT_MODES" | grep -q "do-not-disturb"; then
    # We are currently in DND, so toggling will turn it OFF.
    # Toggle first, then notify normally.
    makoctl mode -t do-not-disturb
    notify-send -a "Mako" "Do Not Disturb" "OFF - Notifications Active"
  else
    # We are NOT in DND, so toggling will turn it ON.
    # Notify FIRST so you see it, then toggle.
    notify-send -a "Mako" "Do Not Disturb" "ON - Notifications Silenced"
    sleep 1.5 # Small delay to ensure the notification renders before the mode switches
    makoctl mode -t do-not-disturb
  fi
  ;;

"History")
  # Optimization: Use jq if available for cleaner parsing, but keeping your sed logic
  HIST_LIST=$(makoctl history | grep "Notification\|App name" | sed 'N;s/Notification [0-9]*: \(.*\)\n.*App name: \(.*\)/[\2] \1/' | tac)

  if [ -n "$HIST_LIST" ]; then
    SELECTED_HIST=$(echo -e "$HIST_LIST" | wofi -dni --prompt "Notification History")
    if [ -n "$SELECTED_HIST" ]; then
      echo "$SELECTED_HIST" | wl-copy && notify-send -a "Mako" "History" "Copied to clipboard: $SELECTED_HIST"
    fi
  else
    notify-send -a "Mako" "History" "No history found."
  fi
  ;;
esac
