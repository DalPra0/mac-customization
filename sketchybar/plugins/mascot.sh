#!/usr/bin/env bash

# Pac-Man Arcade Animation
FRAMES=(
  "󰮯 󰊠 󰊠"
  "󰮯  󰊠"
  "󰮯   "
  "󰊠 󰮯 "
)

IDX=$(cat /tmp/sketchybar_pacman 2>/dev/null || echo 0)
NEXT=$(( (IDX + 1) % ${#FRAMES[@]} ))
echo "$NEXT" > /tmp/sketchybar_pacman

sketchybar --set "$NAME" label="${FRAMES[$IDX]}"
