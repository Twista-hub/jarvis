#!/bin/bash
# Builds the three reels: HTML (bauen.py) -> 450 frames each (../render.cjs) -> MP4 (H.264, 30 fps, no sound).
set -euo pipefail
cd "$(dirname "$0")"
python3 bauen.py
for n in reel3-zahl-der-woche reel4-ausschreibung-berlin reel5-fristen-feiertage; do
  t=$(mktemp -d)
  node ../render.cjs "$PWD/$n.html" "$t" 15
  ffmpeg -loglevel error -y -framerate 30 -i "$t/f%04d.png" -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -movflags +faststart "$n.mp4"
  rm -rf "$t" "$n.html"
done
