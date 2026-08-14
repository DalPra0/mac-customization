#!/usr/bin/env bash

# Animated Mascot (Bongo Cat / Anime Pet)
MASCOT_FRAMES=(
  "ฅ^•ﻌ•^ฅ"
  "(=^ ◡ ^=)"
  "( ˘ ³˘)♥"
  "(=^･ω･^=)"
)

FRAME_IDX=$(cat /tmp/sketchybar_mascot_frame 2>/dev/null || echo 0)
NEXT_IDX=$(( (FRAME_IDX + 1) % ${#MASCOT_FRAMES[@]} ))
echo "$NEXT_IDX" > /tmp/sketchybar_mascot_frame

CURRENT_MASCOT="${MASCOT_FRAMES[$FRAME_IDX]}"

if pgrep -x "Spotify" >/dev/null; then
  STATE=$(osascript -e 'tell application "Spotify" to player state as string' 2>/dev/null || echo "stopped")
  if [ "$STATE" = "playing" ]; then
    CURRENT_MASCOT="󰎆 $CURRENT_MASCOT"
  fi
fi

sketchybar --set "$NAME" label="$CURRENT_MASCOT"
