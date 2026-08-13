#!/usr/bin/env bash

ICON_MAP_FN="$HOME/.config/sketchybar/plugins/icon_map.sh"

if [ "$SENDER" = "front_app_switched" ]; then
  if [ -f "$ICON_MAP_FN" ]; then
    ICON=$("$ICON_MAP_FN" "$INFO")
  else
    ICON=""
  fi
  
  if [ -z "$ICON" ]; then
    ICON=""
  fi
  
  sketchybar --set "$NAME" icon="$ICON" label="$INFO"
fi
