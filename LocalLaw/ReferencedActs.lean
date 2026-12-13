import LocalLaw.Conditional

namespace LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

inductive Mode where
  | direct | analogous
  deriving DecidableEq

structure Rule where
  context : String
  link : String
  authority : String
  act : String
  mode : Mode

/-- 权限、所有前置条件和适用例外由 scope 确认。依据须依上下文落实到具体文件和版本。
参照办理时，adaptation 另行确认参照范围与必要调整，不能直接沿用明文援引的结果。 -/
structure Evidence where
  scope : String → Fact
  sameMatter : Fact
  resolved : String → Fact
  version : String → Fact
  adaptation : String → String → Fact
  performed : String → Fact
  conformity : String → String → Fact

inductive Result where
  | outside | unrelated | pending | wrongBasis | wrongVersion | wrongAdaptation
  | actAbsent | inconsistent | directMatch | analogyMatch
  deriving DecidableEq

def route (r : Rule) (e : Evidence) : Fact :=
  match r.mode with
  | .direct => .yes
  | .analogous => e.adaptation r.authority r.act

def success : Mode → Result
  | .direct => .directMatch
  | .analogous => .analogyMatch

def gate (x : Fact) (fail next : Result) : Result :=
  match x with
  | .yes => next
  | .no => fail
  | .unknown => .pending

def review (r : Rule) (e : Evidence) : Result :=
  gate (e.scope r.context) .outside <|
  gate e.sameMatter .unrelated <|
  gate (e.resolved r.authority) .wrongBasis <|
  gate (e.version r.authority) .wrongVersion <|
  gate (route r e) .wrongAdaptation <|
  gate (e.performed r.act) .actAbsent <|
  gate (e.conformity r.authority r.act) .inconsistent (success r.mode)

private theorem gate_iff (x : Fact) (bad next : Result) (m : Mode)
    (h : bad ≠ success m) :
    gate x bad next = success m ↔ x = .yes ∧ next = success m := by
  have hp : Result.pending ≠ success m := by cases m <;> decide
  cases x <;> simp [gate, h, hp]

theorem success_iff (r : Rule) (e : Evidence) :
    review r e = success r.mode ↔
    e.scope r.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved r.authority = .yes ∧ e.version r.authority = .yes ∧
    route r e = .yes ∧ e.performed r.act = .yes ∧
    e.conformity r.authority r.act = .yes := by
  unfold review
  iterate 7 rw [gate_iff _ _ _ _ (by cases r.mode <;> decide)]
  simp

def tests (r : Rule) : List Result :=
  let e : Evidence := ⟨fun _ => .yes, .yes, fun _ => .yes, fun _ => .yes,
    fun _ _ => .yes, fun _ => .yes, fun _ _ => .yes⟩
  [review r e, review r {e with scope := fun _ => .no},
   review r {e with scope := fun _ => .unknown}, review r {e with sameMatter := .no},
   review r {e with sameMatter := .unknown}, review r {e with resolved := fun _ => .no},
   review r {e with resolved := fun _ => .unknown}, review r {e with version := fun _ => .no},
   review r {e with version := fun _ => .unknown}, review r {e with adaptation := fun _ _ => .no},
   review r {e with adaptation := fun _ _ => .unknown}, review r {e with performed := fun _ => .no},
   review r {e with performed := fun _ => .unknown}, review r {e with conformity := fun _ _ => .no},
   review r {e with conformity := fun _ _ => .unknown}]

end LocalLaw.ReferencedActs
