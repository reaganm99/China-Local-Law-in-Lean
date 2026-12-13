import LocalLaw.Conditional

namespace LocalLaw.ScopedActs
open LocalLaw.Conditional (Fact)

inductive Mode where
  | duty | right | choice | ban
  deriving DecidableEq

structure Rule where
  context : String
  subject : String
  qualifier : String
  action : String
  mode : Mode

/-- 先确定条文适用范围。限定语与具体行为必须对应同一事件。
    如有省略，主体或共同前提应由条文上下文补全，不能由本程序推定。 -/
structure Evidence where
  sameEvent : Bool
  applies : String → Fact
  party : String → Fact
  exempt : Fact
  performance : String → Fact
  manner : String → String → Fact

inductive Finding where
  | outside | pending | exception | performed | missing | exercised
  | unusedRight | chosen | notChosen | forbiddenAct | noSuchAct
  deriving DecidableEq

def outcome (mode : Mode) (done : Bool) : Finding :=
  match mode, done with
  | .duty, true => .performed
  | .duty, false => .missing
  | .choice, true => .chosen
  | .choice, false => .notChosen
  | .right, true => .exercised
  | .right, false => .unusedRight
  | .ban, true => .forbiddenAct
  | .ban, false => .noSuchAct

def qualification (r : Rule) (e : Evidence) : Fact :=
  if r.qualifier.isEmpty then .yes else e.manner r.action r.qualifier

def review (r : Rule) (e : Evidence) : Finding :=
  if !e.sameEvent then .outside else
  match e.applies r.context, e.party r.subject, e.exempt with
  | .no, _, _ | _, .no, _ => .outside
  | _, _, .yes => .exception
  | .yes, .yes, .no =>
    match e.performance r.action, qualification r e with
    | .no, _ | _, .no => outcome r.mode false
    | .yes, .yes => outcome r.mode true
    | _, _ => .pending
  | _, _, _ => .pending

theorem review_iff (r : Rule) (e : Evidence) :
    review r e = outcome r.mode true ↔ e.sameEvent = true ∧
    e.applies r.context = .yes ∧ e.party r.subject = .yes ∧ e.exempt = .no ∧
    e.performance r.action = .yes ∧ qualification r e = .yes := by
  have h : Finding.outside ≠ outcome r.mode true ∧ Finding.pending ≠ outcome r.mode true ∧
      Finding.exception ≠ outcome r.mode true ∧ outcome r.mode false ≠ outcome r.mode true := by
    cases r.mode <;> decide
  obtain ⟨ha,hb,hc,hd⟩ := h
  unfold review
  split
  · simp_all
  · split
    all_goals first | (split <;> simp_all) | simp_all

def tests (r : Rule) : List Finding :=
  let e : Evidence := ⟨true,fun _ => .yes,fun _ => .yes,.no,fun _ => .yes,fun _ _ => .yes⟩
  [review r e, review r {e with sameEvent := false},
   review r {e with applies := fun _ => .no}, review r {e with applies := fun _ => .unknown},
   review r {e with party := fun _ => .no}, review r {e with party := fun _ => .unknown},
   review r {e with exempt := .yes}, review r {e with exempt := .unknown},
   review r {e with performance := fun _ => .no}, review r {e with performance := fun _ => .unknown},
   review r {e with manner := fun _ _ => .no}, review r {e with manner := fun _ _ => .unknown}]

end LocalLaw.ScopedActs
