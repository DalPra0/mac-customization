#!/usr/bin/env bash

CPU_USAGE=$(top -l 1 -n 0 | awk '/CPU usage/ {print $3}' | tr -d '%' | awk '{printf "%.0f", $1}')

if [ -z "$CPU_USAGE" ]; then
  CPU_USAGE="0"
fi

if [ "$CPU_USAGE" -gt 80 ]; then
  COLOR=0xfff38ba8 # Red
elif [ "$CPU_USAGE" -gt 50 ]; then
  COLOR=0xfffab387 # Peach
else
  COLOR=0xffa6e3a1 # Green
fi

sketchybar --set "$NAME" icon="󰻠" icon.color="$COLOR" label="${CPU_USAGE}%"
