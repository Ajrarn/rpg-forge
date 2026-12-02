// gm-screen: one page per panel, cells given as markup or as arguments.
#import "/lib/main.typ": *

#show: gm-screen.with(panels: 2)

// Cells written in the panel body and cells given as arguments both work.
#panel(columns: 2, rows: 1)[
  #cell[A]
  #cell[B]
]
#panel(columns: (1fr, 2fr), rows: (auto, 1fr), cell(colspan: 2)[Title], cell[C], cell[D])

// One page per panel.
#context assert.eq(counter(page).final().first(), 2)
