#!/bin/bash
entries="󰐥 Shutdown\n󰜉 Reboot\n󰗽 Logout\n Lock"

selected=$(echo -e $entries | wofi -dni | awk '{print tolower($2)}')

case $selected in
shutdown)
  poweroff
  ;;
reboot)
  reboot
  ;;
logout)
  niri msg action quit
  ;;
lock)
  swaylock --config /home/yash/.config/swaylock/config -f
  ;;

esac
