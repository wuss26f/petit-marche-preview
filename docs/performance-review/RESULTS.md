# Petit Marché image loading optimization

## Controlled cold-load measurements

Two fresh Chromium contexts per device and version, cache disabled, 4 Mbps download (500,000 bytes/s), 80 ms latency, 1 Mbps upload. Desktop viewport 1440×1000; Android is **Pixel 7 Chromium emulation**, device scale factor 2, not a physical Android phone. No CPU throttle. Initial transfer is measured 20 seconds after navigation without scrolling. LCP and CLS are captured by PerformanceObserver before scrolling or interaction. MB means decimal megabytes. Tests serve the before/after repository locally under identical network throttling, not the Nginx production domain.

| Mean | Desktop before | Desktop after | Android before | Android after |
|---|---:|---:|---:|---:|
| Initial transferred | 6.705 MB | 0.471 MB | 3.813 MB | 0.249 MB |
| LCP | 1.286 s | 0.700 s | 1.030 s | 0.476 s |
| CLS | 0.017617 | 0 | 0 | 0 |
| All page images loaded, no lightbox | 25.212 MB | 1.818 MB | 25.212 MB | 2.930 MB |

Initial transfer reduced **93.0% desktop / 93.5% Android**. LCP improved **45.6% / 53.8%** in these runs. Individual LCP samples: desktop before 1.448/1.124 s, after 1.024/0.376 s; Android before 1.032/1.028 s, after 0.460/0.492 s. Small samples vary; these are lab results, not field performance guarantees. Full-page transfer also includes assets loaded while taking review screenshots; the Android browser selected different responsive candidates between runs.

## What actually loads

Inspected all HTML image and enlargement references, CSS URLs, and JavaScript. There are 20 displayed image elements: official logo, Instagram icon, seasonal hero, 3 market cards, about photo, 12 gallery photos, and storefront. The initially empty dialog image loads only after clicking one of six gallery links. CSS has no image background requests, fonts are system Courier, and JavaScript loads the clicked link's original JPG. Legacy images/ and fonts/ do not load. No third-party script is used.

Displayed photos now use quality-92 WebP derivatives with width-based srcset and layout-specific sizes. No upscaling or additional crop, filter, sharpening, or color effect is applied. Existing object-fit, focal positions, SVG decorations, and CSS remain unchanged. The seasonal screenshot keeps its existing display-only crop and 480px limit. The hero is eager/high-priority; below-fold photos are lazy. Correct source dimensions reserve space; the Instagram icon now has explicit dimensions, removing the observed desktop shift.

The logo and Instagram source are resized and encoded as lossless transparent WebP. Instagram: 1,351,765 → 17,448 bytes. Logo: 224,008 → 16,306/35,746 bytes. Alpha channels match the resized source at every pixel; Instagram visible RGB channels also match exactly. The photo quality comparison against each original resized to the largest derivative gives PSNR **38.98–46.73 dB**. All derivatives fully decode. See image-inventory.json and image-quality.json.

All original image files are unchanged. Six enlargement hrefs and lightbox JavaScript remain unchanged, so opening a photo still requests its complete original JPG.

## Verification and evidence

- Desktop 1440px, tablet 800px, Android emulation 412px, and small phone 360px: 3/2/1/1 gallery columns, equal 4:3 frames, no overflow, pure white background. Header width 480/480/372/320px.
- All 20 displayed sources decode. No missing requests or JavaScript errors. All six full-resolution lightboxes tested at all four widths: open, original source, close button, Escape, Tab containment, and focus return.
- Instagram destination/target/rel, navigation anchors, and phone destination verified. Existing directions and external links are unchanged.
- Visually reviewed desktop page/gallery and Android header/gallery. Food crops, photo ordering, lettering, transparent branding, and margin decorations remain intact.
- Screenshots: desktop-hero.jpg, desktop-gallery.jpg, desktop-full.jpg, android-hero.jpg, android-gallery.jpg, android-full.jpg. These are review artifacts and must not be copied to the live folder.

Raw before-performance.json, after-performance.json, and verification.json retain observations and requested source URLs. Baseline commit: b0b7962315a8170e87d4628d3420d22bbb335835.

## Reproduction

The site remains static; no npm install or image generation is needed for hosting. Optional review tools need Node, sharp, and playwright-core installed separately. build-images.cjs uses checked-in image-inventory.json and only regenerates derivatives. measure.cjs takes the checkout directory and before/after label; set CHROME_PATH for your Chromium executable and PLAYWRIGHT_MODULE if needed. Example: `node docs/performance-review/measure.cjs /path/to/checkout after`. verify.cjs checks the responsive page and interactions. Performance output/screenshot paths are beside the scripts.

## Nginx deployment

Production checkout: /home/wuss26f/petit-marche-preview. Live files: /var/www/petitmarcheflagstaff. **Merging this PR does not deploy the Nginx site.** Run the exact commands in deploy-nginx.sh on that server after merging. They require a clean checkout, fast-forward main, copy only assets/, css/, js/, index.html, and .nojekyll with cp, set root ownership and readable permissions, restore SELinux labels, and test Nginx configuration. They do not delete existing server files. Repository metadata, docs, screenshots, ZIP archives, and reference folders are excluded. No Nginx reload is needed for static file updates.
