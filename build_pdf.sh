#!/bin/sh
# Rebuild slides.pdf from index.html (run after editing the slides, then commit both).
cd "$(dirname "$0")"
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless --disable-gpu --no-pdf-header-footer \
  --virtual-time-budget=3000 --print-to-pdf="$PWD/slides.pdf" "file://$PWD/index.html"
echo "slides.pdf rebuilt"
