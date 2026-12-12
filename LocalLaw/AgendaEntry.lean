import LocalLaw.Conditional

namespace LocalLaw.AgendaEntry
open LocalLaw.Conditional (Fact)

inductive Forum where
  | congress | standing | contextual
  deriving DecidableEq

inductive Item where
  | motion | regulation | localRegulation | draft | localDraft
  deriving DecidableEq

structure Rule where
  meeting : String
  forum : Forum
  item : Item
  beforeVote : Bool
  procedure : String

inductive Stage where
  | proposed | listedBeforeVote | submittedForVote | unknown
  deriving DecidableEq

/-- 只核对所选程序的议程入口，时点取原文所述行为发生时。
    必须核实同次会议及同一议题，议案类别按条文用语提供。
    未指明会议机构时按上下文确认，不能替换成任意会议。 -/
structure Record where
  sameMeeting : String → Fact
  forum : Forum
  item : Item
  sameProposal : Fact
  stage : Stage

abbrev Evidence := Rule → Record

inductive Result where
  | differentMeeting | differentItem | pending | notListed | tooLate | entryMet
  deriving DecidableEq

def gate : Bool → Stage → Result
  | _, .unknown => .pending
  | _, .proposed => .notListed
  | true, .submittedForVote => .tooLate
  | _, _ => .entryMet

def review (r : Rule) (e : Evidence) : Result :=
  let x := e r
  if x.forum ≠ r.forum then .differentMeeting
  else if x.item ≠ r.item then .differentItem
  else match x.sameMeeting r.meeting, x.sameProposal with
    | .no, _ => .differentMeeting
    | .yes, .no => .differentItem
    | .yes, .yes => gate r.beforeVote x.stage
    | _, _ => .pending

def eligibleStage (r : Rule) (s : Stage) : Prop :=
  s = .listedBeforeVote ∨ (r.beforeVote = false ∧ s = .submittedForVote)

def entryConditions (r : Rule) (e : Evidence) : Prop :=
  let x := e r
  x.forum = r.forum ∧ x.item = r.item ∧ x.sameMeeting r.meeting = .yes ∧
  x.sameProposal = .yes ∧ eligibleStage r x.stage

theorem entry_iff (r : Rule) (e : Evidence) :
    review r e = .entryMet ↔ entryConditions r e := by
  by_cases h : (e r).forum = r.forum
  · by_cases k : (e r).item = r.item
    · cases a : (e r).sameMeeting r.meeting <;> cases b : (e r).sameProposal <;>
        simp [review,entryConditions,h,k,a,b]
      cases (e r).stage <;> cases g : r.beforeVote <;> simp [gate, eligibleStage,g]
    · simp [review,entryConditions,h,k]
  · simp [review,entryConditions,h]

def tests (r : Rule) : List Result :=
  let f := fun a b c d s => review r (fun _ => ⟨fun _ => a,b,c,d,s⟩)
  let g := f .yes r.forum r.item .yes
  let y := Stage.listedBeforeVote
  [g .proposed,g y,g .submittedForVote,g .unknown,
   f .no r.forum r.item .yes y,f .unknown r.forum r.item .yes y,
   f .yes r.forum r.item .no y,f .yes r.forum r.item .unknown y,
   f .yes .congress r.item .yes y,f .yes .standing r.item .yes y,
   f .yes .contextual r.item .yes y,f .yes r.forum .motion .yes y,
   f .yes r.forum .regulation .yes y,f .yes r.forum .localRegulation .yes y,
   f .yes r.forum .draft .yes y,f .yes r.forum .localDraft .yes y]
end LocalLaw.AgendaEntry
