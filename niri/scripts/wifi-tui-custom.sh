#!/usr/bin/env bash

# File paths for cache & control
CACHE="/tmp/nmcli_wifi_list.txt"
STOP_FILE="/tmp/nmcli_wifi_stop"

# Clean up temporary files on exit
cleanup() {
  rm -f "$CACHE" "$STOP_FILE"
}
trap cleanup EXIT

# 1. Background worker process to rescan every 1 second
(
  while [ ! -f "$STOP_FILE" ]; do
    # Rescan and write formatted output to cache
    nmcli --colors no dev wifi list --rescan yes | awk 'NR>1' >"${CACHE}.tmp" && mv "${CACHE}.tmp" "$CACHE"
    sleep 1
  done
) &
BG_PID=$!

# Ensure background worker dies on exit
trap 'touch "$STOP_FILE"; kill $BG_PID 2>/dev/null; cleanup' EXIT

# Initial run to populate cache quickly
nmcli --colors no dev wifi list --rescan yes | awk 'NR>1' >"$CACHE"

# 2. Launch FZF selector with dynamic background reloading
SELECTED_LINE=$(
  fzf --header="Press ENTER to connect | Auto-rescanning..." \
    --header-lines=0 \
    --bind "start:reload(cat $CACHE)" \
    --bind "focus:reload(cat $CACHE)" \
    --bind "change:reload(cat $CACHE)" \
    --bind "ctrl-r:reload(nmcli dev wifi list --rescan yes | awk 'NR>1')" \
    --no-clear \
    --ansi <"$CACHE"
)

# Stop the background rescan loop immediately after selection
touch "$STOP_FILE"
kill $BG_PID 2>/dev/null

# Exit if user pressed ESC or canceled fzf
if [ -z "$SELECTED_LINE" ]; then
  echo "No network selected."
  exit 0
fi

# 3. Extract SSID / BSSID from selected fzf row
# Handles SSIDs with spaces correctly by grabbing SSID or BSSID
SSID=$(echo "$SELECTED_LINE" | awk '{print $2}')
BSSID=$(echo "$SELECTED_LINE" | awk '{print $1}')

# Check security requirement (if column contains WPA/WEP)
SECURITY=$(echo "$SELECTED_LINE" | grep -E "WPA|WEP")

echo "Selected Network: $SSID ($BSSID)"

# 4. Prompt for Password if secured
PASSWORD=""
if [ -n "$SECURITY" ]; then
  read -rs -p "Enter Wi-Fi Password: " PASSWORD
  echo ""
fi

# 5. Connect using nmcli
echo "Connecting to $SSID..."
if [ -n "$PASSWORD" ]; then
  nmcli dev wifi connect "$BSSID" password "$PASSWORD"
else
  nmcli dev wifi connect "$BSSID"
fi
