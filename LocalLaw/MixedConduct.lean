import LocalLaw.Conditional
namespace LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

structure Rule where
  context : String
  required : String
  forbidden : String

/-- performed 提供应为行为的履行证据，occurred 提供禁止行为的发生证据。
两者都应按完整行为核对。共同适用条件与例外另核。 -/
structure Evidence where
  scope : String → Fact
  linked : Fact
  performed : String → Fact
  occurred : String → Fact

inductive Result where
  | outside | pending | unrelated | bothMet | bothFailed
  | banConflict | dutyMissing | banPending | dutyPending
  | dutyMissingBanPending | conflictDutyPending
  deriving DecidableEq

def combine : Fact → Fact → Result
  | .yes, .yes => .banConflict
  | .yes, .no => .bothMet
  | .yes, .unknown => .banPending
  | .no, .yes => .bothFailed
  | .no, .no => .dutyMissing
  | .no, .unknown => .dutyMissingBanPending
  | .unknown, .yes => .conflictDutyPending
  | .unknown, .no => .dutyPending
  | .unknown, .unknown => .pending

def review (r : Rule) (e : Evidence) : Result :=
  match e.scope r.context with
  | .no => .outside
  | .unknown => .pending
  | .yes =>
    match e.linked with
    | .no => .unrelated
    | .unknown => .pending
    | .yes => combine (e.performed r.required) (e.occurred r.forbidden)

theorem outcomes (r : Rule) (e : Evidence) :
    (review r e = .bothMet ↔
      e.scope r.context = .yes ∧ e.linked = .yes ∧
      e.performed r.required = .yes ∧ e.occurred r.forbidden = .no) ∧
    (review r e = .bothFailed ↔
      e.scope r.context = .yes ∧ e.linked = .yes ∧
      e.performed r.required = .no ∧ e.occurred r.forbidden = .yes) := by
  cases h : e.scope r.context <;> simp [review, h]
  cases e.linked <;> simp
  cases e.performed r.required <;> cases e.occurred r.forbidden <;> decide

def tests (r : Rule) : List Result :=
  let run := fun s l a b => review r ⟨fun _ => s, l, fun _ => a, fun _ => b⟩
  let pair := run .yes .yes
  [run .no .yes .yes .no, run .unknown .yes .yes .no,
   run .yes .no .yes .no, run .yes .unknown .yes .no,
   pair .yes .yes, pair .yes .no, pair .yes .unknown,
   pair .no .yes, pair .no .no, pair .no .unknown,
   pair .unknown .yes, pair .unknown .no, pair .unknown .unknown]

end LocalLaw.MixedConduct
