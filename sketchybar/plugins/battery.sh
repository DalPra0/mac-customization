#!/usr/bin/env bash

PERCENTAGE=$(pmset -g batt | grep -Eo "\d+%" | head -1 | tr -d '%')
CHARGING=$(pmset -g batt | grep 'AC Power')
TIME_LEFT=$(pmset -g batt | grep -Eo "\d+:\d+" | head -1)

if [ -z "$PERCENTAGE" ]; then
  exit 0
fi

if [ -n "$CHARGING" ]; then
  ICON="󰂄"
  COLOR=0xff89dceb # Cyan
  STATUS_TEXT="Conectado à Tomada"
elif [ "$PERCENTAGE" -ge 80 ]; then
  ICON="󰁹"
  COLOR=0xffa6e3a1 # Green
  STATUS_TEXT="Bateria Alta"
elif [ "$PERCENTAGE" -ge 50 ]; then
  ICON="󰂀"
  COLOR=0xff94e2d5 # Teal
  STATUS_TEXT="Bateria Média"
elif [ "$PERCENTAGE" -ge 20 ]; then
  ICON="󰁾"
  COLOR=0xfff9e2af # Yellow
  STATUS_TEXT="Bateria Baixa"
else
  ICON="󰁺"
  COLOR=0xfff38ba8 # Red
  STATUS_TEXT="Bateria Crítica"
fi

sketchybar --set "$NAME" icon="$ICON" icon.color="$COLOR" label="${PERCENTAGE}%"

# Update popup details
if [ -n "$TIME_LEFT" ]; then
  TIME_STR="Restante: ${TIME_LEFT}h"
else
  TIME_STR="100% Carregado"
fi

sketchybar --set battery.status label="$STATUS_TEXT" \
           --set battery.time label="$TIME_STR"
