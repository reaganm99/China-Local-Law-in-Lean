import LocalLaw.Conditional

namespace LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

inductive Kind where
  | filing | review | approval | decision | vote

structure Rule where
  context : String
  send : String
  office : String
  act : String
  kind : Kind

/-- 已按同一事项核对的材料。收件、办理、批准、决定、表决是不同事实。
    目标机关和所请事项按原文指定的完整称谓匹配，别名和机构变更由外部核实。 -/
structure Evidence where
  scope : String → Fact
  sameMatter : Fact
  sent : String → Fact
  recipient : String → Fact
  purpose : String → Fact
  received : Fact
  reviewed : Fact
  approved : Fact
  decided : Fact
  voted : Fact

inductive Result where
  | outside | unrelated | notSent | wrongRecipient | wrongPurpose
  | pending | sentOnly | noOutcome | confirmed
  deriving DecidableEq

def outcome (r : Rule) (e : Evidence) : Fact :=
  match r.kind with
  | .filing => e.received
  | .review => e.reviewed
  | .approval => e.approved
  | .decision => e.decided
  | .vote => e.voted

def gate (x : Fact) (bad next : Result) : Result :=
  match x with
  | .yes => next
  | .no => bad
  | .unknown => .pending

def review (r : Rule) (e : Evidence) : Result :=
  gate (e.scope r.context) .outside <|
  gate e.sameMatter .unrelated <|
  gate (e.sent r.send) .notSent <|
  gate (e.recipient r.office) .wrongRecipient <|
  gate (e.purpose r.act) .wrongPurpose <|
  match outcome r e with
  | .yes => .confirmed
  | .no => .noOutcome
  | .unknown => .sentOnly

private theorem gate_iff (x : Fact) (bad next : Result) (h : bad ≠ .confirmed) :
    gate x bad next = .confirmed ↔ x = .yes ∧ next = .confirmed := by
  cases x <;> simp [gate, h]

theorem confirmed_iff (r : Rule) (e : Evidence) :
    review r e = .confirmed ↔ e.scope r.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent r.send = .yes ∧ e.recipient r.office = .yes ∧ e.purpose r.act = .yes ∧
      outcome r e = .yes := by
  unfold review
  iterate 5 rw [gate_iff _ _ _ (by decide)]
  cases outcome r e <;> simp

def tests (r : Rule) : List Result :=
  let e : Evidence := ⟨fun _ => .yes, .yes, fun _ => .yes, fun _ => .yes, fun _ => .yes,
    .yes, .yes, .yes, .yes, .yes⟩
  [review r e, review r {e with scope := fun _ => .no}, review r {e with scope := fun _ => .unknown},
   review r {e with sameMatter := .no}, review r {e with sameMatter := .unknown},
   review r {e with sent := fun _ => .no}, review r {e with sent := fun _ => .unknown},
   review r {e with recipient := fun _ => .no}, review r {e with recipient := fun _ => .unknown},
   review r {e with purpose := fun _ => .no}, review r {e with purpose := fun _ => .unknown},
   review r {e with received := .no}, review r {e with reviewed := .no},
   review r {e with approved := .no}, review r {e with decided := .no}, review r {e with voted := .no},
   review r {e with received := .unknown, reviewed := .unknown, approved := .unknown,
                    decided := .unknown, voted := .unknown}]

end LocalLaw.ReferralSteps
