#!/usr/bin/env bash

ITEM_NAME="${NAME:-warp}"
WARP_CLI="/usr/local/bin/warp-cli"
if [ ! -x "$WARP_CLI" ]; then
  WARP_CLI=$(which warp-cli 2>/dev/null)
fi

if [ "$1" = "toggle" ] || [ "$SENDER" = "mouse.clicked" ]; then
  CURRENT_STATUS=$("$WARP_CLI" status 2>&1)
  if echo "$CURRENT_STATUS" | grep -iq "Status update: Connected"; then
    "$WARP_CLI" disconnect >/dev/null 2>&1
  else
    "$WARP_CLI" connect >/dev/null 2>&1
  fi
  sleep 0.4
fi

STATUS=$("$WARP_CLI" status 2>&1)

if echo "$STATUS" | grep -iq "Status update: Connected"; then
  ICON="󰒄"
  COLOR=0xfffab387 # Cloudflare Orange
  LABEL="On"
elif echo "$STATUS" | grep -iq "Connecting"; then
  ICON="󰒄"
  COLOR=0xfff9e2af # Yellow
  LABEL="..."
else
  ICON="󰒄"
  COLOR=0xff6c7086 # Dim Gray
  LABEL="Off"
fi

sketchybar --set "$ITEM_NAME" icon="$ICON" icon.color="$COLOR" label="$LABEL" label.color="$COLOR"
