#import "@local/rpg-forge:0.1.0": *

// A three-panel game-master screen with the fantasy theme.
// Set `debug: true` to see the grid and the cells whose content does not fit.
#show: gm-screen.with(
  theme: themes.cthulhu,
  title: "The Lich King's Crypt — GM screen",
  panels: 3,
  lang: "en",
  debug: false,
)

#panel(columns: 3, rows: 2, title: "Combat")[
  #cell(title: "Turn order")[
    + Surprise round, if any.
    + Everyone rolls initiative (1d20 + DEX).
    + Act in descending order.
    + Ties: highest DEX first.
  ]
  #cell(title: "Actions")[
    *Attack*, *Cast a spell*, *Dash*, *Disengage*, *Dodge*, *Help*, *Hide*, *Ready*, *Search*, *Use an object*.
  ]
  #cell(rowspan: 2)[
    #reference-table(
      title: "Conditions",
      columns: (auto, 1fr),
      header: ("Condition", "Effect"),
      [Blinded], [Fails sight checks; attacks against it have advantage.],
      [Frightened], [Disadvantage while the source is in sight.],
      [Grappled], [Speed 0.],
      [Poisoned], [Disadvantage on attacks and checks.],
      [Prone], [Melee attacks against it have advantage.],
      [Stunned], [Cannot act; fails STR and DEX saves.],
      [Unconscious], [Drops everything, falls prone.],
      [Blinded], [Fails sight checks; attacks against it have advantage.],
      [Frightened], [Disadvantage while the source is in sight.],
      [Grappled], [Speed 0.],
      [Poisoned], [Disadvantage on attacks and checks.],
      [Prone], [Melee attacks against it have advantage.],
      [Stunned], [Cannot act; fails STR and DEX saves.],
      [Unconscious], [Drops everything, falls prone.],
    )
  ]
  #cell(colspan: 2)[
    #reference-table(
      title: "Cover",
      columns: (auto, auto, 1fr),
      header: ("Cover", "AC bonus", "Example"),
      [Half], [+2], [A low wall, a barrel, a creature.],
      [Three-quarters], [+5], [An arrow slit, a thick tree trunk.],
      [Total], [—], [Cannot be targeted directly.],
    )
  ]
]

#panel(columns: (1fr, 1fr, 1.2fr), rows: 2, title: "Exploration")[
  #cell[
    #reference-table(
      title: "Difficulties",
      columns: (auto, 1fr),
      header: ("DC", "Task"),
      [5], [Very easy], [10], [Easy], [15], [Medium], [20], [Hard], [25], [Very hard],
    )
  ]
  #cell[
    #random-table(dice: "1d6", title: "Crypt encounters",
      ("2d4 giant rats", "A wandering skeleton", (2, "Nothing"), "A hungry ghoul", "The lich king himself"))
  ]
  #cell(rowspan: 2)[
    #callout(title: "Travel pace", kind: "tip")[
      *Fast*: 30 miles a day, −5 to passive Perception. \
      *Normal*: 24 miles a day. \
      *Slow*: 18 miles a day, can sneak.
    ]
    #read-aloud[The air grows colder with every step. Your torches gutter, though there is no wind.]
  ]
  #cell(colspan: 2, title: "Light")[
    *Bright light*: normal vision. *Dim light*: disadvantage on Perception (sight). *Darkness*: effectively blinded. A torch gives bright light in 20 ft and dim light for 20 more feet.
  ]
]

#panel(columns: 2, rows: 1, title: "Non-player characters")[
  #cell[
    #npc(
      name: "Velka the Grey",
      role: "Necromancer",
      stats: (STR: 8, DEX: 12, CON: 10, INT: 17, WIS: 14, CHA: 11),
      traits: ("Cunning", "Cowardly"),
      fields: (Spells: [Raise dead, Fear]),
    )[She never fights in melee and flees at the first wound.]
    #stat-block(
      name: "Giant rat",
      subtitle: "Small beast",
      stats: (HP: 7, AC: 12, Speed: "30 ft"),
      fields: (Attack: [Bite, 1d4 + disease]),
    )
  ]
  #cell[
    #random-table(dice: "d100", title: "Loot", (
      (50, "A few copper coins"),
      (30, "A silver ring"),
      (15, "A potion of healing"),
      (5, "The lich's phylactery"),
    ))
    #sidebar(title: "Names")[Aldric, Berwyn, Cela, Dunstan, Edda, Fenwick, Gisla, Hob, Isolde, Jory.]
  ]
]
