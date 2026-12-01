#!/usr/bin/env bash
# Copy the EnggReads static site into public/reads/ so Astro publishes it at
# utsv.work/reads/. EnggReads is plain HTML/JS/JSON, so it is copied as-is.
#
#   bash scripts/stage-enggreads.sh <path-to-EnggReads-checkout>
#
# Locally: git clone https://github.com/singhutsav5502/EnggReads ../EnggReads
#          bash scripts/stage-enggreads.sh ../EnggReads
set -euo pipefail

src="${1:?usage: stage-enggreads.sh <EnggReads checkout>}"
dest="public/reads"

for f in index.html app.js styles.css favicon.svg manifest.json data/sources.json; do
  [[ -e "$src/$f" ]] || { echo "EnggReads checkout at $src is missing $f" >&2; exit 1; }
done

rm -rf "$dest"
mkdir -p "$dest"
cp "$src"/index.html "$src"/app.js "$src"/styles.css "$src"/favicon.svg "$src"/manifest.json "$dest"/
cp -R "$src"/data "$dest"/data
# The digest queue is build input, not something to serve.
rm -f "$dest"/data/papers/queue.txt

echo "Staged EnggReads into $dest ($(find "$dest" -type f | wc -l | tr -d ' ') files)"
