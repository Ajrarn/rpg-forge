// Styles shared by every layout (book, gm-screen): text, paragraphs, tables,
// headings, language and active theme. Page settings stay in each layout.
#import "../theme/state.typ": set-theme
#import "../utils.typ": font-args
#import "../i18n/i18n.typ": set-language, update-translation
#import "../components/tables.typ": table-style

#let themed-document(theme, lang: none, custom-i18n: none, body) = {
  let colors = theme.colors

  set text(font: theme.fonts.body, size: theme.sizes.body, fill: colors.ink)
  set text(lang: lang) if lang != none
  set par(justify: true, leading: 0.6em, spacing: 0.9em)
  show raw: set text(font: theme.fonts.mono)

  // Plain tables get the theme look (striped rows, no lines).
  set table(..table-style(theme))

  // Lists: a theme can replace the bullets (content, one per nesting level,
  // e.g. SVG images) and the numbers of numbered lists.
  let ornaments = theme.at("ornaments", default: (:))
  let resolve(value) = if type(value) == function { value(theme) } else { value }
  let markers = resolve(ornaments.at("list-markers", default: auto))
  let numbering = resolve(ornaments.at("enum-numbering", default: auto))
  show: body => {
    set list(marker: markers) if markers != auto
    set enum(numbering: numbering) if numbering != auto
    body
  }

  // Headings
  show heading: set text(..font-args(theme, "heading"), fill: colors.primary)
  show heading: set par(justify: false)
  show heading.where(level: 1): set text(size: theme.sizes.h1)
  show heading.where(level: 2): set text(size: theme.sizes.h2)
  show heading.where(level: 3): set text(size: theme.sizes.h3, fill: colors.secondary)
  show heading.where(level: 1): it => block(
    width: 100%, above: 1.6em, below: 1em, sticky: true,
    inset: (bottom: 0.25em),
    stroke: if theme.ornaments.at("heading-rule", default: false) { (bottom: 0.7pt + colors.primary) },
    it.body,
  )
  // A theme can draw its own headings: components: (heading: (theme, it) => ...).
  // The set rules above (font, colour, size) still apply.
  let custom-heading = theme.at("components", default: (:)).at("heading", default: none)
  show heading: it => if custom-heading != none { custom-heading(theme, it) } else { it }

  set-language(lang)
  if custom-i18n != none { update-translation(custom-i18n) }
  set-theme(theme)

  body
}

// The page background of a theme (a function theme => content, or content).
#let page-background(theme) = {
  let bg = theme.page.background
  if type(bg) == function { bg(theme) } else { bg }
}
