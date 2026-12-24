#!/bin/bash
# Draws docs/demo.webp and docs/demo.png, the picture at the top of the README, from docs/demo.html.
# Needs agent-browser and the webp tools (cwebp, img2webp).
set -eu
cd "$(dirname "$0")/.."
frames=$(mktemp -d); trap 'agent-browser --session tecla-demo close >/dev/null 2>&1 || true; rm -rf "$frames"' EXIT
browser() { agent-browser --session tecla-demo "$@" >/dev/null; }
browser open "file://$PWD/docs/demo.html"
browser set viewport 1280 640 1.5
browser screenshot "$frames/warm-up.png"
rate=20; seconds=8
for ((i = 0; i < rate * seconds; i++)); do
  browser eval "draw($i / $rate)"
  browser screenshot "$frames/$(printf %04d "$i").png"
done
# A whole frame at least every second, or a faint trace of the panel stays behind.
img2webp -loop 0 -kmin 9 -kmax 20 -lossy -q 82 -m 6 -d $((1000 / rate)) "$frames"/0*.png -o docs/demo.webp >/dev/null
cp "$frames/0144.png" docs/demo.png
ls -l docs/demo.webp docs/demo.png | awk '{print $9, int($5 / 1024) " KB"}'
