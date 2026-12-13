import Std

/- 《怒江傈僳族自治州人民代表大会及其常务委员会立法条例》
怒江傈僳族自治州人民代表大会 · 索引公布日 2025-04-02，施行日 2025-04-02
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196606570240e02
-/

namespace LocalLaw.«云南省».«怒江傈僳族自治州».«怒江傈僳族自治州人民代表大会及其常务委员会立法条例»

/- 原文
第二条　自治州地方性法规、自治条例和单行条例（以下统称法规）的制定、修改和废止，适用本条例。
-/

/- 适用范围。涵盖自治州三类法规的制定、修改和废止 -/
inductive RegulationCategory where
  | localRegulation | autonomyRegulation | separateRegulation | other

inductive LegislativeAction where
  | enact | amend | repeal | interpret

def ordinanceApplies : RegulationCategory → LegislativeAction → Bool
  | .other, _ | _, .interpret => false
  | _, _ => true

theorem localRegulationRepealCovered :
    ordinanceApplies .localRegulation .repeal = true := rfl

example : ordinanceApplies .autonomyRegulation .amend = true := rfl
example : ordinanceApplies .other .enact = false := rfl

/- 原文
第八条　自治州人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）依法行使审议、研究法规案的职权。
-/

/- 有关委员会职权。自治州人大专门委员会和常委会工作委员会依法审议、研究法规案 -/
inductive BillActor where
  | congressSpecialCommittee | standingCommitteeWorkingCommittee | other

inductive BillFunction where
  | deliberate | study | approve

def committeeBillPower (actsLawfully : Bool) : BillActor → BillFunction → Bool
  | .other, _ | _, .approve => false
  | _, _ => actsLawfully

theorem specialCommitteeMayDeliberate :
    committeeBillPower true .congressSpecialCommittee .deliberate = true := rfl

example : committeeBillPower true .standingCommitteeWorkingCommittee .study = true := rfl
example : committeeBillPower true .other .deliberate = false := rfl

/- 原文
第九条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排，未列入年度立法计划的法规项目，一般不列入常务委员会会议议程。
-/

/- 会议议程一般规则。以立法规划、年度立法计划等统筹工作，未列入年度计划的项目一般不列入议程 -/
inductive AgendaRule where
  | ordinarilyOmit | noOmissionUnderAnnualPlanRule
  deriving DecidableEq

def annualPlanAgendaRule (onAnnualPlan : Bool) : AgendaRule :=
  if onAnnualPlan then .noOmissionUnderAnnualPlanRule else .ordinarilyOmit

theorem unplannedProjectNormallyOmitted :
    annualPlanAgendaRule false = .ordinarilyOmit := rfl

example : annualPlanAgendaRule false ≠ .noOmissionUnderAnnualPlanRule := by decide
example : annualPlanAgendaRule true = .noOmissionUnderAnnualPlanRule := rfl

/- 原文
第三十条　常务委员会会议审议地方性法规案时，会议工作人员应当全面、准确地记录分组会议审议的意见，由常务委员会办公室整理后，形成简报，发送常务委员会会议并分送法制和监察司法委员会、法制工作委员会及其他有关委员会。
-/

/- 审议意见记录与简报。工作人员全面准确记录分组意见，常委会办公室整理成简报并发送会议及分送相关委员会 -/
structure DeliberationBrief where
  staffRecordedCompletely : Bool
  staffRecordedAccurately : Bool
  officeCompiledBrief : Bool
  sentToMeeting : Bool
  sentToLegalAndSupervisoryJudicialCommittee : Bool
  sentToLegislativeWorkingCommittee : Bool
  sentToOtherRelevantCommittees : Bool

def briefingDutiesFulfilled (report : DeliberationBrief) : Bool :=
  report.staffRecordedCompletely && report.staffRecordedAccurately &&
  report.officeCompiledBrief && report.sentToMeeting &&
  report.sentToLegalAndSupervisoryJudicialCommittee &&
  report.sentToLegislativeWorkingCommittee && report.sentToOtherRelevantCommittees

theorem legislativeWorkingCommitteeReceivesBrief (report : DeliberationBrief)
    (fulfilled : briefingDutiesFulfilled report = true) :
    report.sentToLegislativeWorkingCommittee = true := by
  simp [briefingDutiesFulfilled, Bool.and_eq_true] at fulfilled
  exact fulfilled.1.2

example : briefingDutiesFulfilled ⟨true, true, true, true, true, true, true⟩ = true := rfl
example : briefingDutiesFulfilled ⟨true, true, true, true, true, false, true⟩ = false := rfl

/- 原文
第三十九条　常务委员会会议对地方性法规案进行第三次审议或者多次审议时，由法制和监察司法委员会作地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议。
-/

/- 第三次及其后的审议。法制和监察司法委员会报告修改情况，分组会议审议修改稿 -/
inductive LaterReadingDuties where
  | reportAndGroupDeliberation | outsideArticle
  deriving DecidableEq

def draftReadingDuties (readingNumber : Nat) : LaterReadingDuties :=
  if 3 ≤ readingNumber then .reportAndGroupDeliberation else .outsideArticle

theorem laterReadingsRequireBothSteps (readingNumber : Nat) (later : 3 ≤ readingNumber) :
    draftReadingDuties readingNumber = .reportAndGroupDeliberation := by
  simp [draftReadingDuties, later]

example : draftReadingDuties 4 = .reportAndGroupDeliberation := rfl
example : draftReadingDuties 2 = .outsideArticle := rfl

/- 原文
第四十二条　报请批准的法规，省人民代表大会常务委员会审议、审查后退回修改的，由法制和监察司法委员会或者有关委员会根据省人民代表大会常务委员会提出的修改意见进行审议、修改，提出报告，经主任会议决定，由自治州人民代表大会或者常务委员会审议通过后，重新报请批准。
-/

/- 退回后的重新报批。由法制和监察司法委员会或有关委员会依意见审议修改并报告，经主任会议决定及州人大或常委会审议通过后重新报批 -/
structure ReturnedRegulationProcedure where
  returnedByProvincialStandingCommittee : Bool
  relevantCommitteeDeliberated : Bool
  revisedInLightOfProvincialComments : Bool
  committeeReported : Bool
  directorsMeetingDecided : Bool
  congressOrStandingCommitteeAdopted : Bool

def readyToResubmit (procedure : ReturnedRegulationProcedure) : Bool :=
  procedure.returnedByProvincialStandingCommittee && procedure.relevantCommitteeDeliberated &&
  procedure.revisedInLightOfProvincialComments && procedure.committeeReported &&
  procedure.directorsMeetingDecided && procedure.congressOrStandingCommitteeAdopted

theorem resubmissionRequiresDirectorsDecision (procedure : ReturnedRegulationProcedure)
    (ready : readyToResubmit procedure = true) :
    procedure.directorsMeetingDecided = true := by
  simp [readyToResubmit, Bool.and_eq_true] at ready
  exact ready.1.2

example : readyToResubmit ⟨true, true, true, true, true, true⟩ = true := rfl
example : readyToResubmit ⟨true, true, true, true, false, true⟩ = false := rfl

/- 原文
第四十五条　自治州人民代表大会及其常务委员会制定的法规的解释权属于常务委员会。常务委员会对法规的解释同法规具有同等效力。
-/

/- 解释机关与效力。州人大常委会解释州人大及其常委会制定的法规，其解释与法规同等效力 -/
inductive RegulationInstitution where
  | prefecturalCongress | prefecturalStandingCommittee | outsideInstitution

def interpretationHasRegulationEffect : RegulationInstitution → RegulationInstitution → Bool
  | .outsideInstitution, _ => false
  | _, .prefecturalStandingCommittee => true
  | _, _ => false

theorem standingCommitteeInterpretationHasEqualEffect :
    interpretationHasRegulationEffect .prefecturalCongress .prefecturalStandingCommittee = true := rfl

example : interpretationHasRegulationEffect
    .prefecturalStandingCommittee .prefecturalStandingCommittee = true := rfl
example : interpretationHasRegulationEffect
    .prefecturalCongress .prefecturalCongress = false := rfl

/- 原文
第五十二条　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本州行政区域或者有关区域内实施。
-/

/- 区域协同立法。州人大及常委会可依区域协调发展需要，与有关设区市、自治州的同类机关建立机制、协同立法并在本州或有关区域实施 -/
inductive CoordinatingPeer where
  | relevantDistrictedCityLegislature | relevantAutonomousPrefectureLegislature | other

inductive ImplementationArea where
  | thisPrefecture | relevantRegion | unrelatedRegion

def regionalLegislationPermitted (coordinationNeeded : Bool) :
    CoordinatingPeer → ImplementationArea → Bool
  | .other, _ | _, .unrelatedRegion => false
  | _, _ => coordinationNeeded

theorem districtedCityCanParticipate :
    regionalLegislationPermitted true .relevantDistrictedCityLegislature .relevantRegion = true := rfl

example : regionalLegislationPermitted
    true .relevantAutonomousPrefectureLegislature .thisPrefecture = true := rfl
example : regionalLegislationPermitted
    false .relevantDistrictedCityLegislature .thisPrefecture = false := rfl

/- 原文
第五十七条　本条例自公布之日起施行。
-/

/- 施行日期。条例自公布之日起施行，归档索引记载公布日为2025年4月2日 -/
def regulationStartReached (dateYYYYMMDD : Nat) : Bool :=
  decide (20250402 ≤ dateYYYYMMDD)

theorem publicationDateBoundary :
    regulationStartReached 20250402 = true ∧ regulationStartReached 20250401 = false :=
  ⟨rfl, rfl⟩

example : regulationStartReached 20250403 = true := rfl
example : regulationStartReached 20250401 = false := rfl

end LocalLaw.«云南省».«怒江傈僳族自治州».«怒江傈僳族自治州人民代表大会及其常务委员会立法条例»
