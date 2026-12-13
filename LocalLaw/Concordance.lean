import LocalLaw.Conditional

namespace LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

inductive Mode where
  | duty | ban | choice | right

structure Rule where
  preamble : String
  mode : Mode
  conduct : String

/-- 先按规范词前的完整文字核准主体和情境，另查适用例外。正反记录都须指向同一版本、
同一主体、同一事项。反向记录指明确证实未发生的材料，不能从缺少正向记录推断。 -/
structure Evidence where
  scope : String → Fact
  exceptionApplies : Fact
  sameMatter : Fact
  confirms : String → Fact
  refutes : String → Fact

inductive Result where
  | pending | outside | excepted | unrelated | conflict | noEvidence
  | performed | omitted | forbiddenSeen | forbiddenAbsent
  | optionUsed | optionUnused | rightExercised | rightUnused
  deriving DecidableEq

def present : Mode → Result
  | .duty => .performed
  | .ban => .forbiddenSeen
  | .choice => .optionUsed
  | .right => .rightExercised

def absent : Mode → Result
  | .duty => .omitted
  | .ban => .forbiddenAbsent
  | .choice => .optionUnused
  | .right => .rightUnused

def combine (m : Mode) : Fact → Fact → Result
  | .yes, .yes => .conflict
  | .yes, .no => present m
  | .no, .yes => absent m
  | .no, .no => .noEvidence
  | _, _ => .pending

def eligible (r : Rule) (e : Evidence) : Prop :=
  e.scope r.preamble = .yes ∧ e.exceptionApplies = .no ∧ e.sameMatter = .yes

def review (r : Rule) (e : Evidence) : Result :=
  match e.scope r.preamble, e.exceptionApplies, e.sameMatter with
  | .no, _, _ => .outside
  | .yes, .yes, _ => .excepted
  | .yes, .no, .no => .unrelated
  | .yes, .no, .yes => combine r.mode (e.confirms r.conduct) (e.refutes r.conduct)
  | _, _, _ => .pending

theorem outcomes (r : Rule) (e : Evidence) :
    (review r e = present r.mode ↔ eligible r e ∧
      e.confirms r.conduct = .yes ∧ e.refutes r.conduct = .no) ∧
    (review r e = absent r.mode ↔ eligible r e ∧
      e.confirms r.conduct = .no ∧ e.refutes r.conduct = .yes) ∧
    (review r e = .conflict ↔ eligible r e ∧
      e.confirms r.conduct = .yes ∧ e.refutes r.conduct = .yes) := by
  unfold eligible review
  cases e.scope r.preamble <;> cases e.exceptionApplies <;> cases e.sameMatter <;>
    cases r.mode <;> simp [present, absent]
  all_goals cases e.confirms r.conduct <;> cases e.refutes r.conduct <;> decide

def tests (r : Rule) : List Result :=
  let run := fun s x l a b => review r ⟨fun _ => s, x, l, fun _ => a, fun _ => b⟩
  let pair := run .yes .no .yes
  [run .no .no .yes .yes .no, run .unknown .no .yes .yes .no,
   run .yes .yes .yes .yes .no, run .yes .unknown .yes .yes .no,
   run .yes .no .no .yes .no, run .yes .no .unknown .yes .no,
   pair .yes .yes, pair .yes .no, pair .yes .unknown,
   pair .no .yes, pair .no .no, pair .no .unknown,
   pair .unknown .yes, pair .unknown .no, pair .unknown .unknown]

end LocalLaw.Concordance
