#!/bin/bash

# Save current brightness
ORIG_BRIGHTNESS=$(brightnessctl get)

SLEEP_STEP=$(echo "scale=6; 5 / $ORIG_BRIGHTNESS" | bc)

restore() {
  brightnessctl set "$ORIG_BRIGHTNESS" -q
  exit 0
}

trap restore SIGTERM

while true; do
  CURR=$(brightnessctl get)

  if ((CURR <= 0)); then
    break
  fi

  brightnessctl set 1- -q

  sleep $SLEEP_STEP
done

sleep 1

brightnessctl set "$ORIG_BRIGHTNESS" -q
