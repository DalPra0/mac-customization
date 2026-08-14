#!/usr/bin/env bash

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
else
  DOWN_STR="0K"
fi

echo "$IN_BYTES" > "$DOWNFILE"
echo "$OUT_BYTES" > "$UPFILE"
echo "$NOW" > "$TIMEFILE"

sketchybar --set "$NAME" label="↓$DOWN_STR"

# Update popup details
IP_LOCAL=$(ipconfig getifaddr en0 2>/dev/null || echo "127.0.0.1")
SSID=$(networksetup -getairportnetwork en0 2>/dev/null | awk -F': ' '{print $2}')
if [ -z "$SSID" ]; then SSID="Wi-Fi"; fi

sketchybar --set network.ip label="IP: $IP_LOCAL" \
           --set network.ssid label="Rede: $SSID"
