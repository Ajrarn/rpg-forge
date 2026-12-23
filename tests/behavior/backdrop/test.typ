// Backdrop: a light background behind components, per call or for the whole theme.
#import "/lib/main.typ": *
#import "/lib/frames/backdrop.typ": backdrop-fill, default-backdrop-opacity

#assert.eq(backdrop-fill(themes.plain, none), none)
#assert.eq(backdrop-fill(themes.plain, false), none)
#assert.eq(backdrop-fill(themes.plain, true), white.transparentize(100% - default-backdrop-opacity))
#assert.eq(backdrop-fill(themes.plain, 40%), white.transparentize(60%))
#assert.eq(backdrop-fill(themes.plain, red), red)

// The backdrop is black for a theme with a dark page; a colour is kept as it is.
#assert.eq(backdrop-fill(themes.cyberpunk, true), black.transparentize(100% - default-backdrop-opacity))
#assert.eq(backdrop-fill(themes.cyberpunk, 40%), black.transparentize(60%))
#assert.eq(backdrop-fill(themes.cyberpunk, red), red)
#for theme in themes.values().filter(t => t.name != "cyberpunk") {
  assert.eq(backdrop-fill(theme, 40%), white.transparentize(60%), message: theme.name)
}

// A theme can turn it on for every component.
#let theme = customize(themes.dark-sf, (backdrop: 80%))
#assert.eq(theme.backdrop, 80%)

#show: book.with(theme: theme)
// Every component accepts it, framed (also with a shaped background) or not.
#callout(title: "Rule", backdrop: true)[Text]
#sidebar(backdrop: false)[Text]
#read-aloud(backdrop: 50%)[Text]
#npc(name: "Velka", stats: (INT: 17))[Notes]
#stat-block(name: "Rat", backdrop: white)[Bite]
#clue(backdrop: true)[Text]
#handout(backdrop: true)[Text]
#location(name: "Crypt", backdrop: true)[Text]
#timeline(backdrop: true, ("Then", [Now]))
#reference-table(backdrop: true, columns: 2, [A], [B])
#random-table(backdrop: true, ("A", "B", "C", "D", "E", "F"))
