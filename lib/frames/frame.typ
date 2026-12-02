// Frame engine: draws the box around a component, following the theme.
//
// A theme describes its frames in `theme.frames`, one entry per usage
// (callout, sidebar, read-aloud, stat-block…). An entry is either:
// - a dictionary of frame settings, or
// - a function `(theme, accent) => dictionary`, so that the frame follows the
//   theme colours even after `customize` (recommended).
// Missing settings come from `default-frame`.
//
// Settings:
//   fill, stroke, radius, inset : as for `block`
//   title-style : "bar" (coloured band at the top) or "inline" (coloured title text)
//   title-fill  : colour of the band ("bar") or of the title text ("inline")
//   title-ink   : colour of the title text on the band ("bar")
//   title-font  : font of the title
//   breakable   : whether the frame may be split across columns or pages
//   spacing     : space above and below the frame

#let default-frame(theme, accent) = (
  fill: none,
  stroke: 0.6pt + accent,
  radius: 2pt,
  inset: (x: 8pt, y: 6pt),
  title-style: "bar",
  title-fill: accent,
  title-ink: theme.colors.on-primary,
  title-font: theme.fonts.heading,
  breakable: true,
  spacing: 1em,
)

// Returns the complete settings of the frame `name` for `theme`.
// `name` may be an array of names: the first one defined by the theme is used,
// e.g. ("npc", "stat-block") lets a theme style NPCs apart from creatures.
#let resolve-frame(theme, name, accent: auto) = {
  let accent = if accent == auto { theme.colors.primary } else { accent }
  let names = if type(name) == array { name } else { (name,) }
  let frames = theme.at("frames", default: (:))
  let style = (:)
  for n in names {
    if n in frames {
      style = frames.at(n)
      break
    }
  }
  if type(style) == function { style = style(theme, accent) }
  default-frame(theme, accent) + style
}

// Draws `body` in the frame `name` of `theme`, with an optional `title`.
#let frame(theme, name, title: none, accent: auto, body) = {
  let s = resolve-frame(theme, name, accent: accent)
  let has-bar = title != none and s.title-style == "bar"
  let has-inline = title != none and s.title-style == "inline"

  block(
    width: 100%,
    fill: s.fill,
    stroke: s.stroke,
    radius: s.radius,
    clip: true,
    breakable: s.breakable,
    above: s.spacing,
    below: s.spacing,
    {
      if has-bar {
        block(width: 100%, fill: s.title-fill, inset: s.inset, above: 0pt, below: 0pt, sticky: true,
          text(font: s.title-font, fill: s.title-ink, weight: "bold", title))
      }
      block(width: 100%, inset: s.inset, above: 0pt, below: 0pt, {
        if has-inline {
          block(below: 0.6em, sticky: true,
            text(font: s.title-font, fill: s.title-fill, weight: "bold", size: 1.1em, title))
        }
        body
      })
    },
  )
}
