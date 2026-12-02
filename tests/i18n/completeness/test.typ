// Every built-in language defines all the labels of `i18n-words`, with no
// extra key, and every label is a string.
#import "/lib/i18n/translations.typ": translations, i18n-words
#import "/lib/i18n/i18n.typ": format-numbering, numbering-placeholder

#context {
  let all = translations.get()
  let expected = i18n-words.values()
  assert("en" in all, message: "English (the fallback language) must exist")

  for (lang, words) in all {
    let missing = expected.filter(k => k not in words)
    assert(missing.len() == 0, message: "language \"" + lang + "\": missing labels: " + missing.join(", "))
    let extra = words.keys().filter(k => k not in expected)
    assert(extra.len() == 0, message: "language \"" + lang + "\": unknown keys: " + extra.join(", "))
    for (key, value) in words {
      assert(type(value) == str, message: "language \"" + lang + "\": " + key + " must be a string")
    }
    let template = words.at("page-numbering")
    assert(template.contains(numbering-placeholder("page")),
      message: "language \"" + lang + "\": page-numbering must contain {page}")
  }
}
