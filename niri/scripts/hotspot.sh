#!/bin/bash

CON_NAME="Hotspot"
SSID="Yash"
PASSWORD="12345678" # WPA2 requires at least 8 characters

is_active() {
  nmcli -t -f NAME,STATE connection show --active | grep -q "^${CON_NAME}:activated" # the -q exits with code 0 if pattern is present, 1 if not. (basically a true of false statement)
}

toggle_hotspot() {
  if is_active; then
    nmcli connection down "$CON_NAME"
    notify-send -u "normal" "Wi-Fi Hotspot" "Hotspot disabled"
  else
    if nmcli connection show "$CON_NAME" >/dev/null 2>&1; then
      nmcli connection up id "$CON_NAME"
    else
      nmcli device wifi hotspot con-name "$CON_NAME" ssid "$SSID" password "$PASSWORD"
    fi
    notify-send -u "normal" "Wi-Fi Hotspot" "Hotspot enabled ($SSID)"
  fi

  # Force Waybar to update instantly after toggling
  pkill -RTMIN+8 waybar
}

get_status() {
  if is_active; then
    echo '{"text": "  '"$SSID"'", "tooltip": "Hotspot: Active ('"$SSID"')", "class": "active"}'
  else
    echo '{"text": " ", "tooltip": "Hotspot: Inactive", "class": "inactive"}'
  fi
}

case "$1" in
--toggle)
  toggle_hotspot
  ;;
*)
  get_status
  ;;
esac
