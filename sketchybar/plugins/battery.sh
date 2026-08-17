#!/usr/bin/env bash

ITEM_NAME="${NAME:-battery}"

case "$SENDER" in
  "mouse.entered")
    sketchybar --set front_app popup.drawing=off \
               --set ollama popup.drawing=off \
               --set network popup.drawing=off \
               --set media.title popup.drawing=off \
               --set "$ITEM_NAME" popup.drawing=on
    ;;
  "mouse.exited"|"mouse.exited.global")
    sketchybar --set "$ITEM_NAME" popup.drawing=off
    ;;
  *)
    PERCENTAGE=$(pmset -g batt | grep -Eo "\d+%" | head -1 | tr -d '%')
    CHARGING=$(pmset -g batt | grep 'AC Power')
    TIME_LEFT=$(pmset -g batt | grep -Eo "\d+:\d+" | head -1)

    if [ -z "$PERCENTAGE" ]; then
      exit 0
    fi

    if [ -n "$CHARGING" ]; then
      ICON="󰂄"
      COLOR=0xff89dceb
      STATUS_TEXT="Conectado à Tomada"
    elif [ "$PERCENTAGE" -ge 80 ]; then
      ICON="󰁹"
      COLOR=0xffa6e3a1
      STATUS_TEXT="Bateria Alta"
    elif [ "$PERCENTAGE" -ge 50 ]; then
      ICON="󰂀"
      COLOR=0xff94e2d5
      STATUS_TEXT="Bateria Normal"
    elif [ "$PERCENTAGE" -ge 20 ]; then
      ICON="󰁾"
      COLOR=0xfff9e2af
      STATUS_TEXT="Bateria Baixa"
    else
      ICON="󰁺"
      COLOR=0xfff38ba8
      STATUS_TEXT="Bateria Crítica"
    fi

    if [ -n "$TIME_LEFT" ]; then
      TIME_STR="Restante: ${TIME_LEFT}h"
    else
      TIME_STR="100% / Carregado"
    fi

    sketchybar --set "$ITEM_NAME" icon="$ICON" icon.color="$COLOR" label="${PERCENTAGE}%" \
               --set battery.status label="$STATUS_TEXT" \
               --set battery.time label="$TIME_STR"
    ;;
esac
