// Framed text components: callout, sidebar, read-aloud.
#import "themed.typ": themed
#import "../frames/frame.typ": frame
#import "../checks/tools.typ": check-type

// Accent colour of each callout kind.
#let callout-kinds = (
  note: "primary",
  tip: "secondary",
  warning: "accent",
  rule: "ink",
)

#let _callout(theme, title: none, kind: "note", body) = frame(
  theme, "callout", title: title, accent: theme.colors.at(callout-kinds.at(kind)), body,
)

// A framed box for a rule, a tip, a warning or a note to the game master.
//   #callout(title: "Optional rule", kind: "rule")[...]
#let callout(title: none, kind: "note", body) = {
  check-type("callout.title", title, (str, content), with-none: true)
  assert(kind in callout-kinds,
    message: "`callout.kind` must be one of " + callout-kinds.keys().join(", ") + ", received: " + repr(kind))
  themed("callout", _callout, arguments(title: title, kind: kind, body))
}

#let _sidebar(theme, title: none, body) = frame(theme, "sidebar", title: title, body)

// An aside or digression: background information, designer notes…
#let sidebar(title: none, body) = {
  check-type("sidebar.title", title, (str, content), with-none: true)
  themed("sidebar", _sidebar, arguments(title: title, body))
}

#let _read-aloud(theme, body) = frame(theme, "read-aloud", {
  set text(style: "italic")
  body
})

// Text the game master reads aloud to the players.
#let read-aloud(body) = themed("read-aloud", _read-aloud, arguments(body))
