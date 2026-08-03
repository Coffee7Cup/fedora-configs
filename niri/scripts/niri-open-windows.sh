#!/bin/bash

OPEN_WIN=$(niri msg --json windows | jq -r '.[] | "\(.id)\t\(.app_id) - \(.title)"' | column -t -s $'\t' | wofi -dni | awk '{print $1}')
niri msg action focus-window --id $OPEN_WIN
