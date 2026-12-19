#!/usr/bin/env bash
set -euo pipefail

mkdir -p dist
cp -- ./*.html ads.txt manifest.json robots.txt sitemap.xml sw.js 7a6cee036ed6482b9ac4d89a35bf8f5f.txt dist/
cp -R -- assets components css images js dist/

# Render a single common navigation/footer into every standard page at build time.
# This keeps links crawlable and visible even if the client-side fetch fails.
python3 - <<'PY'
from pathlib import Path
import re
header = Path('components/header.html').read_text(encoding='utf-8')
footer = Path('components/footer.html').read_text(encoding='utf-8')
for page in Path('dist').glob('*.html'):
    html = page.read_text(encoding='utf-8')
    html = re.sub(r'<(header|div) id="site-nav">.*?</\1>', lambda m: f'<{m[1]} id="site-nav" data-shared-prerendered="true">{header}</{m[1]}>', html, count=1, flags=re.S)
    html = re.sub(r'<div id="site-footer">.*?</div>', lambda m: f'<div id="site-footer" data-shared-prerendered="true">{footer}</div>', html, count=1, flags=re.S)
    # Refresh the shared script URL to prevent stale client translations.
    html = re.sub(r'((?:/|\b)js/main\.js)(?:\?[^"\']*)?(?=["\'])', r'\1?v=20261219-pwa', html)
    # Normalize the article-template skip link for both languages.
    html = html.replace('<a class="skip-to-main" href="#main-content">본문 바로가기</a>', '<a class="skip-to-main" href="#main-content"><span class="nav-label-ko" lang="ko">본문 바로가기</span><span class="nav-label-en" lang="en">Skip to content</span></a>')
    page.write_text(html, encoding='utf-8')
PY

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
# Optimize only displayed HTML img references, never download links or sprite sheets.
import re
from urllib.parse import unquote, quote
for html in Path("dist").glob("*.html"):
    original = html.read_text(encoding="utf-8")
    def replace_img(match):
        tag = match.group(0)
        attr = re.search(r'\bsrc="([^"]+)"', tag)
        if not attr or "onerror=" in tag: return tag
        url = attr.group(1)
        rel = unquote(url.split("?")[0]).lstrip("/")
        if not rel.startswith(("images/", "assets/")) or "spritesheet" in rel.lower() or re.search(r"wallpaper0[1-9]\.png$", rel): return tag
        src = Path(rel)
        if src.suffix.lower() not in (".png", ".jpg", ".jpeg") or not src.is_file() or src.stat().st_size < 300000: return tag
        out = Path("dist") / src.with_name(src.stem + src.suffix.replace(".", "-") + "-display.webp")
        try:
            if not out.exists():
                with Image.open(src) as im:
                    if getattr(im, "is_animated", False): return tag
                    limit = 1920 if "banner" in rel.lower() else (1000 if rel.startswith("assets/shop/") else 1200)
                    im.thumbnail((limit, limit), Image.Resampling.LANCZOS)
                    im.save(out, "WEBP", quality=85)
            if out.stat().st_size >= src.stat().st_size: return tag
            return tag[:attr.start(1)] + "/" + quote(str(out.relative_to("dist")), safe="/") + tag[attr.end(1):]
        except Exception as exc:
            print("Preview skipped:", rel, exc)
            return tag
    updated = re.sub(r'<img\b[^>]*>', replace_img, original, flags=re.I)
    # Same display-WebP treatment for social-share meta images (og:image /
    # twitter:image), which the img pass above does not reach. Originals stay.
    def replace_meta(match):
        tag = match.group(0)
        attr = re.search(r'\bcontent="(https://chrisleepapa\.com/[^"]+)"', tag)
        if not attr: return tag
        rel = unquote(attr.group(1).split("?")[0].removeprefix("https://chrisleepapa.com/"))
        if not rel.startswith(("images/", "assets/")) or "spritesheet" in rel.lower(): return tag
        src = Path(rel)
        if src.suffix.lower() not in (".png", ".jpg", ".jpeg") or not src.is_file() or src.stat().st_size < 300000: return tag
        if re.search(r"wallpaper0[1-9]\.png$", rel):
            out = Path("dist") / src.with_name(src.stem + "-preview.webp")
        else:
            out = Path("dist") / src.with_name(src.stem + src.suffix.replace(".", "-") + "-display.webp")
        try:
            if not out.exists():
                with Image.open(src) as im:
                    if getattr(im, "is_animated", False): return tag
                    im.thumbnail((1200, 1200), Image.Resampling.LANCZOS)
                    im.save(out, "WEBP", quality=85)
            if out.stat().st_size >= src.stat().st_size: return tag
            return tag[:attr.start(1)] + "https://chrisleepapa.com/" + quote(str(out.relative_to("dist")), safe="/") + tag[attr.end(1):]
        except Exception as exc:
            print("Meta preview skipped:", rel, exc)
            return tag
    updated = re.sub(r'<meta\b[^>]*(?:property="og:image"|name="twitter:image")[^>]*>', replace_meta, updated, flags=re.I)
    if updated != original: html.write_text(updated, encoding="utf-8")
# Optimize large local CSS image URLs while preserving originals.
def replace_background(match, base):
    raw = match.group(2).strip()
    if raw.startswith(("http:", "https:", "//", "data:", "#")): return match.group(0)
    rel = unquote(raw.split("?")[0])
    src = (Path(rel.lstrip("/")) if rel.startswith("/") else base / rel).resolve()
    root = Path.cwd().resolve()
    if not src.is_relative_to(root): return match.group(0)
    src = src.relative_to(root)
    if not src.parts or src.parts[0] not in ("images", "assets") or "spritesheet" in str(src).lower(): return match.group(0)
    if src.suffix.lower() not in (".png", ".jpg", ".jpeg") or not src.is_file() or src.stat().st_size < 300000: return match.group(0)
    out = Path("dist") / src.with_name(src.stem + src.suffix.replace(".", "-") + "-background.webp")
    try:
        if not out.exists():
            with Image.open(src) as im:
                if getattr(im, "is_animated", False): return match.group(0)
                im.thumbnail((1920, 1920), Image.Resampling.LANCZOS)
                im.save(out, "WEBP", quality=85)
        if out.stat().st_size >= src.stat().st_size: return match.group(0)
        return 'url("/' + quote(str(out.relative_to("dist")), safe="/") + '")'
    except Exception as exc:
        print("Background skipped:", src, exc)
        return match.group(0)

pattern = re.compile(r"""url\(\s*(["']?)([^"')]+)\1\s*\)""", re.I)
for css in Path("dist/css").rglob("*.css"):
    original = css.read_text(encoding="utf-8")
    updated = pattern.sub(lambda m: replace_background(m, css.relative_to("dist").parent), original)
    if updated != original: css.write_text(updated, encoding="utf-8")
for html in Path("dist").glob("*.html"):
    original = html.read_text(encoding="utf-8")
    updated = re.sub(r"<style\b[^>]*>.*?</style>", lambda m: pattern.sub(lambda u: replace_background(u, Path(".")), m.group(0)), original, flags=re.I | re.S)
    if updated != original: html.write_text(updated, encoding="utf-8")
PY
fi
