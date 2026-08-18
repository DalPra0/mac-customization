#!/usr/bin/env bash

ITEM_NAME="${NAME:-volume}"

case "$SENDER" in
  "mouse.entered")
    touch /tmp/sketchybar_popup_open
    sketchybar --set front_app popup.drawing=off \
               --set ollama popup.drawing=off \
               --set git popup.drawing=off \
               --set battery popup.drawing=off \
               --set network popup.drawing=off \
               --set media.title popup.drawing=off \
               --set "$ITEM_NAME" popup.drawing=on
    exit 0
    ;;
  "mouse.exited"|"mouse.exited.global")
    rm -f /tmp/sketchybar_popup_open
    sketchybar --set "$ITEM_NAME" popup.drawing=off
    exit 0
    ;;
esac

VOLUME=$(osascript -e "output volume of (get volume settings)" 2>/dev/null || echo "0")
MUTED=$(osascript -e "output muted of (get volume settings)" 2>/dev/null || echo "false")

if [ "$MUTED" = "true" ] || [ "$VOLUME" -eq 0 ]; then
  ICON="󰝟"
  COLOR=0xff6c7086
  MUTE_LABEL="Desmutar Áudio"
  BAR_STR="[░░░░░░░░░░] 0% (Mudo)"
elif [ "$VOLUME" -lt 30 ]; then
  ICON="󰕿"
  COLOR=0xfffab387
  MUTE_LABEL="Mutar Áudio"
elif [ "$VOLUME" -lt 70 ]; then
  ICON="󰖀"
  COLOR=0xfffab387
  MUTE_LABEL="Mutar Áudio"
else
  ICON="󰕾"
  COLOR=0xfff5c2e7
  MUTE_LABEL="Mutar Áudio"
fi

if [ "$MUTED" != "true" ] && [ "$VOLUME" -gt 0 ]; then
  FULL_BLOCKS=$(( VOLUME / 10 ))
  EMPTY_BLOCKS=$(( 10 - FULL_BLOCKS ))
  BAR=""
  for ((i=0; i<FULL_BLOCKS; i++)); do BAR="${BAR}█"; done
  for ((i=0; i<EMPTY_BLOCKS; i++)); do BAR="${BAR}░"; done
  BAR_STR="[$BAR] ${VOLUME}%"
fi

sketchybar --set "$ITEM_NAME" icon="$ICON" icon.color="$COLOR" label="${VOLUME}%" \
           --set volume.bar label="$BAR_STR" \
           --set volume.mute label="$MUTE_LABEL"
