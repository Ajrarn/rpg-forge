// Scenario components, lists and ornaments, plus the title page, with the steampunk theme.
#import "/tests/compile-file.typ": compile-file
#compile-file("/examples/scenario.typ", replace: ((regex("theme: themes\\.[a-z-]+"), "theme: themes.steampunk"),))
