#import "@preview/rpg-forge:1.0.0": *

// Every built-in theme in one document: the same three-panel game-master
// screen, set once per theme.
//
// To look at some themes only, list them here:
//   #let shown = (themes.pulp, themes.verne)
#let shown = themes.values()

// Set to true to see the grids and the cells whose content does not fit.
#let debug = false

// "dark-sf" -> "Dark SF"
#let display-name(theme) = {
  let name = theme.name.replace("-sf", " SF").replace("-", " ")
  upper(name.first()) + name.slice(1)
}

#let demo(theme) = {
  show: gm-screen.with(
    theme: theme,
    title: "rpg-forge themes — GM screen",
    lang: "en",
    debug: debug,
  )

  // Clues and handouts are numbered from 1 again for each theme.
  for kind in ("clue", "handout") {
    counter(figure.where(kind: "rpg-forge-" + kind)).update(0)
  }

  panel(columns: 3, rows: (1fr, 1fr), title: display-name(theme) + " — Combat")[
    #cell(title: "Turn order")[
      + Surprise round, if any.
      + Everyone rolls initiative.
      + Act in descending order.
      + Ties: highest DEX first.
    ]
    #cell(title: "Actions")[
      - Attack or cast a spell
      - Move
        - Dash
        - Disengage
      - Help, hide or search
      - Ready an action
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
      )
      #callout(title: "Optional rule", kind: "rule")[A Fate point rerolls any die.]
      #callout(title: "Death", kind: "warning")[At 0 HP, roll 1d20 each turn: three failures and the character dies.]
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
      #reference-table(
        title: "Improvised damage",
        columns: (auto, auto, 1fr),
        header: ("Damage", "Severity", "Example"),
        [1d10], [Minor], [Burning coals, a falling bookcase.],
        [2d10], [Serious], [A pit of spikes, a lightning trap.],
        [4d10], [Deadly], [A collapsing vault.],
      )
    ]
  ]

  // The same page decor, under a light backdrop.
  panel(columns: 3, rows: 1, title: "Exploration, with a backdrop", backdrop: true)[
    #cell[
      #random-table(dice: "1d6", title: "Crypt encounters",
        ("2d4 giant rats", "A wandering skeleton", (2, "Nothing"), "A hungry ghoul", "The lich king himself"))
      #reference-table(
        title: "Difficulties",
        columns: (auto, 1fr),
        header: ("DC", "Task"),
        [10], [Easy], [15], [Medium], [20], [Hard],
      )
      #random-table(dice: "d100", title: "Loot", (
        (50, "A few copper coins"),
        (30, "A silver ring"),
        (15, "A potion of healing"),
        (5, "The lich's phylactery"),
      ))
    ]
    #cell[
      #callout(title: "Travel pace", kind: "tip")[
        *Fast*: 30 miles a day. \
        *Normal*: 24 miles a day. \
        *Slow*: 18 miles a day, can sneak.
      ]
      #callout(title: "Darkness", kind: "warning")[Without a light, everyone is blinded.]
      #callout(title: "Torches", kind: "rule")[Bright light in 20 ft, dim light 20 ft further.]
      #location(name: "Stairs", number: 1, map: "A1")[Forty worn steps, slippery with moss.]
      #location(name: "The ossuary", map: "B3")[Bones from floor to ceiling. Some of them move.]
    ]
    #cell[
      #read-aloud[The air grows colder with every step. Your torches gutter, though there is no wind.]
      #timeline(title: "The night of the ritual",
        ("Dusk", [The bell tolls.]),
        ("Midnight", [The dead rise.]),
        ("Dawn", [Morvane is free.]),
      )
      #clue(title: "Bloody footprints")[They lead from the graveyard to Velka's house.]
      #handout(title: "The priest's letter")[
        Our dead do not rest. Come quickly, and come armed.
        #align(end)[— Father Anselm]
      ]
    ]
  ]

  panel(columns: 2, rows: 1, title: "Non-player characters")[
    #cell[
      #npc(
        name: "Velka the Grey",
        subtitle: "Necromancer",
        stats: (
          Attributes: (STR: 8, DEX: 12, CON: 10, INT: 17, WIS: 14, CHA: 11),
          Combat: (HP: 24, AC: 12, Initiative: "+1"),
        ),
      )[
        / Traits: Cunning, Cowardly
        / Spells: Raise dead, Fear
      ][She never fights in melee and flees at the first wound.]
      #npc(
        name: "Father Anselm",
        subtitle: "Village priest",
        stats: (STR: 9, DEX: 8, CON: 11, INT: 13, WIS: 16, CHA: 14),
      )[
        / Traits: Kind, Frightened
        / Knows: The way into the crypt
      ]
    ]
    #cell[
      #stat-block(
        name: "Giant rat",
        subtitle: "Small beast",
        stats: (HP: 7, AC: 12, Speed: "30 ft"),
      )[*Attack:* Bite, 1d4 + disease]
      #sidebar(title: "Names")[Aldric, Berwyn, Cela, Dunstan, Edda, Fenwick, Gisla, Hob, Isolde, Jory.]
      #separator()
      #drop-cap[Rumours run faster than the wind in Saint Aude: ask at the inn, and everyone has seen something in the graveyard.]
      #random-table(dice: "1d6", title: "Rumours",
        ("The bell rings by itself.", "A stranger buys black wax.", "The well has dried up.",
         "Dogs refuse to pass the chapel.", "A grave is empty.", "The priest no longer sleeps."))
    ]
  ]
}

#for theme in shown { demo(theme) }
