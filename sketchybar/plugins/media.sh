#!/usr/bin/env bash

case "$SENDER" in
  "mouse.entered")
    sketchybar --set front_app popup.drawing=off \
               --set ollama popup.drawing=off \
               --set battery popup.drawing=off \
               --set network popup.drawing=off \
               --set media.title popup.drawing=on
    ;;
  "mouse.exited"|"mouse.exited.global")
    sketchybar --set media.title popup.drawing=off
    ;;
  *)
    if ! pgrep -x "Spotify" >/dev/null; then
      sketchybar --set media.logo drawing=off \
                 --set media.prev drawing=off \
                 --set media.play drawing=off \
                 --set media.next drawing=off \
                 --set media.title drawing=off
      exit 0
    fi

    # Single atomic osascript call to fetch all properties at once
    SPOTIFY_INFO=$(osascript -e '
      tell application "Spotify"
        if it is running then
          return (player state as string) & "	" & (artist of current track as string) & "	" & (name of current track as string) & "	" & (album of current track as string)
        end if
      end tell
    ' 2>/dev/null)

    IFS=$'\t' read -r STATE ARTIST TRACK ALBUM <<< "$SPOTIFY_INFO"

    if [ "$STATE" = "playing" ] || [ "$STATE" = "paused" ]; then
      TITLE="$TRACK"
      if [ "$STATE" = "playing" ]; then
        PLAY_ICON="󰏤"
        WAVES=(" ▃▅" "▃▅▃" "▅▃▅" "▃ ▃")
        WAVE_IDX=$(cat /tmp/sketchybar_wave 2>/dev/null || echo 0)
        NEXT_IDX=$(( (WAVE_IDX + 1) % 4 ))
        echo "$NEXT_IDX" > /tmp/sketchybar_wave
        WAVE_STR="${WAVES[$WAVE_IDX]}"
        LOGO_ICON=" $WAVE_STR"
      else
        PLAY_ICON="󰐊"
        LOGO_ICON=""
      fi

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
