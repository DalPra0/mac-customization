#!/usr/bin/env bash

case "$SENDER" in
  "mouse.entered")
    sketchybar --set media.title popup.drawing=on
    ;;
  "mouse.exited"|"mouse.exited.global")
    sketchybar --set media.title popup.drawing=off
    ;;
  *)
    STATE="stopped"
    TITLE=""
    ARTIST=""
    ALBUM=""

    if pgrep -x "Spotify" >/dev/null; then
      STATE=$(osascript -e 'tell application "Spotify" to player state as string' 2>/dev/null || echo "stopped")
      if [ "$STATE" = "playing" ] || [ "$STATE" = "paused" ]; then
        ARTIST=$(osascript -e 'tell application "Spotify" to artist of current track as string' 2>/dev/null)
        TRACK=$(osascript -e 'tell application "Spotify" to name of current track as string' 2>/dev/null)
        ALBUM=$(osascript -e 'tell application "Spotify" to album of current track as string' 2>/dev/null)
        TITLE="$TRACK"
        
        if [ "$STATE" = "playing" ]; then
          PLAY_ICON="󰏤" # pause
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
        SHORT_TITLE="${TITLE:0:14}…"
      else
        SHORT_TITLE="$TITLE"
      fi
      
      sketchybar --set media.logo drawing=on icon="$LOGO_ICON" \
                 --set media.prev drawing=on \
                 --set media.play drawing=on icon="$PLAY_ICON" \
                 --set media.next drawing=on \
                 --set media.title drawing=on label="$SHORT_TITLE" \
                 --set media.artist label="Artista: ${ARTIST:-Desconhecido}" \
                 --set media.album label="Álbum: ${ALBUM:-Single}"
    else
      sketchybar --set media.logo drawing=off \
                 --set media.prev drawing=off \
                 --set media.play drawing=off \
                 --set media.next drawing=off \
                 --set media.title drawing=off
    fi
    ;;
esac
