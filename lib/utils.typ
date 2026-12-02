// Recursively merges `override` into `base`.
// Nested dictionaries are merged key by key; any other value of `override`
// (array, color, function, none…) replaces the value of `base`.
//
//   deep-merge((a: 1, b: (c: 2, d: 3)), (b: (d: 4)))  ->  (a: 1, b: (c: 2, d: 4))
#let deep-merge(base, override) = {
  if type(base) != dictionary or type(override) != dictionary {
    return override
  }
  let result = base
  for (key, value) in override {
    let previous = result.at(key, default: none)
    if type(previous) == dictionary and type(value) == dictionary {
      result.insert(key, deep-merge(previous, value))
    } else {
      result.insert(key, value)
    }
  }
  result
}

// Joins a list of names: ("A", "B", "C") -> "A, B and C" (with the given `and`).
#let join-names(names, and-word) = {
  if names.len() == 0 { return none }
  names.join(", ", last: " " + and-word + " ")
}
