#!/usr/bin/env bash

SID="${NAME##*.}"

if [ "$SELECTED" = "true" ]; then
  sketchybar --set "$NAME" \
    icon="$SID" \
    icon.color=0xff11111b \
    background.color=0xffcba6f7 \
    background.drawing=on
else
  sketchybar --set "$NAME" \
    icon="$SID" \
    icon.color=0xffcdd6f4 \
    background.color=0xff313244 \
    background.drawing=on
fi
