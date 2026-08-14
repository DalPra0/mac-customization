#!/usr/bin/env bash

STATE="stopped"
TITLE=""
ARTIST=""

if pgrep -x "Spotify" >/dev/null; then
  STATE=$(osascript -e 'tell application "Spotify" to player state as string' 2>/dev/null || echo "stopped")
  if [ "$STATE" = "playing" ] || [ "$STATE" = "paused" ]; then
    ARTIST=$(osascript -e 'tell application "Spotify" to artist of current track as string' 2>/dev/null)
    TRACK=$(osascript -e 'tell application "Spotify" to name of current track as string' 2>/dev/null)
    TITLE="$TRACK"
    
    if [ "$STATE" = "playing" ]; then
      PLAY_ICON="󰏤" # pause
      # Animated waveform
      WAVES=(" ▃▅" "▃▅▃" "▅▃▅" "▃ ▃")
      WAVE_IDX=$(cat /tmp/sketchybar_wave 2>/dev/null || echo 0)
      NEXT_IDX=$(( (WAVE_IDX + 1) % 4 ))
      echo "$NEXT_IDX" > /tmp/sketchybar_wave
      WAVE_STR="${WAVES[$WAVE_IDX]}"
      LOGO_ICON=" $WAVE_STR"
    else
      PLAY_ICON="󰐊" # play
      LOGO_ICON=""
    fi
  fi
fi

if [ -n "$TITLE" ]; then
  if [ ${#TITLE} -gt 16 ]; then
    TITLE="${TITLE:0:14}…"
  fi
  
  sketchybar --set media.logo drawing=on icon="$LOGO_ICON" \
             --set media.prev drawing=on \
             --set media.play drawing=on icon="$PLAY_ICON" \
             --set media.next drawing=on \
             --set media.title drawing=on label="$TITLE"
else
  sketchybar --set media.logo drawing=off \
             --set media.prev drawing=off \
             --set media.play drawing=off \
             --set media.next drawing=off \
             --set media.title drawing=off
fi
