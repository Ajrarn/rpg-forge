#import "@preview/rpg-forge:1.0.0": *

// A game-master screen with portrait panels.
// `paper` accepts any Typst paper name, or (width: 20cm, height: 25cm).
#show: gm-screen.with(
  theme: themes.steampunk,
  title: "The Clockwork Heart — GM screen",
  paper: "a4",
  orientation: "portrait",
  panels: 2,
  lang: "en",
)

#panel(columns: 2, rows: (auto, auto, 1fr), title: "Combat")[
  #cell(title: "Turn order")[
    + Surprise round, if any.
    + Everyone rolls initiative.
    + Act in descending order.
    + Ties: highest Reflexes first.
  ]
  #cell(title: "Actions")[
    - Attack or aim
    - Repair a machine
      - Needs tools
      - One round per damage point
    - Vent the boiler
  ]
  #cell(colspan: 2)[
    #reference-table(
      title: "Boiler pressure",
      columns: (auto, auto, 1fr),
      header: ("Bars", "Bonus", "Effect"),
      [1–3], [+0], [The machine purrs.],
      [4–6], [+1], [Rivets creak, gauges tremble.],
      [7–9], [+2], [Roll for a leak every round.],
      [10], [—], [The boiler explodes.],
    )
  ]
  #cell[
    #callout(title: "Overpressure", kind: "rule")[A mechanic may push the boiler by one bar per round.]
    #callout(title: "Steam burns", kind: "warning")[1d6 damage per round in the jet.]
  ]
  #cell[
    #random-table(dice: "1d6", title: "Mishaps",
      ("A valve bursts", "The chain slips", (2, "Thick black smoke"), "A gear flies off", "Total breakdown"))
  ]
]

#panel(columns: 1, rows: (auto, 1fr), title: "Non-player characters")[
  #cell[
    #npc(
      name: "Ada Copperfield",
      subtitle: "Airship mechanic",
      stats: (
        Attributes: (Body: 2, Reflexes: 3, Mind: 5, Charm: 2),
        Combat: (Health: 12, Armour: 1, Initiative: "+3"),
      ),
    )[
      / Traits: Stubborn, brilliant
      / Gear: Wrench, goggles, pocket boiler
    ][She talks to machines, and swears that they answer.]
  ]
  #cell[
    #stat-block(
      name: "Clockwork hound",
      subtitle: "Guard automaton",
      stats: (Health: 9, Armour: 3, Speed: "12 m"),
    )[*Attack:* Steel jaws, 1d6 + 2]
    #random-table(dice: "1d6", title: "Rumours on the docks",
      ("A dirigible landed with no crew.", "The Duke's heart ticks.", "Coal prices will double.",
       "Rats have been seen with brass teeth.", "The great clock strikes thirteen.", "Someone is buying old gears."))
  ]
]
