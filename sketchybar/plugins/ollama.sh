#!/usr/bin/env bash

case "$SENDER" in
  "mouse.entered")
    sketchybar --set "$NAME" popup.drawing=on
    ;;
  "mouse.exited"|"mouse.exited.global")
    sketchybar --set "$NAME" popup.drawing=off
    ;;
  *)
    OLLAMA_PS=$(curl -s --connect-timeout 0.5 http://localhost:11434/api/ps 2>/dev/null)
    MODELS=$(ollama list 2>/dev/null | tail -n +2 | awk '{print $1}')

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
      COLOR=0xffa6e3a1 # Green
      STATUS_STR="Status: Online (Metal GPU)"
    else
      MODEL="Standby"
      VRAM_STR="0 GB"
      LABEL="IA: Standby"
      COLOR=0xff94e2d5 # Teal
      STATUS_STR="Status: Pronto para Uso"
    fi

    COUNT=$(echo "$MODELS" | grep -c . || echo 0)

    sketchybar --set "$NAME" icon="󱙺" icon.color="$COLOR" label="$LABEL" \
               --set ollama.model label="Modelo: $MODEL" \
               --set ollama.vram label="VRAM: $VRAM_STR / 24GB" \
               --set ollama.status label="$STATUS_STR" \
               --set ollama.count label="Modelos: $COUNT instalados"
    ;;
esac
