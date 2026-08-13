#!/usr/bin/env bash

STATE="stopped"
TITLE=""
ARTIST=""

if pgrep -x "Spotify" >/dev/null; then
  STATE=$(osascript -e 'tell application "Spotify" to player state as string' 2>/dev/null || echo "stopped")
  if [ "$STATE" = "playing" ]; then
    ARTIST=$(osascript -e 'tell application "Spotify" to artist of current track as string' 2>/dev/null)
    TRACK=$(osascript -e 'tell application "Spotify" to name of current track as string' 2>/dev/null)
    TITLE="$ARTIST - $TRACK"
  fi
elif pgrep -x "Music" >/dev/null; then
  STATE=$(osascript -e 'tell application "Music" to player state as string' 2>/dev/null || echo "stopped")
  if [ "$STATE" = "playing" ]; then
    ARTIST=$(osascript -e 'tell application "Music" to artist of current track as string' 2>/dev/null)
    TRACK=$(osascript -e 'tell application "Music" to name of current track as string' 2>/dev/null)
    TITLE="$ARTIST - $TRACK"
  fi
fi

if [ -n "$TITLE" ]; then
  if [ ${#TITLE} -gt 35 ]; then
    TITLE="${TITLE:0:32}..."
  fi
  sketchybar --set "$NAME" drawing=on label="$TITLE" icon=""
else
  sketchybar --set "$NAME" drawing=off
fi
