// Shared helpers for theme ornaments.

// Turns the text of an SVG file into an image, recoloured on the fly.
// The SVG uses "#COLOR" (main colour) and "#PAPER" (background colour) as
// placeholders, so ornaments follow the colours changed with `customize`.
// Read the file in the theme folder (paths are relative to the calling file):
//   recolor-svg(read("assets/corner.svg"), theme.colors.accent, width: 100%)
#let recolor-svg(svg, color, paper: white, ..args) = image(
  bytes(svg.replace("#COLOR", color.to-hex()).replace("#PAPER", paper.to-hex())),
  format: "svg",
  ..args,
)
