// The light variant of the cyberpunk theme documented in its file compiles,
// and frames with a measured background (chamfered panels) render.
#import "/lib/main.typ": *

#show: book.with(
  theme: customize(themes.cyberpunk, (colors: (paper: white, ink: black, table-stripe: luma(235)))),
  title: "Light",
  title-page: false,
)
#callout(title: "Note")[A panel with a chamfered background.]
#stat-block(name: "Drone", stats: (HP: 12))
