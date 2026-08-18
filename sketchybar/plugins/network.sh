#!/usr/bin/env bash

ITEM_NAME="${NAME:-network}"

case "$SENDER" in
  "mouse.entered")
    touch /tmp/sketchybar_popup_open
    sketchybar --set front_app popup.drawing=off \
               --set ollama popup.drawing=off \
               --set git popup.drawing=off \
               --set battery popup.drawing=off \
               --set volume popup.drawing=off \
               --set media.title popup.drawing=off \
               --set "$ITEM_NAME" popup.drawing=on
    IP_LOCAL=$(ipconfig getifaddr en0 2>/dev/null || echo "127.0.0.1")
    SSID=$(networksetup -getairportnetwork en0 2>/dev/null | awk -F': ' '{print $2}')
    if [ -z "$SSID" ] || [[ "$SSID" == *"not associated"* ]]; then SSID="Desconectado"; fi
    sketchybar --set network.ssid label="Wi-Fi: $SSID" \
               --set network.ip label="IP Local: $IP_LOCAL (Copiar)"
    exit 0
    ;;
  "mouse.exited"|"mouse.exited.global")
    rm -f /tmp/sketchybar_popup_open
    sketchybar --set "$ITEM_NAME" popup.drawing=off
    exit 0
    ;;
esac

UPFILE="/tmp/sketchybar_net_up"
DOWNFILE="/tmp/sketchybar_net_down"
TIMEFILE="/tmp/sketchybar_net_time"

NET_BYTES=$(netstat -ibn | awk '/en0.*Link/ {print $7, $10; exit}')
IN_BYTES=$(echo $NET_BYTES | awk '{print $1}')
OUT_BYTES=$(echo $NET_BYTES | awk '{print $2}')
NOW=$(date +%s)

if [ -f "$UPFILE" ] && [ -f "$DOWNFILE" ] && [ -f "$TIMEFILE" ]; then
  PREV_IN=$(cat "$DOWNFILE")
  PREV_OUT=$(cat "$UPFILE")
  PREV_TIME=$(cat "$TIMEFILE")
  
  INTERVAL=$((NOW - PREV_TIME))
  if [ "$INTERVAL" -le 0 ]; then INTERVAL=1; fi
  
  DIFF_IN=$(( (IN_BYTES - PREV_IN) / INTERVAL ))
  DIFF_OUT=$(( (OUT_BYTES - PREV_OUT) / INTERVAL ))
  
  if [ "$DIFF_IN" -ge 1048576 ]; then
    DOWN_STR=$(awk -v b="$DIFF_IN" 'BEGIN {printf "%.1fM", b/1048576}')
  elif [ "$DIFF_IN" -ge 1024 ]; then
    DOWN_STR=$(awk -v b="$DIFF_IN" 'BEGIN {printf "%.0fK", b/1024}')
  else
    DOWN_STR="${DIFF_IN}B"
  fi
  
  if [ "$DIFF_OUT" -ge 1048576 ]; then
    UP_STR=$(awk -v b="$DIFF_OUT" 'BEGIN {printf "%.1fM", b/1048576}')
  elif [ "$DIFF_OUT" -ge 1024 ]; then
    UP_STR=$(awk -v b="$DIFF_OUT" 'BEGIN {printf "%.0fK", b/1024}')
  else
    UP_STR="${DIFF_OUT}B"
  fi
else
  DOWN_STR="0K"
  UP_STR="0K"
fi

echo "$IN_BYTES" > "$DOWNFILE"
echo "$OUT_BYTES" > "$UPFILE"
echo "$NOW" > "$TIMEFILE"

sketchybar --set "$ITEM_NAME" label="↓$DOWN_STR" \
           --set network.up label="Upload: ↑$UP_STR/s"
