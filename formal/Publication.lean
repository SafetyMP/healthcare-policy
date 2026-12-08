import Std

namespace Publication

def canonical := "https://github.com/SafetyMP/Healthcare-Data-Exchange"

def hexWithLength (width : Nat) (value : String) : Bool :=
  value.length == width && value.toList.all (fun c => c.isDigit || ('a' ≤ c && c ≤ 'f'))

structure Pointer where
  repo : String
  commit : String
  digest : String

def agrees (pointer : Pointer) (computed : String) : Bool :=
  pointer.repo == canonical && hexWithLength 40 pointer.commit &&
    hexWithLength 64 pointer.digest && pointer.digest == computed

theorem matching_fingerprint {pointer : Pointer} {computed : String}
    (ok : agrees pointer computed = true) :
    pointer.repo = canonical ∧ hexWithLength 40 pointer.commit = true ∧
      hexWithLength 64 pointer.digest = true ∧ pointer.digest = computed := by
  simpa [agrees, Bool.and_eq_true, and_assoc] using ok

/-- The sync script emits flat, unquoted fields. Ambiguous duplicate keys fail closed. -/
def field (lines : List String) (name : String) : Except String String :=
  let prefix_ := name ++ ":"
  match lines.filter (·.startsWith prefix_) with
  | [line] => .ok ((line.drop prefix_.length).trimAscii.toString)
  | _ => .error ("expected exactly one " ++ name ++ " field in canonical pointer")

def readPointer (contents : String) : Except String Pointer := do
  let lines := contents.splitOn "\n"
  return ⟨← field lines "canonical_repo", ← field lines "canonical_commit",
    ← field lines "rego_bundle_hash"⟩

end Publication

def main (args : List String) : IO UInt32 := do
  let [path, digest] := args | IO.eprintln "usage: Publication.lean POINTER COMPUTED_SHA256"; return 2
  match Publication.readPointer (← IO.FS.readFile path) with
  | .error message => IO.eprintln message; return 1
  | .ok pointer =>
    if Publication.agrees pointer digest then return 0
    IO.eprintln "Unverified publication. Check the canonical URL, full commit and computed SHA-256."
    return 1
