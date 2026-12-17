#!/usr/bin/env bash
# Regenerate the BesHandyman images from card.html with headless Chromium:
#   public/images/beshandyman.png     1600x900  homepage project card  (#card)
#   public/images/beshandyman-og.png  1200x630  link-preview image     (#og)
# Needs Chromium (Playwright's chrome-headless-shell is found automatically, or set
# CHROME=/path/to/chrome) and the Liberation Sans font (Ubuntu: fonts-liberation).
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
out="$(cd "$here/../../public/images" && pwd)"

chrome="${CHROME:-}"
if [ -z "$chrome" ]; then
  for c in "$HOME"/.cache/ms-playwright/chromium_headless_shell-*/*/chrome-headless-shell \
           "$(command -v chromium || true)" "$(command -v chromium-browser || true)" \
           "$(command -v google-chrome || true)"; do
    if [ -n "$c" ] && [ -x "$c" ]; then chrome="$c"; break; fi
  done
fi
[ -n "$chrome" ] || { echo "Chromium not found; set CHROME=/path/to/chrome" >&2; exit 1; }
fc-list | grep -qi 'Liberation Sans' || { echo "Liberation Sans not found (install fonts-liberation)" >&2; exit 1; }

render() { # <view> <width> <height> <file>
  "$chrome" --headless --no-sandbox --disable-gpu --hide-scrollbars \
    --force-device-scale-factor=1 --window-size="$2,$3" --virtual-time-budget=3000 \
    --screenshot="$4" "file://${here// /%20}/card.html#$1" >/dev/null 2>&1
  echo "wrote $4 ($2x$3)"
}

render card 1600 900 "$out/beshandyman.png"
render og 1200 630 "$out/beshandyman-og.png"
