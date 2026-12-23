// Reference rendering of every main component with the cyberpunk-light theme.
// Rendered with the fonts of fonts/ (tt run --font-path fonts).
#import "/tests/compile-file.typ": compile-file
#compile-file("/examples/components.typ", replace: (("theme: themes.plain", "theme: themes.cyberpunk-light"),))
