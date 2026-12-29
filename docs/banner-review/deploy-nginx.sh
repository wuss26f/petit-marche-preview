#!/usr/bin/env bash
# Run manually after approval/merge. GitHub merging alone does not deploy Nginx.
# The two-page menu lives in index.html; menu/index.html is only a redirect fallback.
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
test ! -e "$backup" && test ! -e "$stage" || { echo 'Backup/stage path already exists; retry with a new timestamp.' >&2; exit 1; }
# A full backup preserves the existing production files, ownership and modes.
sudo cp -a -- "$live" "$backup"
printf 'Production backup: %s\n' "$backup"
sudo install -d -m 755 "$stage"
# Derive an exact runtime manifest from homepage assets and the /menu/ redirect fallback.
# Includes responsive focaccia, centered intro bagel photo, bagel/coffee/tart cards and Visit window.
# All website text now uses system Courier; no display-font download is required.
# No .nojekyll is needed by Nginx.
manifest=$(mktemp /tmp/petit-marche-runtime.XXXXXX)
trap 'rm -f -- "$manifest"' EXIT
python3 - <<'PY' > "$manifest"
import re
import hashlib
from pathlib import Path
from urllib.parse import urlsplit, parse_qs
html=Path('index.html').read_text(encoding='utf-8') + Path('menu/index.html').read_text(encoding='utf-8')
# Retain the original PDF URL although its homepage buttons are removed.
files={'index.html','menu/index.html','css/styles.css','css/menu.css','js/menu.js',
       'assets/menu/petit-menu-2026.pdf'}
files.update(re.findall(r'assets/[A-Za-z0-9_./-]+\.(?:webp|png|jpg|pdf)',html))
# Query-versioned stylesheet URLs map to real files; verify their cache hashes.
for href in re.findall(r'<link rel="stylesheet" href="([^"]+)"', html):
    parsed = urlsplit(href)
    assert not parsed.scheme and not parsed.netloc, href
    stylesheet = Path(parsed.path)
    assert stylesheet.is_file(), href
    files.add(parsed.path)
    version = parse_qs(parsed.query).get('v', [None])[0]
    if version:
        digest = hashlib.sha256(stylesheet.read_bytes().replace(b'\r\n', b'\n')).hexdigest()
        assert digest.startswith(version), 'Stylesheet cache version is stale: ' + href
for file in sorted(files):
    assert Path(file).is_file(), file
    print(file)
PY
while IFS= read -r file; do
  sudo install -d -m 755 "$stage/$(dirname "$file")"
  sudo cp -- "$file" "$stage/$file"
done < "$manifest"
sudo chown -R root:root "$stage"
sudo find "$stage" -type d -exec chmod 755 {} +
sudo find "$stage" -type f -exec chmod 644 {} +
# Assets first; /menu/ redirect fallback next; homepage (including menu) last.
# No .git, review screenshots, docs, legacy photo archives or development tools.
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
curl -fsS -o /dev/null https://petitmarcheflagstaff.com/menu/
curl -fsS -o /dev/null https://petitmarcheflagstaff.com/assets/menu/petit-menu-2026.pdf
printf 'Deployed checkout: %s\n' "$(git rev-parse HEAD)"
printf 'Backup: %s\n' "$backup"
# No Nginx reload is needed for static files.
# Rollback if needed (use the printed backup path):
# sudo cp -a -- "$backup/." "$live/"
# sudo restorecon -Rv "$live"
# sudo nginx -t
