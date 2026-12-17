#!/usr/bin/env bash
SRC="$HOME/Downloads"
DEST="gdrive:Downloads-Backup"
mkdir -p "$SRC"
command -v inotifywait >/dev/null || sudo apt-get install -y inotify-tools
rclone copy "$SRC" "$DEST" --update --log-level INFO
while true; do
  inotifywait -r -t 300 -e close_write -e moved_to -e create "$SRC" >/dev/null 2>&1
  sleep 2
  rclone copy "$SRC" "$DEST" --update --log-level INFO
done
