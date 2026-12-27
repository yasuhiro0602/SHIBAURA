#!/usr/bin/env bash
# Refresh native/www/ from the master web build (the repo-root web files,
# which mirror the production deploy set in ~/workspace/shibaura-live-check/
# deploy-src).
# MIKATA flight checklist A3: copy EVERY file index.html loads — including
# the dynamically generated paths 'courses-rich-' + n + '.js' (n=1..4 exist;
# 5/6 and plan-meta.js do not exist and the web layer now degrades around
# their absence, fixed 2026-12-24).
# Exclusions (Capacitor does not use them): sw.js, manifest.webmanifest.
# Abort if any source file is missing — never build with a silent gap.
set -euo pipefail

APP_DIR="$(cd "$(dirname "$0")/.." && pwd)"   # repo root (web files live here)
NATIVE_DIR="$(cd "$(dirname "$0")" && pwd)"
WWW_DIR="$NATIVE_DIR/www"
SRC="$APP_DIR"

FILES=(
  index.html
  terms.html
  privacy.html
  courses-light.js
  courses-rich-1.js
  courses-rich-2.js
  courses-rich-3.js
  courses-rich-4.js
  map-omiya.png
  map-toyosu.png
  splash.jpg
)

missing=0
for f in "${FILES[@]}"; do
  if [ ! -f "$SRC/$f" ]; then echo "MISSING: $SRC/$f" >&2; missing=1; fi
done
if [ ! -d "$SRC/icons" ]; then echo "MISSING: $SRC/icons/" >&2; missing=1; fi
if [ "$missing" -ne 0 ]; then
  echo "sync-www: source assets incomplete; aborting" >&2
  exit 1
fi

mkdir -p "$WWW_DIR"
for f in "${FILES[@]}"; do cp "$SRC/$f" "$WWW_DIR/$f"; done
mkdir -p "$WWW_DIR/icons"
cp "$SRC/icons/icon-180.png" "$WWW_DIR/icons/icon-180.png"
cp "$SRC/icons/icon-192.png" "$WWW_DIR/icons/icon-192.png"
cp "$SRC/icons/icon-512.png" "$WWW_DIR/icons/icon-512.png"

echo "www/ refreshed from $SRC:"
ls -la "$WWW_DIR" "$WWW_DIR/icons"
md5sum "$WWW_DIR/index.html"
