#import "@preview/rpg-forge:0.1.0": *

// Try another look: themes.fantasy or themes.cyberpunk (their fonts are listed
// in the rpg-forge README; upload them to your project on typst.app).
#show: book.with(
  theme: themes.plain,
  title: "My Scenario",
  subtitle: "An adventure for 3 to 5 players",
  authors: ("Myself",),
  lang: "en",
  columns: 2,
  toc: true,
)

= Introduction

#drop-cap[Write the hook of your scenario here: what happened, who is in trouble, and why the characters get involved.]

#read-aloud[A text the game master reads aloud to the players.]

#timeline(title: "Background",
  ("Long ago", [Something terrible was buried.]),
  ("Last week", [Someone dug it up.]),
)

#callout(title: "Adapting the scenario", kind: "tip")[Advice for the game master.]

= Act I

#scene(title: "The first scene", fields: (Where: [The village], Goal: [Find the culprit]))

#lorem(60)

#clue(title: "A first clue", label: <first-clue>)[What the players learn here.]

#handout(title: "A letter")[A document you print and hand to the players.]

#npc(
  name: "A suspect",
  subtitle: "Innkeeper",
  stats: (Body: 2, Mind: 3, Soul: 1),
)[
  / Traits: Nervous, Greedy
][What the suspect knows and hides (see @first-clue).]

#scene(title: "The hideout")

#location(name: "Entrance", map: "A1")[#lorem(30)]

#location(name: "Cellar", map: "A2")[#lorem(30)]

#random-table(dice: "1d6", title: "Random events",
  ("A noise", "A rat", "A guard", "A trap", (2, "Nothing")))

#separator()

#lorem(40)
