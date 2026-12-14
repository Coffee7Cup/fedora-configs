##!/bin/bash
#COPIES=$(cat /home/yash/.config/niri/scripts/clipboard.txt | wofi -dni | awk '{print $2}')
#
#if [[ "$COPIES" == "ADD" ]]; then
#  # what to add
#  NAME=$(wofi -dni 2>/dev/null)
#  VAL=$(wofi -dni 2>/dev/null)
#  echo "$NAME $VAL" >> clipboard.txt
#elif [[ -z "$COPIES" ]]; then
#
#else
#  $(echo $COPIES | wl-copy)
#  notify-send --app-name="Clipboard" -u low "Clipboard" "Copied: $COPIES"
#fi

#!/bin/bash
set -euo pipefail

CLIP_FILE="/home/yash/.config/niri/scripts/clipboard.txt"

touch "$CLIP_FILE"

COPIES=$(wofi -dni < "$CLIP_FILE" | awk '{print $2}')

if [[ "$COPIES" == "ADD" ]]; then
  NAME=$(wofi -dni --prompt "Name" 2>/dev/null || true)
  VAL=$(wofi -dni --prompt "Value" 2>/dev/null || true)

  if [[ -n "$NAME" && -n "$VAL" ]]; then
    printf '%s %s\n' "$NAME" "$VAL" >> "$CLIP_FILE"
    notify-send --app-name="Clipboard" -u low "Clipboard" "Added: $NAME"
  fi
elif [[ -z "$COPIES" ]]; then
  exit 0
else
  printf '%s' "$COPIES" | wl-copy
  notify-send --app-name="Clipboard" -u low "Clipboard" "Copied: $COPIES"
fi

