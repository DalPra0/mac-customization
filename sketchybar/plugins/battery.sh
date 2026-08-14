#!/usr/bin/env bash

PERCENTAGE=$(pmset -g batt | grep -Eo "\d+%" | head -1 | tr -d '%')
CHARGING=$(pmset -g batt | grep 'AC Power')

if [ -z "$PERCENTAGE" ]; then
  exit 0
fi

if [ -n "$CHARGING" ]; then
  ICON="󰂄"
  COLOR=0xff89dceb # Cyan
elif [ "$PERCENTAGE" -ge 80 ]; then
  ICON="󰁹"
  COLOR=0xffa6e3a1 # Green
elif [ "$PERCENTAGE" -ge 50 ]; then
  ICON="󰂀"
  COLOR=0xff94e2d5 # Teal
elif [ "$PERCENTAGE" -ge 20 ]; then
  ICON="󰁾"
  COLOR=0xfff9e2af # Yellow
else
  ICON="󰁺"
  COLOR=0xfff38ba8 # Red
fi

sketchybar --set "$NAME" icon="$ICON" icon.color="$COLOR" label="${PERCENTAGE}%"
