#import "../themes/plain/theme.typ": plain
#import "../i18n/i18n.typ": translate, format-numbering
#import "../utils.typ": join-names
#import "../checks/check-book.typ": check-book
#import "common.typ": themed-document, page-background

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
    background: page-background(theme),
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

  show: themed-document.with(theme, lang: lang, custom-i18n: custom-i18n)

  if title-page {
    _title-page(theme, title, subtitle, authors, date)
  }
  if toc {
    // Always on one column, even in a multi-column book.
    page(columns: 1, context outline(title: translate("contents")))
  }
  body
}
