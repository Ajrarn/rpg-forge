// Scenario components, lists and ornaments, plus the title page, with the dark-sf theme.
#import "/tests/compile-file.typ": compile-file
#compile-file("/examples/scenario.typ", replace: ((regex("theme: themes\\.[a-z-]+"), "theme: themes.dark-sf"),))
