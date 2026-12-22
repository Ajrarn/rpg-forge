// Themed term lists: every theme styles the term, and customize can replace each key.
#import "/lib/main.typ": *

#for name in ("plain", "fantasy", "cyberpunk", "cyberpunk-light", "western", "pirates", "pulp", "cthulhu", "verne", "dark-sf", "steampunk") {
  let theme = themes.at(name)
  let style = (theme.ornaments.terms)(theme)
  assert("term" in style and "separator" in style, message: name)
}

#let custom = customize(themes.plain, (ornaments: (terms: (
  term: t => text(fill: red, t),
  separator: [ — ],
  hanging-indent: 2em,
))))
#show: book.with(theme: custom, title-page: false, lang: "fr")

#context assert.eq(terms.hanging-indent, 2em)
#context assert.eq(terms.separator, [ — ])

/ Titre: une description.
/ Autre: une autre description, assez longue pour revenir à la ligne sous le retrait suspendu.
