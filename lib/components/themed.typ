#import "../theme/state.typ": get-theme

// Renders the component `name` with the active theme.
// If the theme defines `theme.components.<name>`, that function is used;
// otherwise `default` is. Both are called as `f(theme, ..args)`, where `args`
// are the component arguments, already checked.
//
// A theme can therefore replace any component, e.g.
//   components: (read-aloud: (theme, body) => ...)
#let themed(name, default, args) = context {
  let theme = get-theme()
  let custom = theme.at("components", default: (:)).at(name, default: none)
  let render = if custom != none { custom } else { default }
  render(theme, ..args)
}
