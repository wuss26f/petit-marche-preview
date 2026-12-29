# Website fonts

All website HTML uses the original system typewriter stack: Courier New, Courier, monospace. Main h1 and section h2 headings use bold 700, clean solid brand orange (#ff4e00), with the approved responsive sizes. Body, navigation, captions, supporting controls and their existing colors are preserved. No webfont preload, font-face rule, texture, transparent text fill or glyph clipping is active.

Old Patrick Hand and Knewave files/licenses are retained as historical source assets only; they are not requested by the site or required by the production runtime manifest. The logo, PDF and menu-preview artwork retain their original typography.

The changed main stylesheet is versioned in index.html; docs/typewriter-heading-review/cache-version.json records its canonical-LF SHA-256 prefix. The backup-first cp deployment script lists all required runtime files without an unnecessary display font.
