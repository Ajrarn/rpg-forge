// deep-merge merges nested dictionaries and replaces every other value.
#import "/lib/utils.typ": deep-merge

#assert.eq(deep-merge((a: 1, b: (c: 2, d: 3)), (b: (d: 4))), (a: 1, b: (c: 2, d: 4)))
#assert.eq(deep-merge((a: (1, 2)), (a: (3,))), (a: (3,)))
#assert.eq(deep-merge((a: (x: 1)), (a: none)), (a: none))
#assert.eq(deep-merge((a: 1), (b: (c: 2))), (a: 1, b: (c: 2)))
