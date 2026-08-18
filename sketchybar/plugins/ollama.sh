#!/usr/bin/env bash

ITEM_NAME="${NAME:-ollama}"

if [ "$1" = "stop" ] || [ "$1" = "kill" ]; then
  # Descarrega todos os modelos da VRAM imediatamente
  for model in $(ollama ps 2>/dev/null | awk 'NR>1 {print $1}'); do
    ollama stop "$model" >/dev/null 2>&1
  done
  sketchybar --set "$ITEM_NAME" icon="󱙺" icon.color=0xff94e2d5 label="Standby" \
             --set ollama.model label="Modelo: Nenhum (Descarregado)" \
             --set ollama.vram label="VRAM: 0 GB / 24GB" \
             --set ollama.status label="Status: Memória 100% Liberada" \
             --set "$ITEM_NAME" popup.drawing=off
  exit 0
fi

case "$SENDER" in
  "mouse.entered")
    touch /tmp/sketchybar_popup_open
    sketchybar --set front_app popup.drawing=off \
               --set git popup.drawing=off \
               --set battery popup.drawing=off \
               --set network popup.drawing=off \
               --set volume popup.drawing=off \
               --set media.title popup.drawing=off \
               --set "$ITEM_NAME" popup.drawing=on
    COUNT=$(ollama list 2>/dev/null | tail -n +2 | grep -c . || echo 0)
    sketchybar --set ollama.count label="Modelos: $COUNT instalados"
    exit 0
    ;;
  "mouse.exited"|"mouse.exited.global")
    rm -f /tmp/sketchybar_popup_open
    sketchybar --set "$ITEM_NAME" popup.drawing=off
    exit 0
    ;;
esac

OLLAMA_PS=$(curl -s --connect-timeout 0.2 http://localhost:11434/api/ps 2>/dev/null)

if [ -n "$OLLAMA_PS" ] && [[ "$OLLAMA_PS" != *"offline"* ]]; then
  MODEL=$(echo "$OLLAMA_PS" | grep -o '"name":"[^"]*"' | head -1 | cut -d'"' -f4 | cut -d':' -f1)
  SIZE_VRAM=$(echo "$OLLAMA_PS" | grep -o '"size_vram":[0-9]*' | head -1 | cut -d':' -f2)
  
  if [ -z "$MODEL" ]; then
    MODEL="Standby"
    VRAM_STR="0 GB"
  else
    if [ -n "$SIZE_VRAM" ] && [ "$SIZE_VRAM" -gt 0 ]; then
      VRAM_STR=$(awk -v b="$SIZE_VRAM" 'BEGIN {printf "%.1f GB", b/1073741824}')
    else
      VRAM_STR="Ativo"
    fi
  fi
  
  LABEL="$MODEL"
  COLOR=0xffa6e3a1
  STATUS_STR="Status: Online (Metal GPU)"
else
  MODEL="Standby"
  VRAM_STR="0 GB"
  LABEL="IA: Standby"
  COLOR=0xff94e2d5
  STATUS_STR="Status: Pronto para Uso"
fi

sketchybar --set "$ITEM_NAME" icon="󱙺" icon.color="$COLOR" label="$LABEL" \
           --set ollama.model label="Modelo: $MODEL" \
           --set ollama.vram label="VRAM: $VRAM_STR / 24GB" \
           --set ollama.status label="$STATUS_STR"
