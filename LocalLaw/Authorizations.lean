import LocalLaw.Permissions

namespace LocalLaw.Authorizations
open LocalLaw.Conditional (Fact)
open LocalLaw.Permissions (Wording Result effect)

/-- 方式只限于本句列明的路径，不排除另有合法途径。 -/
inductive Modifier where
  | none | basis (text : String) | method (text : String)

structure Rule where
  wording : Wording
  guard : Option String
  actor : Option String
  modifier : Modifier
  action : String

structure Record where
  scope : Fact
  entireAction : Fact
  guardMet : String → Fact
  basisMet : String → Fact
  usesMethod : String → Fact

abbrev Evidence := Rule → Record

def condition (r : Rule) (x : Record) : Fact :=
  match r.guard with
  | none => .yes
  | some s => x.guardMet s

def manner (r : Rule) (x : Record) : Fact :=
  match r.modifier with
  | .none => .yes
  | .basis s => x.basisMet s
  | .method s => x.usesMethod s

def checks (r : Rule) (x : Record) : List Fact :=
  [x.scope, x.entireAction, condition r x, manner r x]

def review (r : Rule) (e : Evidence) : Result :=
  let xs := checks r (e r)
  if .no ∈ xs then .outside
  else if .unknown ∈ xs then .pending
  else effect r.wording

def established (r : Rule) (e : Evidence) : Prop :=
  (e r).scope = .yes ∧ (e r).entireAction = .yes ∧
    condition r (e r) = .yes ∧ manner r (e r) = .yes

theorem established_iff (r : Rule) (e : Evidence) :
    review r e = effect r.wording ↔ established r e := by
  cases a : (e r).scope <;> cases b : (e r).entireAction <;>
    cases c : condition r (e r) <;> cases d : manner r (e r) <;>
    cases w : r.wording <;> simp [review, checks, established, effect, a, b, c, d, w]

def tests (r : Rule) : List Result :=
  let f := fun a b c d v => review r (fun _ => ⟨a,b,fun _ => c,fun _ => d,fun _ => v⟩)
  [f .yes .yes .yes .yes .yes, f .no .yes .yes .yes .yes, f .yes .no .yes .yes .yes,
   f .yes .yes .no .yes .yes, f .yes .yes .yes .no .yes, f .yes .yes .yes .yes .no,
   f .yes .yes .unknown .unknown .unknown, f .unknown .yes .yes .yes .yes,
   f .no .unknown .unknown .unknown .unknown]

end LocalLaw.Authorizations
