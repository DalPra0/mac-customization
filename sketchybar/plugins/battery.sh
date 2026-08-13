#!/usr/bin/env bash

PERCENTAGE=$(pmset -g batt | grep -Eo "\d+%" | head -1 | tr -d '%')
CHARGING=$(pmset -g batt | grep 'AC Power')

if [ -z "$PERCENTAGE" ]; then
  exit 0
fi

if [ -n "$CHARGING" ]; then
  ICON="󰂄"
elif [ "$PERCENTAGE" -ge 90 ]; then
  ICON="󰁹"
elif [ "$PERCENTAGE" -ge 70 ]; then
  ICON="󰂀"
elif [ "$PERCENTAGE" -ge 50 ]; then
  ICON="󰁾"
elif [ "$PERCENTAGE" -ge 30 ]; then
  ICON="󰁼"
else
  ICON="󰁺"
fi

sketchybar --set "$NAME" icon="$ICON" label="${PERCENTAGE}%"
