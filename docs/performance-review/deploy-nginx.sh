#!/usr/bin/env bash
set -euo pipefail

cd /home/wuss26f/petit-marche-preview
test -z "$(git status --porcelain)" || { echo 'Checkout has local changes; preserve/review them before deploying.' >&2; exit 1; }
git fetch origin
git switch main
git pull --ff-only origin main

live=/var/www/petitmarcheflagstaff
sudo install -d -m 755 "$live" "$live/assets" "$live/css" "$live/js"
# Copy assets first so the new HTML never references files not yet copied.
# Explicit runtime directories exclude .git, docs/review screenshots, ZIPs, and references.
sudo cp -R -- assets/. "$live/assets/"
sudo cp -R -- css/. "$live/css/"
sudo cp -R -- js/. "$live/js/"
sudo cp -- .nojekyll "$live/.nojekyll"
sudo cp -- index.html "$live/index.html"

sudo chown -R root:root "$live/assets" "$live/css" "$live/js"
sudo chown root:root "$live/index.html" "$live/.nojekyll"
sudo find "$live/assets" "$live/css" "$live/js" -type d -exec chmod 755 {} +
sudo find "$live/assets" "$live/css" "$live/js" -type f -exec chmod 644 {} +
sudo chmod 755 "$live"
sudo chmod 644 "$live/index.html" "$live/.nojekyll"
sudo restorecon -Rv "$live"
sudo nginx -t
# Static file updates do not require an Nginx reload.
