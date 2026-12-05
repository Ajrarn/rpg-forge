// Compiles a project file (example, template…) against the working copy.
//
// Example files import `@local/rpg-forge:<version>` and the template imports
// `@preview/rpg-forge:<version>`. To avoid depending on an installed package,
// we read the file, remove that import line and evaluate the rest with
// everything exported by `/lib/main.typ` instead.
//
// `path` is an absolute path from the project root, e.g. "/examples/foo.typ".
// The file must be in a direct subfolder of the root (examples/, template/…)
// so that its relative paths are rewritten correctly.
#import "/lib/main.typ" as rpg-forge

// `replace`: extra (from, to) text replacements, `from` being a string or a
// regex, e.g. to try another theme whatever the file uses:
//   compile-file("/examples/scenario.typ", replace: ((regex("theme: themes\.[a-z-]+"), "theme: themes.fantasy"),))
#let compile-file(path, replace: ()) = {
  let dir = path.split("/").slice(0, -1).join("/")
  let src = read(path)
  let src = src.replace(regex("#import\s+\"@[a-z]+/rpg-forge:[^\"]+\"\s*:\s*\*"), "")
  let src = src.replace("\"../", "\"/").replace("\"./", "\"" + dir + "/")
  for (from, to) in replace { src = src.replace(from, to) }
  eval(src, mode: "markup", scope: dictionary(rpg-forge))
}
