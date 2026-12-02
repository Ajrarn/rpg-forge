# Changelog

## Unreleased

- Package skeleton: `book` layout (A4, 1–3 columns, title page, table of contents, `full-width`).
- Theme system: theme state, `customize()` with deep merge, theme validation, `plain` theme.
- Internationalisation: `en` and `fr`, `custom-i18n`, `translate()`.
- Components: `callout` (note, tip, warning, rule), `sidebar`, `read-aloud`, `stat-block`, `npc`,
  `reference-table`, `random-table` (computed dice ranges for dX, NdX, d100, d66).
- Frame engine (`theme.frames`) and per-theme component overrides (`theme.components`).
- Plain tables follow the theme (striped rows).
- Frames: double borders (`inner-stroke`), stretched `background`, mirrored corner ornaments (`corners`),
  centred and upper-case titles.
- Themes can draw their own headings (`components.heading`) and page background (`page.background` as a function).
- `fantasy` theme: parchment page with a gold border, ornamented frames, centred level-1 headings with a flourish.
- Frames: `title-prefix`; stretched backgrounds get the measured height of the frame.
- Shared `recolor-svg` helper for theme ornaments.
- `cyberpunk` theme: dark grid page with HUD marks, chamfered panels, neon headings with a gradient rule.
- Theme fonts in `fonts/` (OFL), used by the tests and typst.app; excluded from the package.
