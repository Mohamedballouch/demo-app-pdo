#!/usr/bin/env bash
# Refait les captures de docs/maquettes/NN-*.html dans docs/maquettes/captures/.
set -euo pipefail
CHROME=""
for c in ${PDO_VAR_CHROME:-} \
  $(ls -d "$HOME"/.cache/ms-playwright/chromium_headless_shell-*/*/chrome-headless-shell \
          /home/*/.cache/ms-playwright/chromium_headless_shell-*/*/chrome-headless-shell 2>/dev/null | sort -rV) \
  $(command -v chromium chromium-browser google-chrome 2>/dev/null || true); do
  if [ -x "$c" ]; then CHROME=$c; break; fi
done
[ -n "$CHROME" ] || { echo "Aucun Chromium trouvé pour les captures" >&2; exit 1; }
mkdir -p docs/maquettes/captures
rm -f docs/maquettes/captures/*.png
shopt -s nullglob
files=(docs/maquettes/[0-9]*.html)
[ ${#files[@]} -gt 0 ] || { echo "Aucune maquette docs/maquettes/NN-*.html" >&2; exit 1; }
for f in "${files[@]}"; do
  n=$(basename "$f" .html)
  "$CHROME" --headless --no-sandbox --disable-gpu --hide-scrollbars --window-size=390,844 \
    --screenshot="$PWD/docs/maquettes/captures/$n.png" "file://$PWD/$f" >/dev/null 2>&1
  echo "capture : docs/maquettes/captures/$n.png"
done
