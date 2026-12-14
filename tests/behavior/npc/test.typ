// `npc` and `stat-block`: statistics in one row or in titled rows, free sections.
#import "/lib/components/stat-block.typ": _stat-groups, npc, stat-block

#assert.eq(_stat-groups("npc", (:)), ())
#assert.eq(_stat-groups("npc", (STR: 8, DEX: 12)), ((none, (STR: 8, DEX: 12)),))
#assert.eq(
  _stat-groups("npc", (Attributes: (STR: 8), Combat: (HP: 24))),
  (("Attributes", (STR: 8)), ("Combat", (HP: 24))),
)

// Any number of free sections, or none.
#npc(name: "Bare")
#npc(name: "Velka", subtitle: "Necromancer", stats: (Attributes: (INT: 17), Combat: (HP: 24)))[
  / Traits: Cunning
][Notes]
#stat-block(name: "Rat", stats: (HP: 7))[*Attack:* Bite][Flees.][More.]
