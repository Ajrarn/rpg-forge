# Changelog

## Unreleased

- Examples: `showcase-book` and `showcase-gm-screen` show every component in every theme, in one document each,
  with their PDFs. They replace the `theme-*` examples.
- Backdrops are black instead of white for themes with a dark page (`cyberpunk`), whose text is light.
- Fixed: the tail or swash of a `drop-cap` (the `fantasy` A, Q, R…) no longer runs into the text, see `ornaments.drop-cap-overhang`.
- `paper` and `orientation` on `book` and `gm-screen`: any Typst paper or custom dimensions, portrait
  or landscape (e.g. portrait GM screens). The page decors of `pulp` and `dark-sf` follow the page size.
- Fixed: an `auto` row of a `panel` took the whole height of the page; it now follows its content.
- `steampunk` theme: brass-pipe page border with a valve and a gauge, meshing cogwheels, screwed plates.
- Frames: `title-size`.
- gm-screen: some space between the title of a panel and its cells.
- gm-screen `panel(backdrop:)`: a backdrop over the page decor, inside the frame of the page. Theme pages
  are split into `background` (decor) and `border` (frame), with `backdrop-shape` for the panel backdrop.
- `backdrop` on every component (and as a theme key for all of them): a light, partly transparent
  background for readability over busy pages; frames can shape it with `backdrop-shape` (chamfers).
- `npc` and `stat-block` are generic: `npc` takes `subtitle` (was `role`), `stats` may hold several titled
  rows (`(Attributes: (STR: 8), Combat: (HP: 24))`), and `traits` / `fields` give way to free sections
  (`#npc(...)[/ Traits: Cunning][Notes]`), each below a rule.
- Themed term lists (`/ Term: description`): each theme styles the term and the separator, `ornaments.terms` to change them.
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
- `gm-screen` layout: one landscape A4 page per `panel`, grid of `cell`s (`colspan`, `rowspan`, `x`, `y`, `title`),
  expected number of `panels`, `debug` mode (grid tracks, overflowing cells, panel count). Margin from `page.screen-margin`.
- Layouts share their text, table and heading styles (`layouts/common.typ`).
- Scenario components: `location` (numbered, map reference), `clue`, `handout`, `scene` (numbered heading
  with summary fields), `timeline`. Locations, clues, handouts and scenes accept a `label` for `@` references.
- Ornaments: `separator` (from `theme.ornaments.separator`) and `drop-cap`.
- Themed title page: theme separator by default, or `components.title-page`; the cyberpunk theme has its own.
- Fantasy and cyberpunk styles for clues, handouts and separators.
- The starter template shows every component, with the `fantasy` theme, and lists the available themes.
- Themed lists: `ornaments.list-markers` (bullets per level, e.g. SVG images sized with `bullet`) and
  `ornaments.enum-numbering`. Gold lozenges for fantasy, neon arrow heads and "01" numbers for cyberpunk.
- `cyberpunk-light` theme: the cyberpunk theme on white paper with deeper colours.
- `western` theme: "wanted poster" page border with sheriff stars, stitched-leather sidebars, telegram handouts,
  engraved cartridge and bullet-hole bullets (fonts: Rye, Old Standard TT).
- `pirates` theme: sea-chart page (rhumb lines, compass rose, chequered border), rope frames and rules, anchor
  separator, doubloon bullets (fonts: Pirata One, IM Fell English SC, Alegreya).
- `pulp` theme: kraft paper and travel map with a dotted flight route, poster titles with a drop shadow,
  sun-ray title page, fedora and "X" bullets, telegram handouts (fonts: Alfa Slab One, Oswald,
  Libre Baskerville, Special Elite).
- `cthulhu` theme: pale greenish paper, tentacles rising from the page and curling in the corners of
  sidebars, eye separator, tentacle-curl and sucker bullets, blackletter titles (fonts: Grenze Gotisch,
  IM Fell English SC, EB Garamond, Special Elite).
- `verne` theme: riveted double border with cogwheels, faint globe, riveted title rules, brass-plate callouts,
  cog and rivet bullets (fonts: Abril Fatface, Playfair Display, Old Standard TT).
- `dark-sf` theme: grey paper, ruined skyline, tendrils of darkness, luminous HUD border and title bars,
  backlit title page, hexagon and shard bullets (fonts: Oxanium, Exo 2, Share Tech Mono).
- Tests: `compile-file` replacements accept a regex; the scenario and screen tests set their theme
  whatever the example file uses.
- Optional `fonts.top-edge` for fonts with wrong metrics; `font-args(theme, role)` helper.
- `recolor-svg` accepts a second colour (`#SECOND` placeholder).
- The drop-cap letter is sized from its real outline, whatever the font metrics.
