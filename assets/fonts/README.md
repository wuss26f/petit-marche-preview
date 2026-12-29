# Website fonts

Main h1 and section h2 headings use locally hosted Patrick Hand Regular by Patrick Wagesreiter, a lighter upright handwriting face complementary to the Petit Marché logo. Native weight 400, normal style, no synthetic bold/italic. The existing fonts/patrick-hand.ttf and SIL OFL license were inspected; the same family's official Google Fonts Latin WOFF2 is hosted locally for a smaller transfer. Knewave is no longer requested by the site; its old files remain archived.

Current font: patrick-hand-latin.ac5bc9033b25.woff2 (23,944 bytes), content-hashed SHA-256 prefix. License: patrick-hand-OFL.txt, copied from the existing full SIL OFL 1.1 text. The Latin asset includes é and current heading punctuation. Local preload matches the font-face URL exactly; font-display:swap. No remote font requests occur at runtime.

Body copy, navigation, card captions, eyebrow labels and supporting controls retain their existing Courier stack and colors. Logo and PDF/menu preview artwork remain unchanged.

Heading fill starts with the existing brand orange. Supporting browsers clip a sparse static SVG paper-mark pattern inside the real glyphs; unsupported, print and forced-color paths render solid readable text. No white outline, faux thinning or animation. Selection remains visible. The changed main stylesheet has a SHA-256-based version query so previously cached CSS is not reused.

Official family: https://github.com/google/fonts/tree/main/ofl/patrickhand
Official license: https://raw.githubusercontent.com/google/fonts/main/ofl/patrickhand/OFL.txt
Webfont CSS: https://fonts.googleapis.com/css2?family=Patrick+Hand&display=swap
Unmodified webfont source: https://fonts.gstatic.com/s/patrickhand/v25/LDI1apSQOAYtSuYWp8ZhfYe8XsLL.woff2
