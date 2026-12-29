# Visit / Contact photo replacement

Reuses assets/images/espresso-window-final.png, which is byte-for-byte identical to the attached C:/Users/wussb/AppData/Local/Temp/espresso-window-final.png. Both are 1536×1536; SHA-256 2B089DC3AD54C5BCFD076611D8AF4006827AAF8A7C1AE8A8CF56283084CFC157. Existing 320/640/960px optimized WebPs are reused; a 1200px quality-92 WebP is generated from the original for higher-density displays, without upscaling.

Only the .storefront figure's image HTML changes. The complete square window image is displayed with width:100%, height:auto and intrinsic 1536×1536 dimensions. Old desktop/mobile 4:3 cover crops are removed so all lettering and the open window remain visible, with no stretching. The two-column desktop/stacked mobile Visit layout, address, telephone, directions, Google listing and all other homepage markup are unchanged. The full image naturally makes the photo taller than the old 4:3 exterior.

Generation: from the repository root with sharp available, resize assets/images/espresso-window-final.png to width 1200 without enlargement and encode webp({quality:92,effort:6,smartSubsample:true}). Existing source assets remain unchanged.

Verification: node docs/visit-photo-review/verify.cjs (playwright-core and local Chrome). Desktop 1440px, Pixel 7 Android Chromium emulation 412px/DPR2 and 360px phone, each at root and /petit-marche-preview/ paths. Square source/display ratio, full image fit, no upscaling, all assets decode, white backgrounds, no overflow or HTTP/JS errors, zero initial CLS. Includes homepage-order/count, two-page menu, zoom/keyboard/focus, PDF opening/download/hash, navigation, telephone link and old /menu/ fallback regression checks. Android is emulated, not a physical handset.

Desktop and Android Visit close-ups and full-page screenshots visually reviewed for complete Espresso Bar lettering, open window and proportions. Runtime manifest contains 35 required files, including all four Visit image sizes; deployment script includes them through its referenced-asset list and documents the change. No merge, deployment, publication or VPS access performed.
