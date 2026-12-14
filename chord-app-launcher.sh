#!/usr/bin/env bash
# Starts a local-only web server for the F# chord cheat sheet (needed for MIDI) and opens it.
PORT=8765
DIR="$HOME/.local/share/chord-app"
if ! ss -ltn "sport = :$PORT" | grep -q LISTEN; then
  nohup python3 -I -m http.server "$PORT" --bind 127.0.0.1 --directory "$DIR" >/dev/null 2>&1 &
  for _ in $(seq 1 20); do
    ss -ltn "sport = :$PORT" | grep -q LISTEN && break
    sleep 0.2
  done
fi
xdg-open "http://localhost:$PORT/"
