#!/usr/bin/env bash

if [ "$SELECTED" = "true" ]; then
  sketchybar --set "$NAME" background.drawing=on \
                           background.color=0xffcba6f7 \
                           icon.color=0xff11111b
else
  sketchybar --set "$NAME" background.drawing=on \
                           background.color=0xff313244 \
                           icon.color=0xffcdd6f4
fi
