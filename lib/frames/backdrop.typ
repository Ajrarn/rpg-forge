// Backdrop: a light, partly transparent background behind a component, so
// that its text stays readable over a busy page background.
//
// Accepted values (the `backdrop` argument of components, or the `backdrop`
// key of a theme for every component):
//   auto          : (components only) follow the theme, off by default
//   none or false : no backdrop
//   true          : white at `default-backdrop-opacity`
//   a ratio       : white at that opacity, e.g. 50%
//   a colour      : that colour, e.g. white.transparentize(40%)
#import "../checks/tools.typ": check-type

#let default-backdrop-opacity = 70%

#let check-backdrop(name, value) = {
  if value == auto { return }
  check-type(name, value, (bool, ratio, color), with-none: true)
  if type(value) == ratio {
    assert(value >= 0% and value <= 100%,
      message: "`" + name + "` must be between 0% and 100%, received: " + repr(value))
  }
}

// The fill of a backdrop value, or none.
#let backdrop-fill(value) = {
  if value == none or value == false { none }
  else if value == true { white.transparentize(100% - default-backdrop-opacity) }
  else if type(value) == ratio { white.transparentize(100% - value) }
  else { value }
}

// Set by gm-screen panels drawn over a backdrop: components inside them then
// skip their own backdrop, unless they ask for one explicitly.
#let backdrop-covered = state("rpg-forge-backdrop-covered", false)

// A page backdrop shape (`page.backdrop-shape` of a theme): a rectangle
// `edge` from the edges of the page, e.g. inside a page border.
#let page-backdrop-rect(edge, radius: 0pt) = (theme, fill) => place(top + left, dx: edge, dy: edge,
  rect(width: 100% - 2 * edge, height: 100% - 2 * edge, radius: radius, fill: fill, stroke: none))
