// Reference rendering of the three-panel screen, always with the fantasy theme.
#import "/tests/compile-file.typ": compile-file
#compile-file("/examples/gm-screen-fantasy.typ", replace: ((regex("theme: themes\\.[a-z-]+"), "theme: themes.fantasy"),))
