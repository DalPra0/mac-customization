#!/usr/bin/env bash

SID="${NAME##*.}"

case "$SENDER" in
  "mouse.clicked")
    case "$SID" in
      1) KC=18 ;;
      2) KC=19 ;;
      3) KC=20 ;;
      4) KC=21 ;;
      5) KC=23 ;;
      *) KC=18 ;;
    esac
    osascript -e "tell application \"System Events\" to key code $KC using control down" 2>/dev/null || open -a "Mission Control"
    exit 0
    ;;
esac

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
