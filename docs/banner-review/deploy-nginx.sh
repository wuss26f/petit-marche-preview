#!/usr/bin/env bash
# Run manually ONLY after PR review and merge. This task does not execute it.
set -euo pipefail
cd /home/wuss26f/petit-marche-preview
test -z "$(git status --porcelain)" || { echo 'Preserve local checkout changes first.' >&2; exit 1; }
git fetch origin
git switch main
git pull --ff-only origin main
live=/var/www/petitmarcheflagstaff
stamp=$(date -u +%Y%m%dT%H%M%SZ)
backup="/var/www/petitmarcheflagstaff-backup-$stamp"
stage="/var/www/petitmarcheflagstaff-stage-$stamp"
test -d "$live"
sudo nginx -t
# A full backup preserves the existing production files, ownership and modes.
sudo cp -a -- "$live" "$backup"
sudo install -d -m 755 "$stage"
# Derive an exact runtime manifest from homepage assets and the /menu/ redirect fallback.
# Includes responsive pastry-tray banner, bagel/coffee/tart cards and espresso-window Visit sources.
# CSS has no url() dependencies; fonts are system Courier. No .nojekyll is needed by Nginx.
python3 - <<'PY' > /tmp/petit-marche-runtime-files.txt
import re
from pathlib import Path
html=Path('index.html').read_text() + Path('menu/index.html').read_text()
files={'index.html','menu/index.html','css/styles.css','css/menu.css','js/menu.js'}
files.update(re.findall(r'assets/[A-Za-z0-9_./-]+\.(?:webp|png|jpg|pdf)',html))
for file in sorted(files):
    assert Path(file).is_file(), file
    print(file)
PY
while IFS= read -r file; do
  sudo install -d -m 755 "$stage/$(dirname "$file")"
  sudo cp -- "$file" "$stage/$file"
done < /tmp/petit-marche-runtime-files.txt
sudo chown -R root:root "$stage"
sudo find "$stage" -type d -exec chmod 755 {} +
sudo find "$stage" -type f -exec chmod 644 {} +
# Assets first; menu page next; homepage last. Only runtime files enter production.
sudo install -d -m 755 "$live/assets" "$live/css" "$live/js" "$live/menu"
sudo cp -R -- "$stage/assets/." "$live/assets/"
sudo cp -R -- "$stage/css/." "$live/css/"
sudo cp -R -- "$stage/js/." "$live/js/"
sudo cp -- "$stage/menu/index.html" "$live/menu/index.html"
sudo cp -- "$stage/index.html" "$live/index.html"
sudo chown -R root:root "$live/assets" "$live/css" "$live/js" "$live/menu"
sudo chown root:root "$live/index.html"
sudo find "$live/assets" "$live/css" "$live/js" "$live/menu" -type d -exec chmod 755 {} +
sudo find "$live/assets" "$live/css" "$live/js" "$live/menu" -type f -exec chmod 644 {} +
sudo chmod 755 "$live"
sudo chmod 644 "$live/index.html"
sudo restorecon -Rv "$live"
sudo nginx -t
curl -fsS -o /dev/null https://petitmarcheflagstaff.com/
printf 'Backup: %s\n' "$backup"
# No Nginx reload is needed for static files.
# Rollback if needed (use the printed backup path):
# sudo cp -a -- "$backup/." "$live/"
# sudo restorecon -Rv "$live"
# sudo nginx -t
