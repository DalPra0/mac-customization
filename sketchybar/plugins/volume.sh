#!/usr/bin/env bash

VOLUME=$(osascript -e "output volume of (get volume settings)" 2>/dev/null || echo "0")
MUTED=$(osascript -e "output muted of (get volume settings)" 2>/dev/null || echo "false")

if [ "$MUTED" = "true" ] || [ "$VOLUME" -eq 0 ]; then
  ICON="󰝟"
  COLOR=0xff6c7086
elif [ "$VOLUME" -lt 30 ]; then
  ICON="󰕿"
  COLOR=0xfffab387
elif [ "$VOLUME" -lt 70 ]; then
  ICON="󰖀"
  COLOR=0xfffab387
else
  ICON="󰕾"
  COLOR=0xfff5c2e7
fi

sketchybar --set "$NAME" icon="$ICON" icon.color="$COLOR" label="${VOLUME}%"
