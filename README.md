# Petit Marché website

Static HTML/CSS/JavaScript site for Petit Marché in Flagstaff. No build step or third-party font request is required. Preview locally with `python -m http.server 8000`.

## Current page

index.html contains navigation, the full-width focaccia banner, introduction, Menu, About, the three-photo Coffee, food & provisions section, and contact information, in that order. Menu links target #menu. menu/index.html is only a lightweight relative redirect fallback to ../#menu; it also works on GitHub Pages project paths and with JavaScript disabled.

The homepage menu displays only pages 1 and 2, with equal side-by-side desktop columns and vertically stacked mobile pages. Full uncropped page previews are responsive lossless WebPs with lazy loading and dimensions. Open PDF and Download PDF use the unchanged supplied original (including its blank third page). css/menu.css and js/menu.js provide the native enlargement dialog, zoom controls, Fit, scrolling, Escape, and focus return. The original large gallery, its dialog, CSS and js/main.js handlers are removed. The three-photo row has no enlargement links.

The focaccia banner uses the supplied upright photo with separate desktop/mobile crops focused on the bread, tomatoes and peppers. It spans the viewport, with a 480px desktop height and 4:3 mobile proportions. No generated background or extensions are used. Existing branding, white background, system Courier typography, About and contact copy remain. The photo row uses bagel, cream-topped coffee, strawberry tarts in that order on all screens with equal 4:3 cover frames. Image source files are retained; only referenced responsive sources load.

## Deployment and review

Production uses Nginx at /var/www/petitmarcheflagstaff, from /home/wuss26f/petit-marche-preview. GitHub merges do not deploy production. Current backup-first cp instructions are in docs/banner-review/deploy-nginx.sh: copy only referenced runtime assets, both HTML files (homepage plus redirect fallback), CSS and js/menu.js; set permissions and restorecon. Review artifacts, .git and development tools are excluded. Optional HTTP redirect guidance is separately documented in docs/homepage-review/optional-nginx-redirect.md; it is unnecessary for the static fallback.

Current verification, full-page desktop/Android screenshots and exact runtime manifest are in docs/homepage-review/. Older docs/*-review/ directories retain historical evidence and checks for previous layouts and may no longer apply to the current page. No npm install is needed for hosting; optional verification scripts use separately installed playwright-core/Chromium, and image generation scripts use sharp.

Current focaccia banner screenshots, crop generation, verification and deployment manifest are in docs/focaccia-banner-review/. The canceled pastry-background generation was never added to the website.

Main headline and section headings use locally hosted Patrick Hand in the existing brand orange. Body copy, navigation, card captions and supporting text keep their typewriter styling/colors. See assets/fonts/README.md for official sources and the bundled SIL OFL license. The font and its license are included by the backup-first cp deployment script. Current typography screenshots and verification are in docs/heading-review/.

The lighter upright headings use a restrained paper-mark fill clipped inside the text, with a solid-orange fallback. Main stylesheet URLs are versioned and font filenames content-hashed to bypass stale cached assets. Current close-ups, full desktop/Android screenshots, cache versions and checks are in docs/lighter-heading-review/.
