import Std

namespace LocalLaw.Duty

inductive Direction where
  | require
  | forbid
  deriving DecidableEq

structure Norm where
  subject : String
  action : String
  direction : Direction

inductive Result where
  | outside
  | unresolved
  | conflicting
  | aligned
  | opposed
  deriving DecidableEq

/-- 报告只指向本条的主体与完整行为。两个证据位独立，允许均无或并存。 -/
structure Evidence where
  subject : String
  action : String
  occurred : Bool
  omitted : Bool

def assess (rule : Norm) (applicable : Option Bool) (e : Evidence) : Result :=
  match applicable with
  | none => .unresolved
  | some false => .outside
  | some true =>
    if rule.subject != e.subject || rule.action != e.action then .unresolved
    else
      match e.occurred, e.omitted with
      | true, true => .conflicting
      | false, false => .unresolved
      | true, false => if rule.direction == .require then .aligned else .opposed
      | false, true => if rule.direction == .require then .opposed else .aligned

def testCase (r : Norm) (a : Option Bool) (yes no : Bool) : Result :=
  assess r a ⟨r.subject, r.action, yes, no⟩

/-- 逐条验证正反行为、缺证、冲突、适用性未知和不适用。 -/
def Cases (r : Norm) (positive negative : Result) : Prop :=
  testCase r (some true) true false = positive ∧
  testCase r (some true) false true = negative ∧
  testCase r (some true) false false = .unresolved ∧
  testCase r (some true) true true = .conflicting ∧
  (∀ y n, testCase r none y n = .unresolved) ∧
  (∀ y n, testCase r (some false) y n = .outside)

theorem obligation (s a : String) : Cases ⟨s,a,.require⟩ .aligned .opposed := by
  simp [Cases, testCase, assess]

theorem prohibition (s a : String) : Cases ⟨s,a,.forbid⟩ .opposed .aligned := by
  simp [Cases, testCase, assess]

theorem unrelated (r : Norm) (e : Evidence)
    (h : r.subject ≠ e.subject ∨ r.action ≠ e.action) :
    assess r (some true) e = .unresolved := by
  rcases h with hs | ha
  · simp [assess, hs]
  · simp [assess, ha]

example : assess ⟨"甲","登记",.require⟩ (some true) ⟨"乙","登记",true,false⟩ = .unresolved := by decide
example : assess ⟨"甲","登记",.require⟩ (some true) ⟨"甲","报告",true,false⟩ = .unresolved := by decide
example : testCase ⟨"甲","登记",.require⟩ (some true) false false = .unresolved := by decide
example : testCase ⟨"甲","登记",.forbid⟩ (some true) true true = .conflicting := by decide

end LocalLaw.Duty
