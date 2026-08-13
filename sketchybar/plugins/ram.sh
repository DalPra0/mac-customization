#!/usr/bin/env bash

FREE=$(memory_pressure | awk '/System-wide memory free percentage:/ {print $5}' | tr -d '%')
if [ -n "$FREE" ]; then
  USED=$((100 - FREE))
else
  USED=0
fi

if [ "$USED" -gt 85 ]; then
  COLOR=0xfff38ba8 # Red
elif [ "$USED" -gt 65 ]; then
  COLOR=0xfffab387 # Peach
else
  COLOR=0xff89b4fa # Blue
fi

sketchybar --set "$NAME" icon="󰍛" icon.color="$COLOR" label="${USED}%"
