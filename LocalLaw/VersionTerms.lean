import LocalLaw.Conditional

namespace LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/-- 索引键为本仓库按版本 ID 派生的标识与条号。正文中的限定语在同一对象上核对。 -/
structure Rule where
  key : String
  term : String
  shortName : Option String
  qualifier : String
  category : String

structure Evidence where
  key : String
  query : String
  objectId : Nat
  scope : Fact
  testFact : Nat → String → Fact

def validName (r : Rule) (name : String) : Bool :=
  name == r.term || r.shortName == some name

inductive Result where
  | otherEntry | otherName | outside | pending | otherCategory | failsQualifier | fits
  deriving DecidableEq

def review (r : Rule) (e : Evidence) : Result :=
  if e.key ≠ r.key then .otherEntry
  else if !validName r e.query then .otherName
  else match e.scope with
  | .no => .outside
  | .unknown => .pending
  | .yes =>
    match e.testFact e.objectId r.category, e.testFact e.objectId r.qualifier with
    | .no, _ => .otherCategory
    | _, .no => .failsQualifier
    | .yes, .yes => .fits
    | _, _ => .pending

theorem fits_iff (r : Rule) (e : Evidence) :
    review r e = .fits ↔ e.key = r.key ∧ validName r e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId r.category = .yes ∧
      e.testFact e.objectId r.qualifier = .yes := by
  by_cases hk : e.key = r.key
  · cases hn : validName r e.query <;> cases hs : e.scope <;>
      cases hc : e.testFact e.objectId r.category <;>
      cases hq : e.testFact e.objectId r.qualifier <;> simp [review, hk, hn, hs, hc, hq]
  · simp [review, hk]

def tests (r : Rule) : List Result :=
  let e : Evidence := ⟨r.key, r.term, 1, .yes, fun _ _ => .yes⟩
  let t := fun a b => review r {e with testFact := fun _ w => if w = r.category then a else b}
  [review r e, review r {e with key := ""}, review r {e with query := ""},
   review r {e with scope := .no}, review r {e with scope := .unknown},
   t .no .yes, t .yes .no, t .unknown .yes, t .yes .unknown, t .no .unknown, t .unknown .no,
   review r {e with testFact := fun i w => if (i == 1) == (w == r.category) then .yes else .no},
   review r {e with query := r.shortName.getD ""}]

end LocalLaw.VersionTerms
