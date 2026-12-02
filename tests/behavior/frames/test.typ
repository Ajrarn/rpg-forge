// Frame settings: defaults, fallback names, and colours that follow customize.
#import "/lib/frames/frame.typ": resolve-frame
#import "/lib/main.typ": themes, customize

// A frame unknown to the theme gets the defaults.
#let s = resolve-frame(themes.plain, "unknown")
#assert.eq(s.title-style, "bar")
#assert.eq(s.corners, none)

// ("npc", "stat-block"): the theme has no npc frame, so stat-block is used.
#assert.eq(resolve-frame(themes.plain, ("npc", "stat-block")).breakable, false)

// Frame functions follow the colours changed with customize.
#let custom = customize(themes.fantasy, (colors: (accent: blue)))
#assert.eq(resolve-frame(custom, "callout").stroke, 0.9pt + blue)

// The accent of a callout kind reaches the frame.
#assert.eq(resolve-frame(themes.plain, "callout", accent: red).title-fill, red)

// Every built-in theme is complete.
#import "/lib/checks/check-theme.typ": check-theme
#for (name, theme) in themes { check-theme(theme, name: name) }
