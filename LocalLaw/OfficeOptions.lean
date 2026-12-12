import LocalLaw.Conditional

namespace LocalLaw.OfficeOptions
open LocalLaw.Conditional (Fact)

structure Rule where
  context : String
  first : String
  second : String
  action : String

/-- 两个候选机关各自核对本案权限和实际办理记录，不能把一方的权限与另一方的行为合并。
    候选仅按明示词组列出，不推定当事人有选择权或两方互斥。 -/
structure Record where
  applicable : Fact
  authority : String → Fact
  acted : String → String → Fact

abbrev Evidence := Rule → Record

def paired : Fact → Fact → Fact
  | .yes, .yes => .yes
  | .no, _ | _, .no => .no
  | _, _ => .unknown

def candidate (r : Rule) (e : Evidence) (a : String) : Fact :=
  paired ((e r).authority a) ((e r).acted a r.action)

inductive Result where
  | outside | pending | neither | found
  deriving DecidableEq

def combine : Fact → Fact → Fact → Result
  | .no, _, _ => .outside
  | .yes, .yes, _ | .yes, _, .yes => .found
  | .yes, .no, .no => .neither
  | _, _, _ => .pending

def review (r : Rule) (e : Evidence) : Result :=
  combine (e r).applicable (candidate r e r.first) (candidate r e r.second)

def documented (r : Rule) (e : Evidence) (a : String) : Prop :=
  (e r).authority a = .yes ∧ (e r).acted a r.action = .yes

theorem paired_iff (a b : Fact) : paired a b = .yes ↔ a = .yes ∧ b = .yes := by
  cases a <;> cases b <;> decide

theorem combine_iff (a b c : Fact) :
    combine a b c = .found ↔ a = .yes ∧ (b = .yes ∨ c = .yes) := by
  cases a <;> cases b <;> cases c <;> decide

theorem found_iff (r : Rule) (e : Evidence) :
    review r e = .found ↔ (e r).applicable = .yes ∧
      (documented r e r.first ∨ documented r e r.second) := by
  simp [review,combine_iff,candidate,paired_iff,documented]

def tests (r : Rule) : List Result :=
  let f := fun a b c d h => review r (fun _ =>
    ⟨a,fun k => if k == r.first then b else d,
      fun k _ => if k == r.first then c else h⟩)
  let g := f .yes
  [g .yes .yes .no .no,g .no .no .yes .yes,g .yes .yes .yes .yes,
   g .yes .no .no .yes,g .no .yes .yes .no,g .yes .no .yes .no,
   g .yes .unknown .no .yes,g .unknown .yes .yes .no,
   g .yes .yes .unknown .unknown,g .unknown .no .no .unknown,
   f .no .yes .yes .yes .yes,f .unknown .yes .yes .yes .yes]

end LocalLaw.OfficeOptions
