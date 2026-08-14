#!/usr/bin/env bash

OLLAMA_PS=$(curl -s --connect-timeout 0.5 http://localhost:11434/api/ps 2>/dev/null)

if [ -n "$OLLAMA_PS" ] && [[ "$OLLAMA_PS" != *"offline"* ]]; then
  MODEL=$(echo "$OLLAMA_PS" | grep -o '"name":"[^"]*"' | head -1 | cut -d'"' -f4 | cut -d':' -f1)
  if [ -z "$MODEL" ]; then
    MODEL="ready"
  fi
  sketchybar --set "$NAME" icon="󰚩" icon.color=0xffa6e3a1 label="AI: $MODEL" label.color=0xffcdd6f4
else
  sketchybar --set "$NAME" icon="󰚩" icon.color=0xff6c7086 label="AI: off" label.color=0xff6c7086 click_script="open -a Ollama 2>/dev/null || ollama serve &"
fi
