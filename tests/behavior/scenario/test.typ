// Scenario components: automatic numbering, number restart, labels and references.
#import "/lib/main.typ": *
#show: book.with(title-page: false, lang: "fr")

#location(name: "A", label: <a>)[]
#location(name: "B", number: 10, label: <b>)[]
#location(name: "C", label: <c>)[]
#clue(label: <k>)[x]
#clue[y]
#handout(label: <h>)[z]
#scene(title: "One", label: <s1>)
#scene(title: "Two")

#context {
  let number(lbl) = counter(figure.where(kind: query(lbl).first().kind)).at(lbl).first()
  assert.eq(number(<a>), 1)
  assert.eq(number(<b>), 10)
  assert.eq(number(<c>), 11)
  assert.eq(number(<k>), 1)
  assert.eq(number(<h>), 1)
  // Supplements follow the language.
  assert.eq(query(<a>).first().supplement, [Lieu])
  assert.eq(query(<k>).first().supplement, [Indice])
  assert.eq(number(<s1>), 1)
  assert.eq(query(<s1>).first().supplement, [Scène])
  // Scenes are headings, so they appear in the table of contents.
  assert.eq(query(heading).len(), 2)
  // The number is written into the heading (it would be wrong in the outline otherwise).
  assert.eq(query(heading).last().body.children.at(2), [2])
}

// References compile.
@a @k @h @s1

// Drop caps: plain string, single word, markup, more lines.
#drop-cap("Word")
#drop-cap[Once *upon* a _time_ #lorem(20)]
#drop-cap(lines: 3)[#lorem(60)]

#separator()
#timeline(("1", [one]), ("2", [two]))
