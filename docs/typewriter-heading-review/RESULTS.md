# Restore clean orange typewriter headings

Main h1 and section h2 headings are restored to 'Courier New', Courier, monospace with original bold 700 styling and clean solid var(--orange) (#ff4e00) lettering. Removed display font-face/preload, clipped-text paper texture, transparent fill and texture-specific selection/print/forced-color overrides. Existing native text behavior remains. Desktop heading sizes and section h2 sizes remain; the mobile h1 uses 32–38px and -1px tracking to avoid excessive wrapping with the wider Courier glyphs.

Original heading copy, body/navigation text, section order, logos, photos/focaccia banner, menu artwork and PDF, black/hand-drawn orange menu frames, zoom and all JavaScript are unchanged. HTML changes only remove the unused font preload and change the stylesheet version URL. Older display font files/licenses remain archived but are not requested or required for deployment.

The stylesheet URL is refreshed using its canonical-LF SHA-256 prefix; cache-version.json records it. The existing backup-first cp script now lists all required runtime files without unused display-font dependencies. All 37 runtime files exist; includes both CSS files, menu zoom script, redirect fallback and all referenced responsive images. Bash syntax passes; cp backup, permissions and restorecon remain intact.

Verification: node docs/typewriter-heading-review/verify.cjs. Desktop 1440px, Pixel 7 Android Chromium emulation 412px/DPR2 and 360px phone, each at root and project paths: all five headings resolve to Courier/700/solid brand orange, no texture/background clipping or webfont requests, no overflow/HTTP/JS errors, white background and zero initial CLS. Both menu pages/proportions/responsive layout, hand-drawn border styling, enlargement/zoom/Fit/keyboard/focus, section/photo order, menu/navigation anchors, telephone and /menu/ fallback (including JavaScript-disabled check) pass. Removed instruction/PDF buttons remain absent. Android is emulation, not a physical handset. Desktop and Android headline/full-page screenshots visually reviewed.

No VPS access or deployment performed. User authorized commit, push and merge.
