# Complete pastry-tray banner

Source: actual attached IMG_20261101_194432.jpg, 480×640. Rotated 90 degrees clockwise to 640×480; no cropping, stretching, extensions or upscaling. All tray edges and six pastries remain visible. Quality-94 WebP derivatives: 320px (32,776 bytes), 480px (67,396), 640px (113,668). Run build-banner.cjs from repository root with the source JPG path; requires sharp.

Centered below navigation at max-width 640px with white space on desktop. Width shrinks to fit phones; height:auto follows the natural 4:3 ratio. Removed previous fixed-height, overflow clipping, cover fit and mobile focal-point rules. Intrinsic 640×480 dimensions reserve layout space. Eager/high priority, async decoding and responsive sizes/srcset retained.

Verification: node docs/pastry-banner-review/verify.cjs. Desktop 1440px, tablet 800px, Pixel 7 Android Chromium emulation 412px/DPR2 and 360px phone all pass. Natural/displayed ratio 4:3; banner widths 640/640/412/360px; measured initial CLS=0 at each viewport; no page overflow, failed images, HTTP errors or JavaScript errors. All six lightboxes, close/Escape/Tab/focus behavior, navigation and telephone destination pass. Row remains bagel–coffee–tart with equal frames, correct captions and order. Row HTML is unchanged from prior PR commit. Android is emulated, not a physical handset.

Desktop/Android banner close-ups and full-page screenshots visually reviewed against the supplied source: complete tray and pastries visible, correct clockwise orientation. Unrelated content and original photo assets preserved. Backup-first cp script now documents pastry banner sources; its HTML-derived manifest includes all three new assets (existence verified). No deployment, merge, VPS access or publication.
