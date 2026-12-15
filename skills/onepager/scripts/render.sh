#!/bin/sh
# Usage: render.sh <page.html> [out.pdf]
# Writes the PDF and a PNG preview beside it, prints the page count, and exits 2 when the PDF runs past one page.
set -eu

[ $# -ge 1 ] || { echo "usage: render.sh <page.html> [out.pdf]" >&2; exit 64; }
in=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
[ -f "$in" ] || { echo "not found: $1" >&2; exit 66; }
pdf=${2:-${in%.html}.pdf}
png=${pdf%.pdf}.png

find_browser() {
  if [ -n "${ONEPAGER_BROWSER:-}" ]; then echo "$ONEPAGER_BROWSER"; return; fi
  for b in \
    "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
    "/Applications/Chromium.app/Contents/MacOS/Chromium" \
    "/Applications/Microsoft Edge.app/Contents/MacOS/Microsoft Edge"; do
    [ -x "$b" ] && { echo "$b"; return; }
  done
  for b in google-chrome google-chrome-stable chromium chromium-browser microsoft-edge; do
    command -v "$b" 2>/dev/null && return
  done
  # Playwright's headless shell, newest first.
  for b in $(ls -d "$HOME"/Library/Caches/ms-playwright/chromium_headless_shell-*/*/chrome-headless-shell \
                   "$HOME"/.cache/ms-playwright/chromium_headless_shell-*/*/chrome-headless-shell 2>/dev/null | sort -r); do
    [ -x "$b" ] && { echo "$b"; return; }
  done
  return 1
}

browser=$(find_browser) || { echo "no Chromium-based browser found; set ONEPAGER_BROWSER" >&2; exit 69; }
profile=$(mktemp -d)
trap 'rm -rf "$profile"' EXIT
run() { "$browser" --headless --disable-gpu --hide-scrollbars --user-data-dir="$profile" "$@" "file://$in" >/dev/null 2>&1; }

run --no-pdf-header-footer --print-to-pdf-no-header --print-to-pdf="$pdf"
# Letter at 96 dpi, doubled for a sharp preview.
run --force-device-scale-factor=2 --window-size=816,1056 --screenshot="$png"

pages=$(python3 -c 'import re,sys; print(len(re.findall(rb"/Type\s*/Page(?!s)", open(sys.argv[1],"rb").read())))' "$pdf")
echo "pdf: $pdf"
echo "png: $png"
echo "pages: $pages"
[ "$pages" -eq 1 ] || { echo "over one page: cut words and render again" >&2; exit 2; }
