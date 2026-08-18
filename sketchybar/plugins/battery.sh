#!/usr/bin/env bash

ITEM_NAME="${NAME:-battery}"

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
    exit 0
    ;;
  "mouse.exited"|"mouse.exited.global")
    rm -f /tmp/sketchybar_popup_open
    sketchybar --set "$ITEM_NAME" popup.drawing=off
    exit 0
    ;;
esac

PERCENTAGE=$(pmset -g batt | grep -Eo "\d+%" | head -1 | tr -d '%')
CHARGING=$(pmset -g batt | grep 'AC Power')
TIME_LEFT=$(pmset -g batt | grep -Eo "\d+:\d+" | head -1)
LOW_POWER=$(pmset -g | grep lowpowermode | awk '{print $2}')

if [ -z "$PERCENTAGE" ]; then
  exit 0
fi

if [ "$LOW_POWER" = "1" ]; then
  ICON="󰌪"
  COLOR=0xfff9e2af # Amarelo Dourado Apple Low Power Mode
  if [ -n "$CHARGING" ]; then
    STATUS_TEXT="Carregando (Modo Economia)"
  else
    STATUS_TEXT="Modo Economia Ativo"
  fi
elif [ -n "$CHARGING" ]; then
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

if [ "$LOW_POWER" = "1" ]; then
  LPM_ICON="󰌪"
  LPM_LABEL="Economia de Energia: [LIGADO]"
  LPM_COLOR=0xfff9e2af
else
  LPM_ICON="󰌪"
  LPM_LABEL="Economia de Energia: [DESLIGADO]"
  LPM_COLOR=0xff6c7086
fi

sketchybar --set "$ITEM_NAME" icon="$ICON" icon.color="$COLOR" label="${PERCENTAGE}%" label.color="$COLOR" \
           --set battery.status label="$STATUS_TEXT" \
           --set battery.time label="$TIME_STR" \
           --set battery.lpm icon="$LPM_ICON" icon.color="$LPM_COLOR" label="$LPM_LABEL"
