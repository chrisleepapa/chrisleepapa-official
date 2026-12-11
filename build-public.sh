#!/usr/bin/env bash
set -euo pipefail

mkdir -p dist
cp -- ./*.html ads.txt manifest.json robots.txt sitemap.xml sw.js dist/
cp -R -- assets components css images js dist/

# Optional lightweight wallpaper previews; originals remain untouched.
if command -v python3 >/dev/null 2>&1; then
  python3 -c 'import PIL' 2>/dev/null || python3 -m pip install --target /tmp/chris-image-tools Pillow==11.3.0 || true
  export PYTHONPATH="/tmp/chris-image-tools:${PYTHONPATH:-}"
  python3 - <<'PY' || echo "Wallpaper preview generation unavailable; original PNG fallback retained."
from PIL import Image
from pathlib import Path
for src in sorted(Path("images").glob("wallpaper0[1-9].png")):
    with Image.open(src) as im:
        im.thumbnail((960, 960), Image.Resampling.LANCZOS)
        im.save(Path("dist/images") / (src.stem + "-preview.webp"), "WEBP", quality=82)
PY
fi
