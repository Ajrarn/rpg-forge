#import "../themes/plain/theme.typ": plain
#import "../theme/state.typ": set-theme
#import "../i18n/i18n.typ": set-language, update-translation, translate, format-numbering
#import "../utils.typ": join-names
#import "../checks/check-book.typ": check-book
#import "../components/tables.typ": table-style

// Places `body` across all the columns of the page, at the top or bottom of
// the current page (a float). Useful for wide tables or maps in a 2-column book.
#let full-width(placement: top, body) = place(
  placement, scope: "parent", float: true, clearance: 1em, body,
)

// Title page: centred title block, without header, footer or columns.
#let _title-page(theme, title, subtitle, authors, date) = page(
  header: none, footer: none, columns: 1,
  align(center + horizon, {
    set par(justify: false)
    if title != none {
      text(font: theme.fonts.display, size: theme.sizes.title, fill: theme.colors.primary, weight: "bold", title)
    }
    if subtitle != none {
      v(0.8em)
      text(size: theme.sizes.subtitle, fill: theme.colors.secondary, style: "italic", subtitle)
    }
    if authors.len() > 0 {
      v(2.5em)
      context text(size: theme.sizes.subtitle * 0.85, join-names(authors, translate("author-and")))
    }
    if date != none {
      v(0.6em)
      text(fill: theme.colors.muted, if type(date) == datetime { date.display() } else { date })
    }
    // The title page is not numbered: the next page is page 1.
    counter(page).update(0)
  }),
)

// Layout for supplements and scenarios. Use it with `#show: book.with(...)`.
#let book(
  theme: plain,
  title: none,
  subtitle: none,
  authors: (),
  date: none,
  lang: none,           // e.g. "fr"; none uses text.lang, then "en"
  custom-i18n: none,    // e.g. (fr: (npc: "Personnage")): see update-translation
  columns: 1,
  title-page: true,
  toc: false,
  body,
) = {
  let authors = if type(authors) == array { authors } else { (authors,) }
  check-book(theme, title, subtitle, authors, date, lang, custom-i18n, columns, title-page, toc)

  let colors = theme.colors

  set document(title: title, author: authors.filter(a => type(a) == str)) if type(title) == str

  set page(
    paper: "a4",
    margin: theme.page.margin,
    columns: columns,
    fill: colors.paper,
    // A theme may give a function (theme => content) to follow `customize`.
    background: {
      let bg = theme.page.background
      if type(bg) == function { bg(theme) } else { bg }
    },
    header: context {
      if title != none {
        set text(size: 0.8em, fill: colors.muted)
        align(end, title)
        if theme.page.at("header-rule", default: true) {
          v(-0.6em)
          line(length: 100%, stroke: 0.4pt + colors.muted)
        }
      }
    },
    footer: context {
      set text(size: 0.85em, fill: colors.muted)
      align(center, format-numbering(translate("page-numbering"), "page", counter(page).get().first()))
    },
  )
  set std.columns(gutter: theme.page.column-gutter)

  set text(font: theme.fonts.body, size: theme.sizes.body, fill: colors.ink)
  set text(lang: lang) if lang != none
  set par(justify: true, leading: 0.6em, spacing: 0.9em)
  show raw: set text(font: theme.fonts.mono)

  // Plain tables get the theme look (striped rows, no lines).
  set table(..table-style(theme))

  // Headings
  show heading: set text(font: theme.fonts.heading, fill: colors.primary)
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

  if title-page {
    _title-page(theme, title, subtitle, authors, date)
  }
  if toc {
    // Always on one column, even in a multi-column book.
    page(columns: 1, context outline(title: translate("contents")))
  }
  body
}
