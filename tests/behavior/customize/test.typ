// customize changes only the given values and keeps the rest of the theme.
#import "/lib/main.typ": customize, themes

#let custom = customize(themes.plain, (colors: (primary: red), sizes: (body: 11pt)))
#assert.eq(custom.colors.primary, red)
#assert.eq(custom.colors.accent, themes.plain.colors.accent)
#assert.eq(custom.sizes.body, 11pt)
#assert.eq(custom.sizes.h1, themes.plain.sizes.h1)
#assert.eq(custom.fonts, themes.plain.fonts)
