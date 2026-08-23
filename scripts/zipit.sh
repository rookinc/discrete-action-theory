#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DIST="$ROOT/dist"
STAGE="$DIST/overleaf_stage"
ZIP="$DIST/quantum-relativity-overleaf.zip"

rm -rf "$STAGE"
mkdir -p "$STAGE" "$DIST"

cp "$ROOT/paper/main.tex" "$STAGE/main.tex"
cp -r "$ROOT/sections" "$STAGE/"
cp -r "$ROOT/refs" "$STAGE/"
cp -r "$ROOT/figures" "$STAGE/"

cd "$STAGE"
rm -f "$ZIP"
zip -r "$ZIP" main.tex sections refs figures

rm -rf "$STAGE"

printf '%s\n' \
  "== OVERLEAF PIPE READY ==" \
  "$ZIP"

unzip -l "$ZIP"
