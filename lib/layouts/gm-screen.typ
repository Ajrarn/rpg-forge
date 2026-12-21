// Layout for game-master screens: one landscape A4 page per panel, each panel
// being a grid of cells that hold any component.
//
//   #show: gm-screen.with(theme: themes.fantasy, panels: 3)
//   #panel(columns: 3, rows: 2, title: "Combat")[
//     #cell(colspan: 2)[#random-table(...)]
//     #cell(rowspan: 2, title: "Conditions")[...]
//     #cell[...]
//   ]
//
// Text is never shrunk automatically: content that does not fit in its cell is
// cut off. With `debug: true`, the grid is drawn and overflowing cells are
// shown in red with the amount of overflow.
#import "../themes/plain/theme.typ": plain
#import "../checks/check-gm-screen.typ": check-gm-screen, check-panel, check-cell
#import "common.typ": themed-document, page-background
#import "../theme/state.typ": theme-state
#import "../frames/backdrop.typ": backdrop-fill, backdrop-covered, check-backdrop

#let _debug-state = state("rpg-forge-screen-debug", false)
#let _margin-state = state("rpg-forge-screen-margin", 1.5cm)
#let _panel-counter = counter("rpg-forge-panel")
#let _debug-color = rgb("#e4007c")

// A cell of a panel. `x` and `y` (from 0) place it explicitly; by default
// cells fill the grid from left to right, top to bottom.
#let cell(colspan: 1, rowspan: 1, x: auto, y: auto, title: none, body) = {
  check-cell(colspan, rowspan, x, y, title)
  let content = {
    if title != none { heading(level: 2, outlined: false, bookmarked: false, title) }
    body
  }
  grid.cell(colspan: colspan, rowspan: rowspan, x: x, y: y, layout(size => context {
    let debug = _debug-state.get()
    let overflow = if debug { measure(content, width: size.width).height - size.height } else { 0pt }
    block(width: 100%, height: 100%, clip: true, above: 0pt, below: 0pt,
      stroke: if overflow > 0.5pt { 1.5pt + _debug-color }, content)
    if overflow > 0.5pt {
      place(bottom + right, box(fill: _debug-color, inset: 3pt,
        text(size: 7pt, fill: white, font: "DejaVu Sans Mono",
          "overflow +" + str(calc.round(overflow.mm(), digits: 1)) + " mm")))
    }
  }))
}

// Turns the positional arguments of `panel` into a list of grid cells:
// `panel[#cell[..] #cell[..]]` and `panel(cell[..], cell[..])` both work.
#let _collect-cells(items) = {
  let cells = ()
  for item in items {
    let children = if item.func() == grid.cell { (item,) }
      else if item.has("children") { item.children }
      else { (item,) }
    for child in children {
      if child.func() == grid.cell {
        cells.push(child)
      } else if child.func() not in ([ ].func(), parbreak, linebreak) {
        panic("a panel only accepts cells: wrap its content in `cell[...]`")
      }
    }
  }
  cells
}

// One panel of the screen, on its own page. `columns` and `rows` give the
// number of equal tracks, or a list of track sizes (e.g. (1fr, 2fr)).
// `backdrop` (see frames/backdrop.typ) draws a light background over the page
// decor, inside the frame of the page; `auto` follows the theme's `backdrop`
// key. Components of a panel with a backdrop then skip their own, unless they
// ask for one explicitly.
#let panel(columns: 3, rows: 2, title: none, backdrop: auto, ..items) = {
  check-panel(columns, rows, title, items)
  check-backdrop("panel.backdrop", backdrop)
  let fill-of(theme) = backdrop-fill(if backdrop == auto { theme.at("backdrop", default: none) } else { backdrop })
  let cells = _collect-cells(items.pos())
  let columns = if type(columns) == int { (1fr,) * columns } else { columns }
  let rows = if type(rows) == int { (1fr,) * rows } else { rows }

  page(background: context {
    let theme = theme-state.get()
    page-background(theme, backdrop: fill-of(theme), margin: _margin-state.get())
  }, context {
    _panel-counter.step()
    let theme = theme-state.get()
    backdrop-covered.update(fill-of(theme) != none)
    let gutter = theme.page.column-gutter * 0.75
    let debug = _debug-state.get()

    // Empty tracks, drawn behind the cells in debug mode.
    let tracks = grid(columns: columns, rows: rows, gutter: gutter,
      ..range(columns.len() * rows.len()).map(i => rect(
        width: 100%, height: 100%, fill: _debug-color.transparentize(95%),
        stroke: (paint: _debug-color.transparentize(40%), thickness: 0.5pt, dash: "dashed"),
        align(bottom + right, text(size: 6pt, fill: _debug-color, font: "DejaVu Sans Mono",
          "x" + str(calc.rem(i, columns.len())) + " y" + str(calc.quo(i, columns.len())))))))
    let cells-grid = grid(columns: columns, rows: rows, gutter: gutter, ..cells)

    grid(columns: 1fr, rows: (auto, 1fr), gutter: 0pt,
      if title != none { heading(level: 1, title) },
      block(width: 100%, height: 100%, {
        if debug { place(tracks) }
        cells-grid
      }))
    backdrop-covered.update(false)
  })
}

// Layout for game-master screens. Use it with `#show: gm-screen.with(...)`,
// then write one `panel` per page.
#let gm-screen(
  theme: plain,
  title: none,          // document title (PDF metadata)
  panels: auto,         // expected number of panels (e.g. 3 or 4), checked at the end
  lang: none,
  custom-i18n: none,
  margin: auto,         // auto uses theme.page.screen-margin, then 1.5cm
  debug: false,
  body,
) = {
  check-gm-screen(theme, title, panels, lang, custom-i18n, margin, debug)
  let margin = if margin != auto { margin } else { theme.page.at("screen-margin", default: 1.5cm) }

  set document(title: title) if type(title) == str
  set page(
    paper: "a4",
    flipped: true,
    margin: margin,
    fill: theme.colors.paper,
    background: page-background(theme),
    header: none,
    footer: none,
    foreground: context {
      let current = _panel-counter.get().first()
      let total = _panel-counter.final().first()
      let mismatch = panels != auto and total != panels
      set text(size: 7pt, font: "DejaVu Sans Mono", fill: white)
      if debug {
        place(top + left, dx: 4pt, dy: 4pt, box(fill: _debug-color, inset: 3pt,
          "panel " + str(current) + " / " + str(total)))
      }
      // Shown on the last page when the number of panels is not the expected one.
      if mismatch and counter(page).get() == counter(page).final() {
        place(bottom + center, dy: -4pt, box(fill: _debug-color, inset: 4pt,
          "expected " + str(panels) + " panels, found " + str(total)))
      }
    },
  )

  show: themed-document.with(theme, lang: lang, custom-i18n: custom-i18n)
  // Narrow cells read better without justification.
  set par(justify: false)
  _debug-state.update(debug)
  // The default page backdrop sits just outside the margins.
  _margin-state.update(if type(margin) == length { margin } else { theme.page.at("screen-margin", default: 1.5cm) })

  body
}
