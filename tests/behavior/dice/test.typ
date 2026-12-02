// Dice faces, entry weights and range labels of random tables.
#import "/lib/components/dice.typ": dice-faces, entry-weights, dice-ranges, format-face

#assert.eq(dice-faces("1d6"), (1, 2, 3, 4, 5, 6))
#assert.eq(dice-faces("d4"), (1, 2, 3, 4))
#assert.eq(dice-faces("2d6").len(), 11)
#assert.eq(dice-faces("2d6").first(), 2)
#assert.eq(dice-faces("d66").len(), 36)
#assert.eq(dice-faces("d66").slice(5, 7), (16, 21))

// Plain entries share the faces equally when possible.
#assert.eq(entry-weights("1d12", range(6)), (2,) * 6)
#assert.eq(entry-weights("1d6", ("a", (2, "b"), "c", "d", "e")), (1, 2, 1, 1, 1))

#assert.eq(dice-ranges("1d6", (1, 2, 1, 1, 1)), ("1", "2–3", "4", "5", "6"))
#assert.eq(dice-ranges("d100", (50, 30, 15, 5)), ("01–50", "51–80", "81–95", "96–00"))
#assert.eq(dice-ranges("2d6", (1, 10)), ("2", "3–12"))
#assert.eq(dice-ranges("d66", (6, 30)), ("11–16", "21–66"))
#assert.eq(format-face("d100", 7), "07")
