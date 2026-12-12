import LocalLaw.Standards

namespace LocalLaw.Withdrawals
open LocalLaw.Conditional (Fact)

inductive Phase where
  | early | listed | submittedToVote
  deriving DecidableEq

inductive Writing where
  | none | request | report | reasons
  deriving DecidableEq

structure Rule where
  chamber : String
  matter : String
  phase : Phase
  writing : Writing
  reasons : Bool
  approver : Option String
  recipient : Option String

/-- 分别记录同一提案、提案人、议程状态和每项手续的证据。
    early 限于已向所列会议提出、尚未列入议程的情形，listed 限于列入议程后、交付表决前。
    交付表决以后的情形与两者都不匹配。其他法定前提及例外在 applicable 中核实。 -/
structure Record where
  applicable : Fact
  proposer : Fact
  phase : Option Phase
  requested : Fact
  written : Writing → Fact
  explained : Fact
  agreed : String → Fact
  reported : String → Fact

abbrev Evidence := Rule → Record

def timing (r : Rule) (x : Record) : Fact :=
  match x.phase with
  | none => .unknown
  | some p => if p == r.phase then .yes else .no

def steps (r : Rule) (x : Record) : List Fact :=
  [x.requested] ++
  (if r.writing == .none then [] else [x.written r.writing]) ++
  (if r.reasons then [x.explained] else []) ++
  r.approver.toList.map x.agreed ++ r.recipient.toList.map x.reported

inductive Result where
  | outside | pending | wrongProposer | wrongPhase | missingStep
  | rightExercised | terminationSteps
  deriving DecidableEq

def result (p : Phase) : Result :=
  match p with
  | .early => .rightExercised
  | .listed => .terminationSteps
  | .submittedToVote => .wrongPhase

def assess : Fact → Fact → Fact → Standards.Result → Phase → Result
  | .no, _, _, _, _ => .outside
  | .yes, .no, _, _, _ => .wrongProposer
  | .yes, .yes, .no, _, _ => .wrongPhase
  | .yes, .yes, .yes, .unmet, _ => .missingStep
  | .yes, .yes, .yes, .met, p => result p
  | _, _, _, _, _ => .pending

def review (r : Rule) (e : Evidence) : Result :=
  let x := e r
  assess x.applicable x.proposer (timing r x) (Standards.assess (steps r x)) r.phase

def gap (r : Rule) (e : Evidence) : Prop :=
  let x := e r
  x.applicable = .yes ∧ x.proposer = .yes ∧ timing r x = .yes ∧
    (x.requested = .no ∨ (r.writing ≠ .none ∧ x.written r.writing = .no) ∨
     (r.reasons = true ∧ x.explained = .no) ∨
     (∃ a ∈ r.approver.toList, x.agreed a = .no) ∨
     (∃ b ∈ r.recipient.toList, x.reported b = .no))

theorem missing_iff (r : Rule) (x : Record) :
    Standards.assess (steps r x) = .unmet ↔
    (x.requested = .no ∨ (r.writing ≠ .none ∧ x.written r.writing = .no) ∨
     (r.reasons = true ∧ x.explained = .no) ∨
     (∃ a ∈ r.approver.toList, x.agreed a = .no) ∨
     (∃ b ∈ r.recipient.toList, x.reported b = .no)) := by
  by_cases w : r.writing = .none <;> cases h : r.reasons <;>
    simp [Standards.negative, steps, w, h, List.mem_map, eq_comm (a := Fact.no)]

theorem assess_iff (s a t : Fact) (v : Standards.Result) (p : Phase) :
    assess s a t v p = .missingStep ↔ s = .yes ∧ a = .yes ∧ t = .yes ∧ v = .unmet := by
  cases s <;> cases a <;> cases t <;> cases v <;> simp [assess]
  cases p <;> decide

theorem gap_iff (r : Rule) (e : Evidence) : review r e = .missingStep ↔ gap r e := by
  simp only [review, assess_iff, missing_iff, gap]

def tests (r : Rule) : List Result :=
  let f := fun t p a w b c d => review r (fun _ =>
    ⟨.yes,p,t,a,fun _ => w,b,fun _ => c,fun _ => d⟩)
  let ok := fun t => f t .yes .yes .yes .yes .yes .yes
  let cur := some r.phase
  [ok (some .early), ok (some .listed), ok (some .submittedToVote), ok none,
   f cur .no .yes .yes .yes .yes .yes, f cur .yes .no .yes .yes .yes .yes,
   f cur .yes .yes .no .yes .yes .yes, f cur .yes .yes .yes .no .yes .yes,
   f cur .yes .yes .yes .yes .no .yes, f cur .yes .yes .yes .yes .yes .no,
   f cur .yes .unknown .yes .yes .yes .yes,
   review r (fun _ => ⟨.no,.yes,cur,.yes,fun _ => .yes,.yes,fun _ => .yes,fun _ => .yes⟩)]

example : timing ⟨"大会", "议案", .listed, .none, true, some "主席团", some "大会"⟩
    ⟨.yes, .yes, some .submittedToVote, .yes, fun _ => .yes, .yes,
     fun _ => .yes, fun _ => .yes⟩ = .no := rfl
end LocalLaw.Withdrawals
