#import "@local/rpg-forge:0.1.0": *


#let list-themes = dict-values(themes)

#for th in list-themes {
  // Every main component with the cthulhu theme, in a two-column book.
  show: book.with(
    theme: th,
    title: th.name,
    lang: "en",
    columns: 2,
    title-page: false,
  )
  [
    = Boxes
  
  #read-aloud[A cold mist rises from the graveyard. Somewhere below, a bell tolls thirteen times.]
  
  #callout(title: "Optional rule", kind: "rule")[Players may spend a Fate point to reroll any die.]
  
  #callout(title: "Tip")[Let the players find the crypt by themselves.]
  
  #callout(title: "Warning", kind: "warning")[This scene can kill careless characters.]
  
  #sidebar(title: "The lich king's legend")[#lorem(45)]
  
  = Characters
  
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
  
  #stat-block(
    name: "Giant rat",
    subtitle: "Small beast",
    stats: (HP: 7, AC: 12, Speed: "30 ft"),
  )[*Attack:* Bite, 1d4 + disease]
  
  = Tables
  
  #random-table(dice: "1d6", title: "Crypt encounters",
    ("2d4 giant rats", "A wandering skeleton", (2, "Nothing"), "A hungry ghoul", "The lich king himself"))
  
  #random-table(dice: "d100", title: "Loot", (
    (50, "A few copper coins"),
    (30, "A silver ring"),
    (15, "A potion of healing"),
    (5, "The lich's phylactery"),
  ))
  
  #reference-table(
    title: "Difficulties",
    columns: (auto, 1fr),
    header: ("DC", "Task"),
    [10], [Easy],
    [15], [Hard],
    [20], [Heroic],
  )
  
  #callout(title: "Bullets")[
    Choice:
    - Kill
    - Avoid to be killed
      - Win at all price
      - Just be cool
  ]
  ]
}