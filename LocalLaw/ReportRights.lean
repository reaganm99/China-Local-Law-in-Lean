import LocalLaw.Conditional

namespace LocalLaw.ReportRights
open LocalLaw.Conditional (Fact)

inductive Holder where
  | organization | unit | individual
  deriving DecidableEq

inductive Act where
  | dissuade | advise | stop | complain | report | denounce | accuse | inform | notify
  | oversee | criticize
  deriving DecidableEq

structure Rule where
  collective : Holder
  context : String
  target : String
  first : Act
  more : List Act
  recipient : Option String

/-- 仅核实所选行为是否在本句明列的权利范围内。主体称谓以条文用语为准，
    组织与单位的身份重叠另行认定。matter 按前后文核实完整对象、适用情形和例外。
    toOffice 核对所选行为的明示渠道。与该渠道无关的其他行为不据此判断。 -/
structure Record where
  scope : Fact
  matter : Fact
  toOffice : String → Fact

abbrev Evidence := Rule → Act → Record

inductive Result where
  | outside | pending | unlistedHolder | unlistedAct | wrongChannel | listed
  deriving DecidableEq

def channel (r : Rule) (x : Record) : Fact :=
  match r.recipient with
  | none => .yes
  | some office => x.toOffice office

def assess : Fact → Fact → Fact → Result
  | .no, _, _ | .yes, .no, _ => .outside
  | .yes, .yes, .no => .wrongChannel
  | .yes, .yes, .yes => .listed
  | _, _, _ => .pending

def review (r : Rule) (e : Evidence) (h : Holder) (a : Act) : Result :=
  let x := e r a
  if h = .individual ∨ h = r.collective then
    if a ∈ r.first :: r.more then assess x.scope x.matter (channel r x)
    else .unlistedAct
  else .unlistedHolder

def covered (r : Rule) (e : Evidence) (h : Holder) (a : Act) : Prop :=
  let x := e r a
  (h = .individual ∨ h = r.collective) ∧ a ∈ r.first :: r.more ∧
    x.scope = .yes ∧ x.matter = .yes ∧ channel r x = .yes

theorem assess_iff (s t c : Fact) :
    assess s t c = .listed ↔ s = .yes ∧ t = .yes ∧ c = .yes := by
  cases s <;> cases t <;> cases c <;> decide

theorem covered_iff (r : Rule) (e : Evidence) (h : Holder) (a : Act) :
    review r e h a = .listed ↔ covered r e h a := by
  unfold review covered
  dsimp only
  split
  · split <;> simp_all [assess_iff]
  · simp_all

def tests (r : Rule) : List Result :=
  let f := fun s t c h a => review r (fun _ _ => ⟨s,t,fun _ => c⟩) h a
  let probe := f .yes .yes .yes .individual
  [f .yes .yes .yes .organization r.first, f .yes .yes .yes .unit r.first,
   probe .dissuade, probe .advise, probe .stop, probe .complain, probe .report,
   probe .denounce, probe .accuse, probe .inform, probe .notify, probe .oversee,
   probe .criticize, f .yes .yes .no .individual r.first, f .yes .no .yes .individual r.first,
   f .no .yes .yes .individual r.first, f .unknown .yes .yes .individual r.first,
   f .yes .unknown .yes .individual r.first]

example : review ⟨.unit, "任何单位和个人", "相关行为", .complain, [.report], none⟩
    (fun _ _ => ⟨.yes,.yes,fun _ => .unknown⟩) .individual .report = .listed := rfl

end LocalLaw.ReportRights
