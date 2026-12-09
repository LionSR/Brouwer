import Lake
open Lake DSL

package «Gametheory» {
  -- Mathlib uses the module system and this library does not yet; without this Lake
  -- warns on every Mathlib import of every file, and the warnings accumulate in the
  -- build logs of every downstream module.
  allowNonModules := true
}

@[default_target]
lean_lib «Gametheory» {
  -- add library configuration options here
}

require mathlib from git
  "https://github.com/leanprover-community/mathlib4"@"v4.29.0"
