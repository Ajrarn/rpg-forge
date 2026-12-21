// gm-screen panels: a backdrop inside the frame of the page, per panel or from the theme.
#import "/lib/main.typ": *

#show: gm-screen.with(theme: customize(themes.dark-sf, (backdrop: true)))
#panel(columns: 2, rows: 1, title: "Theme default")[
  #cell[#npc(name: "Velka")[Notes]]
  #cell[#callout(backdrop: true)[Explicit backdrop on top of the panel one.]]
]
#panel(columns: 1, rows: 1, backdrop: false)[#cell[No backdrop.]]
#panel(columns: 1, rows: 1, backdrop: 40%)[#cell[#location(name: "Crypt")[Text]]]
