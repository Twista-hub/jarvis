#!/bin/bash
# Builds the test reel: HTML (bauen.py) -> frames (../render.cjs) -> MP4 (H.264, 30 fps, no sound).
set -euo pipefail
cd "$(dirname "$0")"
dauer=$(python3 bauen.py)
n=reel6-top5
t=$(mktemp -d)
node ../render.cjs "$PWD/$n.html" "$t" "$dauer"
ffmpeg -loglevel error -y -framerate 30 -i "$t/f%04d.png" -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium -movflags +faststart "$n.mp4"
rm -rf "$t" "$n.html"
