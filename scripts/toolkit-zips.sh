#!/usr/bin/env bash
# Rebuilds the skill downloads on the Pre-Sales Claude Toolkit page.
# Run from the repo root after editing any file in _includes/toolkit/: bash scripts/toolkit-zips.sh
# Each zip holds one folder with its SKILL.md, the shape Claude's "Upload a skill" expects.
set -eu
out="$PWD/assets/downloads/toolkit"
mkdir -p "$out"
cd _includes/toolkit
for d in */; do
  d=${d%/}
  rm -f "$out/$d.zip"
  python3 -m zipfile -c "$out/$d.zip" "$d/" 2>/dev/null || python -m zipfile -c "$out/$d.zip" "$d/"
  echo "built assets/downloads/toolkit/$d.zip"
done
