import Lean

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
  -- Restrict the pointer to the flat format emitted by sync-policy-repo.sh.
  -- A second key with indentation or whitespace before ':' is ambiguous.
  for line in lines do
    if line.trimAscii.isEmpty || line.startsWith "#" then continue
    let key :: _ := line.splitOn ":" | throw "missing pointer field"
    unless ["canonical_repo", "canonical_commit", "rego_bundle_hash", "synced_at"].contains key &&
        line.startsWith (key ++ ":") do
      throw "unexpected canonical pointer field"
  if (lines.filter (·.startsWith "synced_at:")).length > 1 then
    throw "duplicate sync timestamp"
  return ⟨← field lines "canonical_repo", ← field lines "canonical_commit",
    ← field lines "rego_bundle_hash"⟩

private def sample := "# sync\ncanonical_repo: https://example.org\ncanonical_commit: a\nrego_bundle_hash: b\n"
#guard (readPointer sample).toOption.isSome
#guard (readPointer (sample ++ "canonical_commit: c\n")).toOption.isNone
#guard (readPointer (sample ++ " canonical_repo: other\n")).toOption.isNone
#guard (readPointer (sample ++ "rego_bundle_hash : c\n")).toOption.isNone

/-- The published policy owns the chex root; consent arrives separately over OPAL. -/
def ownsPolicyOnly (roots : List String) := decide (roots = ["chex"])

theorem accepted_roots (roots : List String) (ok : ownsPolicyOnly roots = true) :
    roots = ["chex"] := of_decide_eq_true ok

def checkRoots : IO Unit := do
  let path : System.FilePath := ".manifest"
  unless (← path.symlinkMetadata).type == .file do
    throw (IO.userError "expected a regular .manifest file")
  let text ← IO.FS.readFile path
  let decoded : Except String (List String) := do
    let manifest ← Lean.Json.parse text
    Lean.fromJson? (← manifest.getObjVal? "roots")
  match decoded with
  | .ok roots => unless ownsPolicyOnly roots do
      throw (IO.userError "expected the sole manifest root chex")
  | .error message => throw (IO.userError s!"invalid manifest roots: {message}")

abbrev Files := List (String × String)

/-- File names bind each Git blob to its intended place in the deployment. -/
def sameFiles (published mirror : Files) : Bool := decide (published.Perm mirror)

theorem exact_file_binding {published mirror : Files} (ok : sameFiles published mirror = true)
    (name blob : String) : (name, blob) ∈ published ↔ (name, blob) ∈ mirror := by
  have perm : published.Perm mirror := of_decide_eq_true ok
  exact perm.mem_iff

private def deployable (name : String) :=
  name.endsWith ".rego" && !name.endsWith "_test.rego"

private def git (checkout : String) (args : Array String) : IO String :=
  IO.Process.run { cmd := "git", args := #["-C", checkout] ++ args }

def checkSource (checkout : String) (pointer : Pointer) : IO Unit := do
  -- CI supplies the canonical default branch at HEAD with its full history.
  unless (← git checkout #["cat-file", "-t", pointer.commit]).trimAscii == "commit" do
    throw (IO.userError "the recorded revision must be a commit object")
  let _ ← git checkout #["merge-base", "--is-ancestor", pointer.commit, "HEAD"]
  let tree ← git checkout #["ls-tree", "-z", pointer.commit ++ ":policy"]
  let mut published : Files := []
  for entry in (tree.splitOn "\x00").filter (!·.isEmpty) do
    let header :: parts := entry.splitOn "\t" | throw (IO.userError "invalid Git tree record")
    if parts.isEmpty then throw (IO.userError "missing Git tree path")
    let name := String.intercalate "\t" parts
    if deployable name then
      let [mode, "blob", oid] := header.splitOn " " | throw (IO.userError "expected a policy blob")
      unless mode == "100644" || mode == "100755" do throw (IO.userError "expected regular Rego file")
      published := (name, oid) :: published
  let mut mirror : Files := []
  for entry in ← (← IO.currentDir).readDir do
    if deployable entry.fileName then
      unless (← entry.path.symlinkMetadata).type == .file do
        throw (IO.userError "expected regular mirror file")
      let oid ← git checkout #["hash-object", "--no-filters", "--", entry.path.toString]
      mirror := (entry.fileName, oid.trimAscii.toString) :: mirror
  unless !published.isEmpty && sameFiles published mirror do
    throw (IO.userError "mirror files differ from the named canonical commit under policy/")

end Publication

def main (args : List String) : IO UInt32 := do
  let [path, digest] := args | IO.eprintln "expected POINTER SHA256"; return 2
  Publication.checkRoots
  match Publication.readPointer (← IO.FS.readFile path) with
  | .error message => IO.eprintln message; return 1
  | .ok pointer =>
    unless Publication.agrees pointer digest do
      IO.eprintln "Unverified publication. Check the canonical URL, full commit and computed SHA-256."
      return 1
    if let some checkout ← IO.getEnv "CHEX_CANONICAL_CHECKOUT" then
      Publication.checkSource checkout pointer
    return 0
