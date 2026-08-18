#!/usr/bin/env bash

SID="${NAME##*.}"
ACTIVE_FILE="/tmp/sketchybar_active_space"

if [ ! -f "$ACTIVE_FILE" ]; then
  echo "1" > "$ACTIVE_FILE"
fi

CURRENT=$(cat "$ACTIVE_FILE" 2>/dev/null || echo "1")

case "$SENDER" in
  "mouse.clicked")
    echo "$SID" > "$ACTIVE_FILE"
    
    # Atualiza visualmente todos os 5 workspaces na hora
    for i in 1 2 3 4 5; do
      if [ "$i" = "$SID" ]; then
        sketchybar --set "space.$i" icon.color=0xff11111b background.color=0xffcba6f7
      else
        sketchybar --set "space.$i" icon.color=0xffcdd6f4 background.color=0xff313244
      fi
    done
    
    # Executa a troca de desktop no macOS
    case "$SID" in
      1) KC=18 ;;
      2) KC=19 ;;
      3) KC=20 ;;
      4) KC=21 ;;
      5) KC=23 ;;
      *) KC=18 ;;
    esac
    osascript -e "tell application \"System Events\" to key code $KC using control down" 2>/dev/null || true
    exit 0
    ;;
esac

# Atualização de estado inicial / evento
if [ "$CURRENT" = "$SID" ]; then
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
