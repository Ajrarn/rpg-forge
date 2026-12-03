// Scenario components, lists and ornaments, plus the title page, with the fantasy theme.
#import "/tests/compile-file.typ": compile-file
#compile-file("/examples/scenario.typ", replace: (("themes.plain", "themes.fantasy"),))
