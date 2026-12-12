import LocalLaw.Conditional

namespace LocalLaw.ActionRecords
open LocalLaw.Conditional (Fact)

inductive Action where
  | actMake | actPrepare | actBuildAndImprove | actBuild | actStrengthen | actImprove
  | actSetUp | actCreate | actCarryOut | actFulfill | actImplement | actExecute
  | actApply | actOrganizeExecution | actOrganizeWork | actPublish | actDisclose | actIssue
  | actPost | actDeclare | actReportTo | actSubmit | actAccept | actExamine
  | actCheck | actDeliberate | actApprove | actAuthorize | actVote | actFile
  | actRegister | actOversee | actInspect | actEvaluate | actAssess | actRecord
  | actSave | actKeep | actTransfer | actArchive | actNotify | actInform
  | actAnswer | actProvide | actDistribute | actGrant | actHear | actSeek
  | actReport | actInvestigate | actHandle | actRender | actSign | actSupply
  | actPay | actAttend | actReceive | actRequest | actProcess | actConvene
  | actPublishAndApply | actSignOff | actPropose | actArrange | actSpecify | actDemarcate
  | actInvite | actEquip | actApplyFor | actOrganize | actSubmitApproval | actPostAndPublish
  | actRemit | actTake | actObserve | actFollow | actAssist | actUndergo
  | actComplete
  deriving DecidableEq

structure Rule where
  context : String
  optional : Bool
  action : Action
  subjectMatter : String

/-- 单份记录已按原文核实并归类。事项用原文短语整体表示，
    “建立健全”等复合动作需要完整取证。没有可靠结论时不把空白当作否定。
    记录标识的案件、主体、适用条件、期间和例外由外部核实。 -/
structure Entry where
  caseId : Nat
  actorId : Nat
  action : Action
  subjectMatter : String

structure Record where
  applicable : Fact
  exhaustive : Fact
  caseId : Nat
  actorId : Nat
  entries : List Entry

abbrev Evidence := Rule → Record

inductive Finding where
  | matched | noRecord | unused | outside | pending
  deriving DecidableEq

def sameEntry (r : Rule) (x : Record) (a : Entry) : Bool :=
  decide (a.caseId = x.caseId ∧ a.actorId = x.actorId ∧
          a.action = r.action ∧ a.subjectMatter = r.subjectMatter)

def review (r : Rule) (e : Evidence) : Finding :=
  let x := e r
  match x.applicable with
  | .no => .outside
  | .unknown => .pending
  | .yes =>
    if x.entries.any (sameEntry r x) then .matched
    else if x.exhaustive = .yes then (if r.optional then .unused else .noRecord)
    else .pending

def backed (r : Rule) (e : Evidence) : Prop :=
  (e r).applicable = .yes ∧ ∃ a ∈ (e r).entries,
    a.caseId = (e r).caseId ∧ a.actorId = (e r).actorId ∧
      a.action = r.action ∧ a.subjectMatter = r.subjectMatter

theorem matched_iff (r : Rule) (e : Evidence) :
    review r e = .matched ↔ backed r e := by
  cases a : (e r).applicable <;> cases b : (e r).exhaustive <;> cases c : r.optional <;>
    simp [review,backed,a,b,c,List.any_eq_true,sameEntry]

def tests (r : Rule) : List Finding :=
  let ok : Entry := ⟨20,8,r.action,r.subjectMatter⟩
  let wrongActor := {ok with actorId := 7}
  let wrongCase := {ok with caseId := 19}
  let wrongObject := {ok with subjectMatter := ""}
  let f := fun a b rows => review r (fun _ => ⟨a,b,20,8,rows⟩)
  let g := f .yes .yes
  let stage := fun k => g [{ok with action := k}]
  [g [ok],g [],g [wrongActor],g [wrongCase],g [wrongObject],
   g [wrongActor,wrongCase,wrongObject],g [wrongCase,ok],f .yes .unknown [],
   f .yes .no [wrongObject],f .yes .unknown [ok],f .no .yes [ok],f .unknown .yes [ok],
   stage .actMake,stage .actSubmit,stage .actApprove,stage .actPublish,stage .actImplement]

end LocalLaw.ActionRecords
