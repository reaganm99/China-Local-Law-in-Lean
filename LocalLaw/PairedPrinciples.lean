import LocalLaw.Conditional

namespace LocalLaw.PairedPrinciples
open LocalLaw.Conditional (Fact)

/-- 分别保留“并重”“结合”“协调”等关系，不把两方面同时出现当成关系已获证实。 -/
inductive Relation where
  | combine | coordinate | unify | equalWeight | cooperate | connect | adapt
  | integrate | consistent | organic | promote | complement | close
  deriving DecidableEq

structure Rule where
  context : String
  left : String
  right : String
  relation : Relation

/-- 在同一项工作中分别核实左项、右项及其关系。各关系以原词及适用标准为准。 -/
structure Evidence where
  scope : Fact
  left : Fact
  right : Fact
  link : Relation → Fact

inductive Result where
  | outside | pending | matched | leftMissing | rightMissing | bothMissing | mismatch
  deriving DecidableEq

def pair : Fact → Fact → Fact → Result
  | .no, .no, _ => .bothMissing
  | .no, _, _ => .leftMissing
  | _, .no, _ => .rightMissing
  | .yes, .yes, .yes => .matched
  | .yes, .yes, .no => .mismatch
  | _, _, _ => .pending

def review (r : Rule) (e : Evidence) : Result :=
  match e.scope with
  | .no => .outside
  | .unknown => .pending
  | .yes => pair e.left e.right (e.link r.relation)

def confirmed (r : Rule) (e : Evidence) : Prop :=
  e.scope = .yes ∧ e.left = .yes ∧ e.right = .yes ∧ e.link r.relation = .yes

theorem matched_iff (r : Rule) (e : Evidence) :
    review r e = .matched ↔ confirmed r e := by
  unfold review confirmed
  cases e.scope <;> simp
  cases e.left <;> cases e.right <;> cases e.link r.relation <;> simp [pair]

def tests (r : Rule) : List Result :=
  let good : Evidence := ⟨.yes, .yes, .yes, fun _ => .yes⟩
  let atRelation := fun (k : Relation) =>
    review r {good with link := fun v => if v = k then .yes else .no}
  [review r good, review r {good with scope := .no}, review r {good with scope := .unknown},
   review r {good with left := .no}, review r {good with right := .no},
   review r {good with left := .no, right := .no},
   review r {good with left := .unknown}, review r {good with right := .unknown},
   review r {good with link := fun _ => .unknown}, review r {good with link := fun _ => .no},
   atRelation .combine, atRelation .coordinate, atRelation .unify, atRelation .equalWeight,
   atRelation .cooperate, atRelation .connect, atRelation .adapt, atRelation .integrate,
   atRelation .consistent, atRelation .organic, atRelation .promote, atRelation .complement,
   atRelation .close]

end LocalLaw.PairedPrinciples
