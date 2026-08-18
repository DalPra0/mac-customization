#!/usr/bin/env bash

ITEM_NAME="${NAME:-git}"

case "$SENDER" in
  "mouse.entered")
    touch /tmp/sketchybar_popup_open
    sketchybar --set front_app popup.drawing=off \
               --set ollama popup.drawing=off \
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

REPO_DIR="$HOME/mac-customization"

if [ -d "$REPO_DIR/.git" ]; then
  BRANCH=$(git -C "$REPO_DIR" branch --show-current 2>/dev/null)
  MODIFIED=$(git -C "$REPO_DIR" status --porcelain 2>/dev/null | wc -l | tr -d ' ')
  LAST_HASH=$(git -C "$REPO_DIR" rev-parse --short HEAD 2>/dev/null || echo "init")
  
  if [ -n "$BRANCH" ]; then
    if [ "$MODIFIED" -gt 0 ]; then
      LABEL="$BRANCH *$MODIFIED"
      COLOR=0xfff9e2af
      STATUS_STR="Status: $MODIFIED modificado(s)"
    else
      LABEL="$BRANCH"
      COLOR=0xffcba6f7
      STATUS_STR="Status: Limpo e Sincronizado"
    fi
    sketchybar --set "$ITEM_NAME" drawing=on icon="" icon.color="$COLOR" label="$LABEL" \
               --set git.branch icon="" label="Branch: $BRANCH" \
               --set git.status icon="󰄬" label="$STATUS_STR"
  else
    sketchybar --set "$ITEM_NAME" drawing=off
  fi
else
  sketchybar --set "$ITEM_NAME" drawing=off
fi
