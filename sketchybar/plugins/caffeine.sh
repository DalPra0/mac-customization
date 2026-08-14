#!/usr/bin/env bash

PID_FILE="/tmp/sketchybar_caffeine.pid"

if [ "$1" = "toggle" ] || [ "$SENDER" = "mouse.clicked" ]; then
  if [ -f "$PID_FILE" ] && kill -0 "$(cat "$PID_FILE")" 2>/dev/null; then
    kill "$(cat "$PID_FILE")" 2>/dev/null
    rm -f "$PID_FILE"
  else
    caffeinate -d -i -m -u &
    echo $! > "$PID_FILE"
  fi
fi

if [ -f "$PID_FILE" ] && kill -0 "$(cat "$PID_FILE")" 2>/dev/null; then
  sketchybar --set "$NAME" icon="☕" icon.color=0xfffab387 label="On" label.color=0xfffab387
else
  sketchybar --set "$NAME" icon="☕" icon.color=0xff6c7086 label="Off" label.color=0xff6c7086
fi
