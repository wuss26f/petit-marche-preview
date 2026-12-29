# Coffee, food & provisions photo row

Based on main d6d6573. User confirmed reuse of existing gallery smoked-salmon bagel and previously supplied strawberry-tart photos. Only the three-card HTML and its image-fit rule change on the website. Order: Bagel, Espresso bar, Pastries on desktop and mobile. Removed the cut sandwich and shelves from this row; all existing assets remain. The banner and all HTML outside the cards are identical to main.

Equal 4:3 cover frames use the existing responsive WebPs, lazy loading, explicit dimensions and async decoding. Bagel/coffee use centered crops; tart uses 50% 66% to favor the foreground tart and cream. No new product claims were added. No new assets are required. The existing backup-first cp script derives its runtime manifest from HTML; every selected row source is present and included.

Run node docs/photo-row-review/verify.cjs (playwright-core and local Chrome). Desktop 1440px, tablet 800px, Pixel 7 Android Chromium emulation 412px/DPR2 and 360px phone pass: expected image/caption order, equal frame widths, 4:3 proportions, aligned desktop tops, stacked mobile order, no page overflow, pure white background, all images decode, no HTTP errors or JavaScript errors. All six gallery lightboxes, Escape, close, focus return, Tab handling, navigation and telephone link pass. Android is emulation, not a physical handset. Desktop and Android row screenshots were visually reviewed.

Screenshots: desktop-row.jpg, android-row.jpg and corresponding full-page screenshots. No VPS access, merge, publication or deployment performed.
