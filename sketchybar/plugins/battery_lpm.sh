#!/usr/bin/env bash

LOW_POWER=$(pmset -g | grep lowpowermode | awk '{print $2}')

if [ "$LOW_POWER" = "1" ]; then
  sudo -n pmset -a lowpowermode 0
else
  sudo -n pmset -a lowpowermode 1
fi

sleep 0.2
NAME="battery" "$HOME/.config/sketchybar/plugins/battery.sh"
sketchybar --set battery popup.drawing=off
