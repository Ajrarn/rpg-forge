#import "@preview/rpg-forge:1.0.0": *

// Scenario components, lists and ornaments with the plain theme.
#show: book.with(
  theme: themes.fantasy,
  title: "The Lich King's Crypt",
  subtitle: "A scenario for 3 to 5 adventurers",
  authors: ("Jane Doe", "John Smith"),
  lang: "en",
  columns: 2,
  title-page: true,
)

= Introduction


#drop-cap[Three hundred years ago, the lich king Morvane was sealed beneath the chapel of Saint Aude. Last week, the gravedigger found the seal *broken* and the crypt door ajar. The villagers are frightened, and the priest has sent for help.]

What the characters can learn in the village:
- the gravedigger saw lights in the chapel;
- Velka buys candles and *black* wax;
  - the chandler finds it odd;
  - the priest does not know;
- three graves were opened.

How to run the first evening:
+ Let the players meet the priest.
+ Give them the letter (@letter).
+ End on the bell tolling thirteen times.

The main characters:
/ Father Anselm: the old priest, who wrote the letter and fears for his flock.
/ Velka the Grey: a stranger who arrived last month and buys black wax.
/ Morvane: the lich king, sealed beneath the chapel three hundred years ago.

#timeline(title: "Before the adventure",
  ("−300 years", [Morvane is sealed in the crypt.]),
  ("−20 years", [The chapel is abandoned after a fire.]),
  ("Last month", [Velka the Grey arrives in the village.]),
  ("Last week", [The seal is found broken (see @footprints).]),
)

#separator()

#lorem(30)

= Act I: the village

#scene(title: "The frightened village", fields: (Where: [Saint Aude], Goal: [Gather rumours]))

#lorem(50)

#clue(title: "Bloody footprints", label: <footprints>)[They lead from the graveyard to Velka's house.]

#handout(title: "The priest's letter", label: <letter>)[
  #set text(style: "italic")
  To whom it may concern: our dead do not rest. Come quickly, and come armed.
  #align(end)[— Father Anselm]
]

#scene(title: "Into the crypt", fields: (Where: [Under the chapel]))

The players enter at @stairs. The priest's letter (@letter) asks for armed help.

#location(name: "Stairs", map: "A1", label: <stairs>)[#lorem(35)]

#location(name: "The ossuary", map: "B3")[#lorem(45)]

#location(name: "Morvane's tomb", number: 7)[#lorem(30)]
