#!/usr/bin/env bash

LOW_POWER=$(pmset -g | grep lowpowermode | awk '{print $2}')

if [ "$LOW_POWER" = "1" ]; then
  sudo -n pmset -a lowpowermode 0 2>/dev/null || osascript -e 'do shell script "pmset -a lowpowermode 0" with administrator privileges'
else
  sudo -n pmset -a lowpowermode 1 2>/dev/null || osascript -e 'do shell script "pmset -a lowpowermode 1" with administrator privileges'
fi

sleep 0.3
"$HOME/.config/sketchybar/plugins/battery.sh"
sketchybar --set battery popup.drawing=off
