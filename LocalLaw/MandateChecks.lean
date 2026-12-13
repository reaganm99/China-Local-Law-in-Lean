import LocalLaw.Conditional

namespace LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

structure Rule where
  context : String
  principal : String
  partner : Option String
  act : String
  optional : Bool

structure Evidence where
  scope : String → Fact
  linked : Fact
  actor : String → Fact
  competent : String → String → Fact
  cooperation : String → String → Fact
  recorded : String → Fact

inductive Result where
  | outside | pending | unrelated | wrongActor | wrongRemit | partnerMissing
  | recorded | notRecorded | optionUsed | optionNotUsed
  deriving DecidableEq

def partnerStatus (r : Rule) (e : Evidence) : Fact :=
  match r.partner with
  | none => .yes
  | some other => e.cooperation r.principal other

def seen (r : Rule) : Result := if r.optional then .optionUsed else .recorded
def missing (r : Rule) : Result := if r.optional then .optionNotUsed else .notRecorded

def gate (x : Fact) (bad next : Result) : Result :=
  match x with
  | .no => bad
  | .unknown => .pending
  | .yes => next

def review (r : Rule) (e : Evidence) : Result :=
  gate (e.scope r.context) .outside <|
  gate e.linked .unrelated <|
  gate (e.actor r.principal) .wrongActor <|
  gate (e.competent r.principal r.act) .wrongRemit <|
  gate (partnerStatus r e) .partnerMissing <|
  gate (e.recorded r.act) (missing r) (seen r)

private theorem gate_iff (r : Rule) (x : Fact) (bad next : Result) (h : bad ≠ seen r) :
    gate x bad next = seen r ↔ x = .yes ∧ next = seen r := by
  have hp : Result.pending ≠ seen r := by unfold seen; split <;> decide
  cases x <;> simp [gate, h, hp]

theorem seen_iff (r : Rule) (e : Evidence) :
    review r e = seen r ↔ e.scope r.context = .yes ∧ e.linked = .yes ∧
    e.actor r.principal = .yes ∧ e.competent r.principal r.act = .yes ∧
    partnerStatus r e = .yes ∧ e.recorded r.act = .yes := by
  unfold review
  iterate 6 rw [gate_iff r _ _ _ (by cases h : r.optional <;> simp [missing, seen, h])]
  simp

def tests (r : Rule) : List Result :=
  let e : Evidence := ⟨fun _ => .yes, .yes, fun _ => .yes, fun _ _ => .yes,
    fun _ _ => .yes, fun _ => .yes⟩
  [review r e, review r {e with scope := fun _ => .no},
   review r {e with scope := fun _ => .unknown}, review r {e with linked := .no},
   review r {e with linked := .unknown}, review r {e with actor := fun _ => .no},
   review r {e with actor := fun _ => .unknown}, review r {e with competent := fun _ _ => .no},
   review r {e with competent := fun _ _ => .unknown}, review r {e with cooperation := fun _ _ => .no},
   review r {e with cooperation := fun _ _ => .unknown}, review r {e with recorded := fun _ => .no},
   review r {e with recorded := fun _ => .unknown}]

end LocalLaw.MandateChecks
