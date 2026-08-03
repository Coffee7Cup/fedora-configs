#!/bin/bash

# 1. Path to your emoji list
EMOJI_FILE="$HOME/.config/wofi/emojis"

# 2. Show the list in wofi and get the selection
# We use --dmenu so wofi reads our file
selected=$(cat "$EMOJI_FILE" | wofi -dni --cache-file "$HOME/.config/wofi/wofi-emoji-cache" --parse-action)

# 3. Extract just the emoji (the first character/word)
emoji=$(echo "$selected" | awk '{print $1}')

# 4. If something was selected, copy it to the clipboard
if [ -n "$emoji" ]; then
  echo -n "$emoji" | wl-copy
  # Optional: Send a small notification so you know it worked
  notify-send --app-name="Emoji picker" "Emoji Picker" "Copied $emoji to clipboard"
fi
