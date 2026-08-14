#!/usr/bin/env bash

REPO_DIR="$HOME/mac-customization"

if [ -d "$REPO_DIR/.git" ]; then
  BRANCH=$(git -C "$REPO_DIR" branch --show-current 2>/dev/null)
  MODIFIED=$(git -C "$REPO_DIR" status --porcelain 2>/dev/null | wc -l | tr -d ' ')
  
  if [ -n "$BRANCH" ]; then
    if [ "$MODIFIED" -gt 0 ]; then
      LABEL="$BRANCH *$MODIFIED"
      COLOR=0xfff9e2af
    else
      LABEL="$BRANCH"
      COLOR=0xffcba6f7
    fi
    sketchybar --set "$NAME" drawing=on icon="" icon.color="$COLOR" label="$LABEL"
  else
    sketchybar --set "$NAME" drawing=off
  fi
else
  sketchybar --set "$NAME" drawing=off
fi
