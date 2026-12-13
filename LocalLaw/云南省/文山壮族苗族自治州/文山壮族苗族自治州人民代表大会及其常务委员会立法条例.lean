import Std

/- 《文山壮族苗族自治州人民代表大会及其常务委员会立法条例》
文山壮族苗族自治州人民代表大会 · 索引公布日 2025-03-28，施行日 2025-03-28
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b2b85066610
-/

namespace LocalLaw.«云南省».«文山壮族苗族自治州».«文山壮族苗族自治州人民代表大会及其常务委员会立法条例»

/- 原文
第二条　自治州地方性法规、自治条例和单行条例（以下统称法规）的制定、修改和废止，适用本条例。
-/

/- 适用范围。自治州三类法规的制定、修改、废止适用本条例 -/
inductive LegislativeInstrument
  | localRegulation | autonomyRegulation | singleRegulation | other
  deriving DecidableEq

inductive LegislativeAction
  | enact | amend | repeal | interpret
  deriving DecidableEq

def appliesToRegulationWork (instrument : LegislativeInstrument) (action : LegislativeAction) : Bool :=
  (instrument != .other) && (action != .interpret)

theorem singleRegulationRepealCovered :
    appliesToRegulationWork .singleRegulation .repeal = true := by decide

example : appliesToRegulationWork .autonomyRegulation .amend = true := by decide
example : appliesToRegulationWork .other .enact = false := by decide

/- 原文
第八条　自治州人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）依法行使审议、研究法规案的职权。
自治州地方性法规相关立法工作由自治州人民代表大会法制委员会（以下简称法制委员会）、常务委员会法制工作委员会（以下简称法制工作委员会）负责，自治条例、单行条例相关立法工作由自治州人民代表大会民族外事侨务委员会（以下简称民族外事侨务委员会）负责。
-/

/- 审议研究职权与立法分工。有关委员会依法行使审议研究职权，立法工作按法规类别分工 -/
inductive Committee
  | legalAffairsCommittee | legalWorkCommittee | ethnicForeignOverseasCommittee
  deriving DecidableEq

def mayReviewOrStudyProposal (prefectureCongressSpecialCommittee standingCommitteeWorkCommittee : Bool) : Bool :=
  prefectureCongressSpecialCommittee || standingCommitteeWorkCommittee

def assignedLegislativeWork : LegislativeInstrument → List Committee
  | .localRegulation => [.legalAffairsCommittee, .legalWorkCommittee]
  | .autonomyRegulation | .singleRegulation => [.ethnicForeignOverseasCommittee]
  | .other => []

theorem autonomyAndSingleAssignedToEthnicCommittee :
    assignedLegislativeWork .autonomyRegulation = [.ethnicForeignOverseasCommittee] ∧
    assignedLegislativeWork .singleRegulation = [.ethnicForeignOverseasCommittee] := by decide

example : assignedLegislativeWork .localRegulation = [.legalAffairsCommittee, .legalWorkCommittee] := by decide
example : Committee.ethnicForeignOverseasCommittee ∉ assignedLegislativeWork .localRegulation := by decide
example : mayReviewOrStudyProposal false true = true := by decide
example : mayReviewOrStudyProposal false false = false := by decide

/- 原文
第九条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排，未列入年度立法计划的法规项目，一般不列入常务委员会会议议程。
-/

/- 立法统筹与议程默认规则。常委会通过立法规划和年度立法计划等形式统筹立法，未入年度计划的项目通常不列入会议议程 -/
inductive CoordinationForm
  | legislativeProgram | annualLegislativePlan
  deriving DecidableEq

def specifiedCoordinationForms : List CoordinationForm :=
  [.legislativeProgram, .annualLegislativePlan]

def ordinaryAgendaOmission (includedInAnnualPlan exceptionalCase : Bool) : Bool :=
  !includedInAnnualPlan && !exceptionalCase

theorem unplannedProjectNormallyOmitted :
    ordinaryAgendaOmission false false = true := by decide

example : CoordinationForm.annualLegislativePlan ∈ specifiedCoordinationForms := by decide
example : ordinaryAgendaOmission true false = false := by decide
example : ordinaryAgendaOmission false true = false := by decide

/- 原文
第三十条　常务委员会会议审议地方性法规案时，会议工作人员应当全面、准确地记录分组会议审议的意见，由常务委员会工作机构整理后，形成简报，发送常务委员会会议并分送法制委员会、法制工作委员会及其他有关委员会。
-/

/- 分组审议简报。工作人员全面准确记录，常委会工作机构整理成简报，发送会议并分送所列委员会 -/
structure ReviewBriefing where
  recordedCompletelyByMeetingStaff : Bool
  recordedAccuratelyByMeetingStaff : Bool
  compiledByStandingCommitteeOffice : Bool
  sentToStandingCommitteeMeeting : Bool
  copiedToLegalAffairsCommittee : Bool
  copiedToLegalWorkCommittee : Bool
  copiedToOtherRelevantCommittees : Bool

def briefingMeetsArticle30 (reviewingLocalBill : Bool) (briefing : ReviewBriefing) : Bool :=
  !reviewingLocalBill ||
    (briefing.recordedCompletelyByMeetingStaff && briefing.recordedAccuratelyByMeetingStaff &&
      briefing.compiledByStandingCommitteeOffice && briefing.sentToStandingCommitteeMeeting &&
      briefing.copiedToLegalAffairsCommittee && briefing.copiedToLegalWorkCommittee &&
      briefing.copiedToOtherRelevantCommittees)

theorem legalWorkCommitteeRequiredForBriefing (briefing : ReviewBriefing)
    (omitted : briefing.copiedToLegalWorkCommittee = false) :
    briefingMeetsArticle30 true briefing = false := by
  simp [briefingMeetsArticle30, omitted]

example : briefingMeetsArticle30 true ⟨true, true, true, true, true, true, true⟩ = true := by decide
example : briefingMeetsArticle30 true ⟨true, true, false, true, true, true, true⟩ = false := by decide

/- 原文
第三十九条　常务委员会会议对地方性法规案进行第三次审议或者多次审议时，由法制委员会作法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议。
-/

/- 第三次及以后审议。第三次或以后审议地方性法规案时，法制委员会作修改情况报告，分组审议地方性法规草案修改稿 -/
def laterReviewMeetsArticle39
    (localBill : Bool) (reviewNumber : Nat)
    (legalCommitteeReportsAmendments groupsReviewRevisedDraft : Bool) : Bool :=
  !(localBill && decide (3 ≤ reviewNumber)) ||
    (legalCommitteeReportsAmendments && groupsReviewRevisedDraft)

theorem thirdReviewRequiresBothSteps (report groupReview : Bool) :
    laterReviewMeetsArticle39 true 3 report groupReview = (report && groupReview) := rfl

example : laterReviewMeetsArticle39 true 4 true true = true := by decide
example : laterReviewMeetsArticle39 true 3 true false = false := by decide

/- 原文
第四十二条　报请批准的法规，省人民代表大会常务委员会审议、审查后退回修改的，由法制委员会、民族外事侨务委员会或者有关委员会根据省人民代表大会常务委员会提出的修改意见进行审议、修改，提出报告，经主任会议决定，由自治州人民代表大会或者常务委员会审议通过后，重新报请批准。
-/

/- 退回修改及重新报批。省人大常委会退回修改后，由指定委员会依意见审议修改并报告，经主任会议决定，州人大或常委会审议通过后重新报批 -/
inductive RevisionCommittee
  | legalAffairs | ethnicForeignOverseas | otherRelevant | other
  deriving DecidableEq

inductive PrefectureAdoptingBody
  | congress | standingCommittee | other
  deriving DecidableEq

structure ReturnedRegulationRoute where
  committee : RevisionCommittee
  adopter : PrefectureAdoptingBody
  followedProvincialComments : Bool
  reviewAndRevision : Nat
  report : Nat
  directorsDecision : Nat
  prefectureAdoption : Nat
  resubmission : Nat

def returnedRegulationRoute (route : ReturnedRegulationRoute) : Prop :=
  route.committee ≠ .other ∧ route.adopter ≠ .other ∧
  route.followedProvincialComments = true ∧ route.reviewAndRevision < route.report ∧
  route.report < route.directorsDecision ∧ route.directorsDecision < route.prefectureAdoption ∧
  route.prefectureAdoption < route.resubmission

theorem approvalPrecedesResubmission (route : ReturnedRegulationRoute)
    (valid : returnedRegulationRoute route) :
    route.directorsDecision < route.prefectureAdoption ∧
    route.prefectureAdoption < route.resubmission :=
  valid.2.2.2.2.2

example : returnedRegulationRoute ⟨.legalAffairs, .congress, true, 1, 2, 3, 4, 5⟩ := by
  unfold returnedRegulationRoute
  decide

example : ¬ returnedRegulationRoute ⟨.otherRelevant, .standingCommittee, true, 1, 2, 3, 5, 4⟩ := by
  unfold returnedRegulationRoute
  decide

/- 原文
第四十五条　自治州人民代表大会及其常务委员会通过法规的解释权属于常务委员会。常务委员会对法规的解释同法规具有同等效力。
-/

/- 法规解释权及效力。州人大及其常委会通过的法规由常委会解释，常委会的解释同法规具有同等效力 -/
def sameEffectAsRegulation (adopter interpreter : PrefectureAdoptingBody) : Bool :=
  (adopter != .other) && (interpreter == .standingCommittee)

theorem standingCommitteeInterpretationOfCongressRegulationHasEqualEffect :
    sameEffectAsRegulation .congress .standingCommittee = true := by decide

example : sameEffectAsRegulation .standingCommittee .standingCommittee = true := by decide
example : sameEffectAsRegulation .standingCommittee .congress = false := by decide

/- 原文
第五十二条　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本州行政区域或者有关区域内实施。
-/

/- 区域协同立法。州人大及其常委会可根据区域协调发展需要，会同有关设区的市或自治州相应机关建立机制，协同制定地方性法规并在规定区域实施 -/
inductive RegionalPartner
  | relevantDistrictedCityCongressOrStandingCommittee
  | relevantAutonomousPrefectureCongressOrStandingCommittee
  | other
  deriving DecidableEq

inductive RegionalImplementation
  | thisPrefecture | relevantRegion | other
  deriving DecidableEq

def mayUseRegionalLegislativeMechanism (actor : PrefectureAdoptingBody)
    (regionalDevelopmentNeed : Bool) (partner : RegionalPartner)
    (instrument : LegislativeInstrument) (implementation : RegionalImplementation) : Bool :=
  (actor != .other) && regionalDevelopmentNeed && (partner != .other) &&
    (instrument == .localRegulation) && (implementation != .other)

theorem eligibleRegionalCollaborationPermitted :
    mayUseRegionalLegislativeMechanism .congress true
      .relevantDistrictedCityCongressOrStandingCommittee .localRegulation .relevantRegion = true := by
  decide

example : mayUseRegionalLegislativeMechanism .standingCommittee true
    .relevantAutonomousPrefectureCongressOrStandingCommittee .localRegulation .thisPrefecture = true := by decide
example : mayUseRegionalLegislativeMechanism .congress false
    .relevantDistrictedCityCongressOrStandingCommittee .localRegulation .relevantRegion = false := by decide

/- 原文
第五十六条　本条例自公布之日起施行。
-/

/- 施行日期。档案公布日为2025年3月28日，条例自该日起施行 -/
def commencementDate : Nat := 20250328

def onOrAfterCommencement (dateYYYYMMDD : Nat) : Bool :=
  decide (commencementDate ≤ dateYYYYMMDD)

theorem publicationDateStartsCommencement :
    onOrAfterCommencement 20250328 = true ∧ onOrAfterCommencement 20250327 = false := by
  decide

example : onOrAfterCommencement 20250328 = true := by decide
example : onOrAfterCommencement 20250327 = false := by decide

end LocalLaw.«云南省».«文山壮族苗族自治州».«文山壮族苗族自治州人民代表大会及其常务委员会立法条例»
