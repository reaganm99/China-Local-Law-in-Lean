import Std

/- 《西双版纳傣族自治州人民代表大会及其常务委员会立法条例》
西双版纳傣族自治州人民代表大会 · 索引公布日 2025-03-31，施行日 2025-03-31
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c3dc1d37370
-/

namespace LocalLaw.«云南省».«西双版纳傣族自治州».«西双版纳傣族自治州人民代表大会及其常务委员会立法条例»

/- 原文
第二条　自治州地方性法规、自治条例和单行条例（以下统称法规）的制定、修改和废止，适用本条例。
-/

/- 条例适用范围。对所列三类州法规的制定、修改和废止适用本条例 -/
inductive LegislativeInstrument where
  | localRegulation | autonomousRegulation | separateRegulation | other
inductive LegislativeAction where
  | enact | amend | repeal | other

def legislationCovered : LegislativeInstrument → LegislativeAction → Bool
  | .other, _ | _, .other => false
  | _, _ => true

theorem amendingAutonomousRegulationIsCovered :
    legislationCovered .autonomousRegulation .amend = true := rfl

example : legislationCovered .separateRegulation .repeal = true := by decide
example : legislationCovered .localRegulation .other = false := by decide

/- 原文
第八条　自治州人民代表大会专门委员会、常务委员会工作委员会依法行使审议、研究法规案的职权。
-/

/- 法规案审议研究职权。自治州人大专门委员会和常委会工作委员会均依法行使该项职权 -/
inductive BillCommittee where
  | congressSpecial | standingWorking | other
inductive BillReviewAction where
  | deliberate | study | approve

def committeeBillPower : BillCommittee → BillReviewAction → Bool
  | .other, _ | _, .approve => false
  | _, _ => true

theorem workingCommitteeMayStudyBill :
    committeeBillPower .standingWorking .study = true := rfl

example : committeeBillPower .congressSpecial .deliberate = true := by decide
example : committeeBillPower .standingWorking .approve = false := by decide

/- 原文
第九条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排，未列入年度立法计划的法规项目，一般不列入常务委员会会议议程。
-/

/- 会议议程的一般规则。年度计划决定法规项目是否满足一般列入常委会会议议程的计划条件 -/
def meetsOrdinaryAgendaCondition (listedInAnnualPlan : Bool) (isRegulationProject : Bool) : Bool :=
  isRegulationProject && listedInAnnualPlan

theorem unplannedFailsOrdinaryAgendaCondition (p : Bool) : meetsOrdinaryAgendaCondition false p = false := by
  simp [meetsOrdinaryAgendaCondition]

example : meetsOrdinaryAgendaCondition true true = true := by decide
example : meetsOrdinaryAgendaCondition false true = false := by decide

/- 原文
第三十条　常务委员会会议审议地方性法规案时，会议工作人员应当全面、准确地记录分组会议审议的意见，由常务委员会办事机构分送法制委员会、法制工作委员会及其他有关委员会。
-/

/- 分组审议意见记录与分送。记录要求全面和准确，办事机构分送法制委员会、法工委和其他有关委员会 -/
def groupReviewDocumented (complete accurate toLegalCommittee toWorkingCommittee toOtherRelevant : Bool) : Bool :=
  complete && accurate && toLegalCommittee && toWorkingCommittee && toOtherRelevant

theorem omittingWorkingCommitteeIsIncomplete (c a l o : Bool) : groupReviewDocumented c a l false o = false := by
  simp [groupReviewDocumented]

example : groupReviewDocumented true true true true true = true := by decide
example : groupReviewDocumented true true true false true = false := by decide

/- 原文
第三十六条　法制委员会、法制工作委员会对地方性法规案的政治性、合法性、科学性、规范性，以及针对性、适用性、可操作性等进行统一审议和研究。
-/

/- 统一审议和研究。法制委员会与法制工作委员会统一审议研究，范围包括七项列举要求 -/
def coversEnumeratedReview (political legal scientific standardized targeted applicable operable : Bool) : Bool :=
  political && legal && scientific && standardized && targeted && applicable && operable

theorem reviewWithoutLegalityIsIncomplete (p s n t a o : Bool) : coversEnumeratedReview p false s n t a o = false := by
  simp [coversEnumeratedReview]

example : coversEnumeratedReview true true true true true true true = true := by decide
example : coversEnumeratedReview true false true true true true true = false := by decide

/- 原文
第三十九条　常务委员会会议对地方性法规案进行第三次审议或者多次审议时，由法制委员会作地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议。
-/

/- 第三次及后续审议。第三次或更多次审议由法制委员会报告修改情况，分组会议审议草案修改稿 -/
def laterReadingProcedure (reading : Nat) (report groupReview : Bool) : Bool :=
  if reading >= 3 then report && groupReview else true

theorem thirdReadingRequiresGroupReview :
    laterReadingProcedure 3 true false = false := by decide

example : laterReadingProcedure 4 true true = true := by decide
example : laterReadingProcedure 4 false true = false := by decide

/- 原文
第四十二条　报请批准的法规，省人民代表大会常务委员会审议、审查后退回修改的，由法制委员会根据省人民代表大会常务委员会提出的修改意见进行审议、修改，提出报告，经主任会议决定，由自治州人民代表大会或者常务委员会审议通过后，重新报请批准。
-/

/- 省常委会退回修改后的重新报批。法制委员会依省级修改意见审议修改并报告，经主任会议决定、州人大或州人大常委会审议通过后重新报批 -/
def resubmissionReady (reviewedAndRevised report directorDecision congressPassed standingPassed : Bool) : Bool :=
  reviewedAndRevised && report && directorDecision && (congressPassed || standingPassed)

theorem directorDecisionNeededForResubmission (r p a s : Bool) :
    resubmissionReady r p false a s = false := by simp [resubmissionReady]

example : resubmissionReady true true true false true = true := by decide
example : resubmissionReady true true true false false = false := by decide

/- 原文
第四十五条　自治州人民代表大会及其常务委员会制定的法规的解释权属于常务委员会。常务委员会对法规的解释同法规具有同等效力。
-/

/- 解释机关与效力。解释权属于州人大常委会，其依法作出的法规解释具有同等效力 -/
inductive InterpretingBody where
  | congress | standingCommittee | other

def equivalentInterpretationEffect : InterpretingBody → Bool → Bool
  | .standingCommittee, coveredRegulation => coveredRegulation
  | _, _ => false

theorem standingCommitteeInterpretationHasEqualEffect :
    equivalentInterpretationEffect .standingCommittee true = true := rfl

example : equivalentInterpretationEffect .standingCommittee true = true := by decide
example : equivalentInterpretationEffect .congress true = false := by decide

/- 原文
第五十二条　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关同级人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本自治州行政区域或者有关区域内实施。
-/

/- 区域协同立法的条件和实施范围。区域协调发展需要下，可会同同级人大及其常委会建立机制、协同制定地方性法规并在本州或有关区域实施 -/
inductive CollaborativeRegion where
  | prefecture | related | unrelated

def collaborativeImplementation (coordinationNeeded peersCollaborated : Bool)
    (region : CollaborativeRegion) : Bool :=
  coordinationNeeded && peersCollaborated &&
    (match region with
      | .prefecture | .related => true
      | .unrelated => false)

theorem relatedRegionCanImplement :
    collaborativeImplementation true true .related = true := rfl

example : collaborativeImplementation true true .prefecture = true := by decide
example : collaborativeImplementation true true .unrelated = false := by decide

/- 原文
第五十六条　本条例自公布之日起施行。
-/

/- 施行起点。原文规定公布日施行，归档公布日期为2025年3月31日 -/
def reachesPromulgationDay (date : Nat) : Bool :=
  decide (20250331 ≤ date)

theorem promulgationDayBoundary :
    reachesPromulgationDay 20250331 = true ∧ reachesPromulgationDay 20250330 = false := by decide

example : reachesPromulgationDay 20250401 = true := by decide
example : reachesPromulgationDay 20250330 = false := by decide

end LocalLaw.«云南省».«西双版纳傣族自治州».«西双版纳傣族自治州人民代表大会及其常务委员会立法条例»
