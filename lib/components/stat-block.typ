// Stat blocks for creatures, vehicles, NPCs… with no game system imposed:
// statistics and fields are free label/value pairs.
#import "themed.typ": themed
#import "../utils.typ": font-args
#import "../frames/frame.typ": frame
#import "../i18n/i18n.typ": translate
#import "../checks/tools.typ": check-type

// Maximum number of statistics on one row of the grid.
#let max-stats-per-row = 6

#let _rule(theme) = line(length: 100%, stroke: 0.5pt + theme.colors.secondary)

// The shared rendering of `stat-block` and `npc`.
// `frame-name` lets themes style NPCs apart from other stat blocks.
#let render-stat-block(theme, frame-name, name, subtitle, tag, stats, fields, body) = {
  let colors = theme.colors
  frame(theme, frame-name, {
    set par(justify: false)
    // Header: name and subtitle, with an optional tag on the right ("NPC").
    grid(
      columns: (1fr, auto),
      align: (start + bottom, end + bottom),
      {
        text(..font-args(theme, "heading"), size: 1.2em, weight: "bold", fill: colors.primary, name)
        if subtitle != none {
          linebreak()
          text(style: "italic", fill: colors.muted, subtitle)
        }
      },
      if tag != none { text(size: 0.8em, weight: "bold", fill: colors.secondary, upper(tag)) },
    )

    if stats.len() > 0 {
      _rule(theme)
      let n = calc.min(stats.len(), max-stats-per-row)
      grid(
        columns: (1fr,) * n,
        row-gutter: 0.6em,
        align: center,
        ..stats.pairs().map(((label, value)) => {
          text(size: 0.8em, weight: "bold", fill: colors.primary, label)
          linebreak()
          [#value]
        }),
      )
    }

    if fields.len() > 0 or body != none { _rule(theme) }
    for (label, value) in fields {
      block(above: 0.45em, below: 0.45em)[#text(weight: "bold", fill: colors.primary, label) #value]
    }
    if body != none {
      block(above: 0.6em, body)
    }
  })
}

// The notes of a stat block are optional: `#npc(...)` or `#npc(...)[notes]`.
#let _optional-body(name, args) = {
  assert(args.named().len() == 0,
    message: "`" + name + "` got unexpected arguments: " + args.named().keys().join(", "))
  assert(args.pos().len() <= 1, message: "`" + name + "` takes at most one body")
  args.pos().at(0, default: none)
}

#let _check-stats-fields(prefix, stats, fields) = {
  check-type(prefix + ".stats", stats, (dictionary,))
  check-type(prefix + ".fields", fields, (dictionary,))
}

#let _stat-block(theme, name: none, subtitle: none, stats: (:), fields: (:), body) = render-stat-block(
  theme, "stat-block", name, subtitle, none, stats, fields, body,
)

// A generic stat block.
//   #stat-block(
//     name: "Giant rat", subtitle: "Small beast",
//     stats: (STR: 6, DEX: 14, HP: 7),
//     fields: (Attack: [Bite, 1d4], Special: [Disease]),
//   )[Rats always flee when wounded.]
#let stat-block(name: none, subtitle: none, stats: (:), fields: (:), ..body) = {
  let body = _optional-body("stat-block", body)
  check-type("stat-block.name", name, (str, content))
  check-type("stat-block.subtitle", subtitle, (str, content), with-none: true)
  _check-stats-fields("stat-block", stats, fields)
  themed("stat-block", _stat-block,
    arguments(name: name, subtitle: subtitle, stats: stats, fields: fields, body))
}

#let _npc(theme, name: none, role: none, stats: (:), traits: (), fields: (:), body) = {
  let all-fields = (:)
  if traits.len() > 0 { all-fields.insert(translate("traits"), traits.join(", ")) }
  let fields = all-fields + fields
  render-stat-block(theme, ("npc", "stat-block"), name, role, translate("npc"), stats, fields, body)
}

// A non-player character: name, role, free statistics, traits and notes.
//   #npc(name: "Velka", role: "Necromancer", stats: (INT: 17), traits: ("Cunning",))[...]
#let npc(name: none, role: none, stats: (:), traits: (), fields: (:), ..body) = {
  let body = _optional-body("npc", body)
  check-type("npc.name", name, (str, content))
  check-type("npc.role", role, (str, content), with-none: true)
  check-type("npc.traits", traits, (array,))
  _check-stats-fields("npc", stats, fields)
  themed("npc", _npc,
    arguments(name: name, role: role, stats: stats, traits: traits, fields: fields, body))
}
