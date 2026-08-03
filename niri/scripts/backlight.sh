#!/bin/bash

IS_ON=$(asusctl leds get | awk '{print $5}')

if [ "$IS_ON" == "Off" ]; then
  next="low"
else
  next="off"
fi

asusctl leds set "$next"

notify-send --app-name="Backlight" -u low "Backlight" "The Backlight changed from $IS_ON -> $next"

# pkill -RTMIN+11 waybar
