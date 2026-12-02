// Debug mode: grid tracks, explicit placement, an overflowing cell (clipped,
// outlined in red) and the banner for a wrong number of panels.
#import "/lib/main.typ": *
#show: gm-screen.with(theme: themes.cyberpunk, debug: true, panels: 2)
#panel(columns: (1fr, 2fr), rows: (1fr, 1fr))[
  #cell(title: "Too long")[#lorem(400)]
  #cell(rowspan: 2)[#callout(title: "Hacking")[#lorem(30)] #random-table(dice: "1d6", title: "Glitches", ("A", "B", "C", "D", "E", "F"))]
  #cell(x: 0, y: 1)[#sidebar(title: "Net")[#lorem(20)]]
]
