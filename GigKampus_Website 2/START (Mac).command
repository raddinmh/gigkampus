#!/bin/bash
cd "$(dirname "$0")"
echo "Starting GigKampus at http://localhost:8080  (close this window to stop)"
if command -v python3 >/dev/null 2>&1; then
  (sleep 1; open "http://localhost:8080") &
  python3 -m http.server 8080
else
  open index.html
fi
