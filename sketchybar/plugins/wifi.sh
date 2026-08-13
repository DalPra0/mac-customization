#!/usr/bin/env bash

SSID=$(networksetup -getairportnetwork en0 2>/dev/null | awk -F': ' '{print $2}')
if [ -z "$SSID" ] || [[ "$SSID" == *"not associated"* ]] || [[ "$SSID" == *"Error"* ]]; then
  SSID=$(ipconfig getsummary en0 2>/dev/null | awk -F ': ' '/  SSID : / {print $2}')
fi

if [ -z "$SSID" ] || [[ "$SSID" == *"not associated"* ]]; then
  ICON="󰤮"
  LABEL="Off"
else
  ICON="󰤨"
  LABEL="$SSID"
fi

sketchybar --set "$NAME" icon="$ICON" label="$LABEL"
