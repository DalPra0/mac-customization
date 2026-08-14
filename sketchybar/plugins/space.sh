#!/usr/bin/env bash

ICON_MAP_FN="$HOME/.config/sketchybar/plugins/icon_map.sh"
SID="${NAME##*.}"

FOCUSED=$(aerospace list-workspaces --focused 2>/dev/null || echo "1")
APPS=$(aerospace list-windows --workspace "$SID" --format "%{app-name}" 2>/dev/null | grep -v -E "(Helper|Crash|Window|Notification|daemon|System Events)" | sort -u | head -3)

ICONS=""
if [ -n "$APPS" ] && [ -f "$ICON_MAP_FN" ]; then
  ICONS=$("$ICON_MAP_FN" $APPS 2>/dev/null)
fi

if [ "$FOCUSED" = "$SID" ]; then
  BG_COLOR=0xffcba6f7
  TEXT_COLOR=0xff11111b
  DRAW_BG=on
elif [ -n "$ICONS" ]; then
  BG_COLOR=0xff313244
  TEXT_COLOR=0xffcdd6f4
  DRAW_BG=on
else
  BG_COLOR=0x00000000
  TEXT_COLOR=0xff6c7086
  DRAW_BG=off
fi

sketchybar --set "$NAME" \
  icon="$SID" \
  icon.color="$TEXT_COLOR" \
  label="$ICONS" \
  label.color="$TEXT_COLOR" \
  label.font="sketchybar-app-font:Regular:12.0" \
  background.color="$BG_COLOR" \
  background.corner_radius=6 \
  background.height=22 \
  background.drawing="$DRAW_BG" \
  click_script="aerospace workspace $SID"
