#!/usr/bin/env bash

ITEM_NAME="${NAME:-stats}"

case "$1" in
  "purge")
    sudo -n purge 2>/dev/null || osascript -e 'do shell script "purge" with administrator privileges' 2>/dev/null &
    sketchybar --set "$ITEM_NAME" popup.drawing=off
    exit 0
    ;;
  "activity")
    open -a "Activity Monitor"
    sketchybar --set "$ITEM_NAME" popup.drawing=off
    exit 0
    ;;
esac

case "$SENDER" in
  "mouse.entered")
    touch /tmp/sketchybar_popup_open
    sketchybar --set front_app popup.drawing=off \
               --set ollama popup.drawing=off \
               --set git popup.drawing=off \
               --set battery popup.drawing=off \
               --set network popup.drawing=off \
               --set volume popup.drawing=off \
               --set media.title popup.drawing=off \
               --set "$ITEM_NAME" popup.drawing=on
    
    # Detalhes ao passar o mouse
    DISK_FREE=$(df -h / | awk 'NR==2 {print $4}')
    TOP_APP=$(ps -A -o %cpu,comm -r | head -n 2 | tail -n 1 | awk '{name=$2; for(i=3;i<=NF;i++) name=name" "$i; sub(".*/", "", name); printf "%s (%.1f%%)", name, $1}')
    
    sketchybar --set stats.disk label="SSD: $DISK_FREE Livres" \
               --set stats.top label="Top App: $TOP_APP"
    exit 0
    ;;
  "mouse.exited"|"mouse.exited.global")
    rm -f /tmp/sketchybar_popup_open
    sketchybar --set "$ITEM_NAME" popup.drawing=off
    exit 0
    ;;
esac

# Cálculo rápido de RAM usada no macOS
RAM_PAGES=$(vm_stat 2>/dev/null)
PAGE_SIZE=$(pagesize 2>/dev/null || echo 16384)

P_ACTIVE=$(echo "$RAM_PAGES" | awk '/Pages active/ {gsub("\\.", "", $3); print $3}')
P_WIRED=$(echo "$RAM_PAGES" | awk '/Pages wired down/ {gsub("\\.", "", $4); print $4}')
P_OCCUPIED=$(echo "$RAM_PAGES" | awk '/Pages occupied by compressor/ {gsub("\\.", "", $5); print $5}')

TOTAL_USED_PAGES=$(( P_ACTIVE + P_WIRED + P_OCCUPIED ))
USED_BYTES=$(( TOTAL_USED_PAGES * PAGE_SIZE ))
USED_GB=$(awk -v b="$USED_BYTES" 'BEGIN {printf "%.1f", b/1073741824}')

# Cálculo rápido de CPU
CPU_IDLE=$(top -l 1 -n 0 | awk '/CPU usage/ {gsub("%", "", $7); print $7}' | cut -d'.' -f1)
if [ -n "$CPU_IDLE" ]; then
  CPU_USAGE=$(( 100 - CPU_IDLE ))
  if [ "$CPU_USAGE" -lt 0 ]; then CPU_USAGE=0; fi
else
  CPU_USAGE="5"
fi

if [ "$CPU_USAGE" -ge 80 ]; then
  CPU_COLOR=0xfff38ba8 # Vermelho
elif [ "$CPU_USAGE" -ge 50 ]; then
  CPU_COLOR=0xfffab387 # Laranja
else
  CPU_COLOR=0xff89b4fa # Azul
fi

sketchybar --set "$ITEM_NAME" icon="󰍛" icon.color="$CPU_COLOR" label="${USED_GB}G" \
           --set stats.ram label="RAM: ${USED_GB} GB / 24.0 GB" \
           --set stats.cpu label="CPU: ${CPU_USAGE}% (Apple M4)"
