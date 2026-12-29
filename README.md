# Petit Marché website

Static HTML/CSS website for Petit Marché in Flagstaff. No framework, build step, or external font download is required. A small JavaScript file provides the gallery lightbox.

## Local preview

From this repository folder run:

```sh
py -m http.server 8000
```

Alternatively use python -m http.server 8000. Open http://localhost:8000. Ctrl+C stops the server.

## Active files

- index.html: page content, responsive tart banner, navigation, and contact links.
- js/main.js: native dialog lightbox for the six new gallery JPGs, with close, Escape, and focus handling.
- css/styles.css: responsive styles, system Courier typography, and reduced-motion-aware accents.
- assets/brand/: original official orange logo and favicon; optimized/ contains lossless transparent WebP logo and Instagram sources.
- assets/images/: nine corrected *-final.png photos, IMG_9471.jpg storefront, archived latte-and-pumpkins.jpg photo, produce-counter-updated.png, and the Instagram icon.
- assets/fonts/: font notes; the site uses Courier New, Courier, monospace.
- assets/images/optimized/: responsive high-quality WebP display sources. Original PNG/JPG files remain unchanged; the six lightboxes request their original JPGs only when opened.
- .nojekyll: static hosting marker.

The supplied original menu PDF is available at menu/.

The original fonts/ and images/ directories are retained as legacy assets and are not referenced by the current page. Source archives and design references remain outside this clone, in the original working folder. ZIPs and reference/ are ignored. No deployment configuration was changed.

The gallery includes six unedited JPG copies: focaccia-on-display.jpg, strawberry-tarts.jpg, assorted-pastry-tray.jpg, bagel-sandwiches-outside.jpg, iced-drinks-on-table.jpg, and pantry-shelves-and-provisions.jpg. Every gallery photo uses an equal 4:3 cover frame with an individual focal position; the lightbox shows the complete uncropped JPG. The gallery has three desktop columns, two tablet columns, and one column on phones up to 480px.

The header photo loads eagerly with high priority. Below-fold photos are lazy-loaded with responsive sources and explicit dimensions. CSS, typography, crops, content, and interactions are unchanged. Performance evidence, screenshots, reproducible image generation, and Nginx deployment commands are in docs/performance-review/. That directory is review material, not part of the live site.

The production site is hosted by Nginx at /var/www/petitmarcheflagstaff, from the server checkout /home/wuss26f/petit-marche-preview. GitHub Pages is not the production deployment. Follow docs/performance-review/deploy-nginx.sh to copy only runtime files with cp; never copy the repository root wholesale.

The centered pastry-tray banner uses the complete supplied IMG_20261101_194432.jpg rotated 90 degrees clockwise. Responsive WebP sources retain its natural 4:3 ratio without cropping or upscaling, with eager/high-priority loading. Seasonal SVG decorations and their styles have been removed. Current review screenshots, checks, crop generation, and backup-first production instructions are in docs/banner-review/. Do not deploy review directories.

Menu: menu/index.html displays the first two original PDF pages side by side on desktop and stacked on mobile using lossless responsive WebP previews. assets/menu/petit-menu-2026.pdf is the unchanged original. css/menu.css and js/menu.js load only on the menu page and provide an accessible enlargement dialog with zoom controls. Relative links support Nginx root hosting and GitHub Pages project paths. Review evidence is in docs/menu-review/; current deployment instructions remain docs/banner-review/deploy-nginx.sh and include menu runtime files.

Current pastry banner review, screenshots and reproducible rotation/encoding are in docs/pastry-banner-review/. The strawberry-tart photo remains in the bagel–coffee–tart content row.
