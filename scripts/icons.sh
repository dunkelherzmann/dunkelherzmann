#!/bin/bash
# Refreshes icons/<repo>.png from each app's own icon: cropped to its tile (alpha over 50%, which drops the shadow
# margin) and exported at 128x128, so every icon in the apps table shows at the same size.
# Run it after an app's icon changes. Needs curl and ImageMagick (magick).
set -euo pipefail
cd "$(dirname "$0")/.."
raw=https://raw.githubusercontent.com/dunkelherzmann
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
while read -r repo path; do
  curl -fsSL -o "$tmp/$repo.png" "$raw/$repo/main/$path"
  box=$(magick "$tmp/$repo.png" -alpha extract -threshold 50% -format '%@' info:)
  magick "$tmp/$repo.png" -crop "$box" +repage -filter Lanczos -resize 128x128 -strip "icons/$repo.png"
  echo "$repo: tile $box"
done <<'LIST'
herbs-terminal app/assets/icon-256.png
herbs-download-manager app/assets/icon-128.png
ptz-control linux/res/icons/128.png
herbs-contacts-optimizer app/assets/icon-256.png
gallery-syncer app/assets/icon-256.png
master-control app/assets/icon.png
remixer icon/preview/icon-192.png
immich2 mobile/android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png
LIST
