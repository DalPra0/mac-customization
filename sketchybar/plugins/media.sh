#!/usr/bin/env bash

STATE="stopped"
TITLE=""
ARTIST=""

if pgrep -x "Spotify" >/dev/null; then
  STATE=$(osascript -e 'tell application "Spotify" to player state as string' 2>/dev/null || echo "stopped")
  if [ "$STATE" = "playing" ] || [ "$STATE" = "paused" ]; then
    ARTIST=$(osascript -e 'tell application "Spotify" to artist of current track as string' 2>/dev/null)
    TRACK=$(osascript -e 'tell application "Spotify" to name of current track as string' 2>/dev/null)
    TITLE="$ARTIST - $TRACK"
    if [ "$STATE" = "playing" ]; then
      PLAY_ICON="󰏤" # pause icon
    else
      PLAY_ICON="󰐊" # play icon
    fi
  fi
fi

if [ -n "$TITLE" ]; then
  if [ ${#TITLE} -gt 25 ]; then
    TITLE="${TITLE:0:23}..."
  fi
  sketchybar --set media.prev drawing=on \
             --set media.play drawing=on icon="$PLAY_ICON" \
             --set media.next drawing=on \
             --set media.title drawing=on label="$TITLE" \
             --set media_island drawing=on
else
  sketchybar --set media.prev drawing=off \
             --set media.play drawing=off \
             --set media.next drawing=off \
             --set media.title drawing=off \
             --set media_island drawing=off
fi
