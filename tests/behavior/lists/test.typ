// Themed lists: bullets and numbering given as values or as functions of the theme.
#import "/lib/main.typ": *

#let custom = customize(themes.plain, (ornaments: (
  list-markers: (bullet(rect(fill: red)), bullet(circle(fill: blue), height: 0.5em), [–]),
  enum-numbering: "I.",
)))
#show: book.with(theme: custom, title-page: false)

#context assert.eq(list.marker.len(), 3)
#context assert.eq(enum.numbering, "I.")

- one
  - two
+ first

// Functions follow the colours changed with customize.
#let fantasy-blue = customize(themes.fantasy, (colors: (accent: blue)))
#assert.eq(type((fantasy-blue.ornaments.list-markers)(fantasy-blue)), array)
#assert.eq(type(themes.cyberpunk-light.ornaments.list-markers), function)
#assert.eq(themes.cyberpunk-light.colors.paper, white)
