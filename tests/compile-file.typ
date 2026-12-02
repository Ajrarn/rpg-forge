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

#let compile-file(path) = {
  let dir = path.split("/").slice(0, -1).join("/")
  let src = read(path)
  let src = src.replace(regex("#import\s+\"@[a-z]+/rpg-forge:[^\"]+\"\s*:\s*\*"), "")
  let src = src.replace("\"../", "\"/").replace("\"./", "\"" + dir + "/")
  eval(src, mode: "markup", scope: dictionary(rpg-forge))
}
