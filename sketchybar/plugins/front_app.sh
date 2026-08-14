#!/usr/bin/env bash

ICON_MAP_FN="$HOME/.config/sketchybar/plugins/icon_map.sh"

if [ "$SENDER" = "front_app_switched" ]; then
  if [ -f "$ICON_MAP_FN" ]; then
    ICON=$("$ICON_MAP_FN" "$INFO" 2>/dev/null)
  else
    ICON=""
  fi
  
  if [ -z "$ICON" ]; then
    ICON=""
  fi
  
  APP_NAME="$INFO"
  if [ ${#APP_NAME} -gt 14 ]; then
    APP_NAME="${APP_NAME:0:12}…"
  fi
  
  sketchybar --set "$NAME" icon="$ICON" label="$APP_NAME"
fi
