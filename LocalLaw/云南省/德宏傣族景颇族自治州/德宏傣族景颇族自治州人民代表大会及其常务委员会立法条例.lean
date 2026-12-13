import Std

/- 《德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例》
德宏傣族景颇族自治州人民代表大会 · 索引公布日 2025-03-31，施行日 2025-03-31
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196602a760f0a42
-/

namespace LocalLaw.«云南省».«德宏傣族景颇族自治州».«德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例»

/- 原文
第二条　自治州地方性法规、自治条例和单行条例（以下统称法规）的制定、修改和废止，适用本条例。
-/

/- 适用范围。自治州三类法规的制定、修改和废止均适用本条例 -/
inductive LegislationKind where
  | localRegulation | autonomyRegulation | singleRegulation | other

inductive LegislationAction where
  | enact | amend | repeal | other

def legislationInScope (prefectural : Bool) (kind : LegislationKind)
    (action : LegislationAction) : Bool :=
  prefectural && (match kind with
    | .localRegulation | .autonomyRegulation | .singleRegulation => true
    | .other => false) && (match action with
    | .enact | .amend | .repeal => true
    | .other => false)

theorem repealOfSingleRegulationCovered :
    legislationInScope true .singleRegulation .repeal = true := rfl

example : legislationInScope true .autonomyRegulation .amend = true := rfl
example : legislationInScope false .singleRegulation .enact = false := rfl

/- 原文
第八条　自治州人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）依法行使审议、研究法规案的职权。
-/

/- 有关委员会的职权。人大专门委员会与常委会工作委员会依法审议、研究法规案 -/
inductive CommitteeKind where
  | assemblySpecial | standingWorking | other

inductive BillFunction where
  | deliberate | research | approve

def billFunctionAuthorized (kind : CommitteeKind) (action : BillFunction)
    (lawful : Bool) : Bool :=
  match kind, action with
  | .assemblySpecial, .deliberate | .assemblySpecial, .research
  | .standingWorking, .deliberate | .standingWorking, .research => lawful
  | _, _ => false

theorem bothCommitteesMayDeliberate :
    billFunctionAuthorized .assemblySpecial .deliberate true = true ∧
    billFunctionAuthorized .standingWorking .deliberate true = true := by decide

example : billFunctionAuthorized .standingWorking .research true = true := rfl
example : billFunctionAuthorized .assemblySpecial .approve true = false := rfl

/- 原文
第三十一条　常务委员会会议审议地方性法规案时，会议工作人员应当全面、准确地记录会议审议的意见，由常务委员会工作机构整理后，形成简报，发送常务委员会会议并分送法制和监察司法委员会、法制工作委员会及其他有关委员会。
-/

/- 审议意见记录与简报分送。会议工作人员全面准确记录意见，工作机构整理成简报并向条文所列会议和委员会发送 -/
structure DeliberationBrief where
  completeStaffRecord : Bool
  accurateStaffRecord : Bool
  briefPreparedByWorkingBody : Bool
  sentToStandingMeeting : Bool
  sentToLegalAndSupervisoryJudicialCommittee : Bool
  sentToLegislativeAffairsWorkingCommittee : Bool
  sentToOtherRelevantCommittees : Bool

def satisfiesBriefDuty (standingMeetingReviewsLocalBill : Bool) (brief : DeliberationBrief) : Bool :=
  !standingMeetingReviewsLocalBill ||
    (brief.completeStaffRecord && brief.accurateStaffRecord &&
     brief.briefPreparedByWorkingBody && brief.sentToStandingMeeting &&
     brief.sentToLegalAndSupervisoryJudicialCommittee &&
     brief.sentToLegislativeAffairsWorkingCommittee && brief.sentToOtherRelevantCommittees)

theorem missedRelevantCommitteesFail (brief : DeliberationBrief)
    (missed : brief.sentToOtherRelevantCommittees = false) :
    satisfiesBriefDuty true brief = false := by
  simp [satisfiesBriefDuty, missed]

example : satisfiesBriefDuty true ⟨true, true, true, true, true, true, true⟩ = true := rfl
example : satisfiesBriefDuty true ⟨true, false, true, true, true, true, true⟩ = false := rfl

/- 原文
第四十条　常务委员会会议对地方性法规案进行第三次审议或者多次审议时，由法制和监察司法委员会作地方性法规草案修改情况的报告，由常务委员会会议对地方性法规草案修改稿进行审议。
-/

/- 第三次及以后审议。常委会第三次或以后审议地方性法规案时，法制和监察司法委员会作修改情况报告，常委会会议审议修改稿 -/
def satisfiesLaterReading (standingReviewsLocalBill : Bool) (reading : Nat)
    (revisionReportByLegalAndSupervisoryJudicialCommittee reviewedRevisedDraft : Bool) : Bool :=
  !(standingReviewsLocalBill && decide (3 ≤ reading)) ||
    (revisionReportByLegalAndSupervisoryJudicialCommittee && reviewedRevisedDraft)

theorem thirdReadingRequiresReport (reviewed : Bool) :
    satisfiesLaterReading true 3 false reviewed = false := rfl

example : satisfiesLaterReading true 4 true true = true := rfl
example : satisfiesLaterReading true 4 true false = false := rfl

/- 原文
第四十四条　报请批准的法规，省人民代表大会常务委员会审议、审查后退回修改的，由法制和监察司法委员会或者有关委员会根据省人民代表大会常务委员会提出的修改意见进行审议、修改，提出报告，经主任会议决定，由自治州人民代表大会或者常务委员会审议通过后，重新报请批准。
-/

/- 退回修改后重新报批。省常委会退回修改的法规，经指定委员会依意见审议修改并报告、主任会议决定和州级机关审议通过后重新报批 -/
structure ReturnedBillProcedure where
  revisedByLegalAndSupervisoryJudicialCommittee : Bool
  revisedByOtherRelevantCommittee : Bool
  followedProvincialComments : Bool
  revisionReportSubmitted : Bool
  chairMeetingDecided : Bool
  passedByPrefecturalAssembly : Bool
  passedByPrefecturalStandingCommittee : Bool

def readyToResubmit (returnedAfterProvincialReview : Bool) (steps : ReturnedBillProcedure) : Bool :=
  returnedAfterProvincialReview &&
    (steps.revisedByLegalAndSupervisoryJudicialCommittee || steps.revisedByOtherRelevantCommittee) &&
    steps.followedProvincialComments && steps.revisionReportSubmitted && steps.chairMeetingDecided &&
    (steps.passedByPrefecturalAssembly || steps.passedByPrefecturalStandingCommittee)

theorem resubmissionRequiresPrefecturalPassage (steps : ReturnedBillProcedure)
    (assembly : steps.passedByPrefecturalAssembly = false)
    (standing : steps.passedByPrefecturalStandingCommittee = false) :
    readyToResubmit true steps = false := by
  simp [readyToResubmit, assembly, standing]

example : readyToResubmit true ⟨false, true, true, true, true, false, true⟩ = true := rfl
example : readyToResubmit true ⟨true, false, true, true, false, true, false⟩ = false := rfl

/- 原文
第四十八条　自治州人民代表大会及其常务委员会制定的法规解释权属于常务委员会。常务委员会对法规的解释同法规具有同等效力。
-/

/- 解释机关与解释效力。州人大及其常委会制定的法规由州人大常委会解释，常委会解释与法规同等效力 -/
inductive LegislativeBody where
  | prefecturalAssembly | prefecturalStandingCommittee | other

inductive InterpretationEffect where
  | equivalentToRegulation | outsideArticle

def interpretationEffect (enactor interpreter : LegislativeBody) : InterpretationEffect :=
  match enactor, interpreter with
  | .prefecturalAssembly, .prefecturalStandingCommittee
  | .prefecturalStandingCommittee, .prefecturalStandingCommittee => .equivalentToRegulation
  | _, _ => .outsideArticle

theorem standingInterpretationHasEqualEffect :
    interpretationEffect .prefecturalAssembly .prefecturalStandingCommittee =
      .equivalentToRegulation := rfl

example : interpretationEffect .prefecturalStandingCommittee .prefecturalStandingCommittee =
    .equivalentToRegulation := rfl
example : interpretationEffect .prefecturalAssembly .prefecturalAssembly =
    .outsideArticle := rfl

/- 原文
第五十五条　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本州行政区域或者有关区域内实施。
-/

/- 区域协同立法。州人大及其常委会因区域协调发展需要，可与有关设区的市、自治州人大及其常委会协同制定地方性法规，并在本州或有关区域实施 -/
inductive RegionalPartner where
  | cityWithDistricts | autonomousPrefecture | other

inductive ImplementationArea where
  | thisPrefecture | relevantRegion | other

def regionalLegislationAuthorized (need eligibleLegislatures relevantPartner localRegulation : Bool)
    (partner : RegionalPartner) (area : ImplementationArea) : Bool :=
  need && eligibleLegislatures && relevantPartner && localRegulation &&
    (match partner with
     | .cityWithDistricts | .autonomousPrefecture => true
     | .other => false) &&
    (match area with
     | .thisPrefecture | .relevantRegion => true
     | .other => false)

theorem regionalCooperationRequiresDevelopmentNeed (eligible relevant localRegulation : Bool)
    (partner : RegionalPartner) (area : ImplementationArea) :
    regionalLegislationAuthorized false eligible relevant localRegulation partner area = false := rfl

example : regionalLegislationAuthorized true true true true .cityWithDistricts .relevantRegion = true := rfl
example : regionalLegislationAuthorized true true true true .autonomousPrefecture .other = false := rfl

/- 原文
第六十一条　本条例自公布之日起施行。
-/

/- 施行起点。本归档版本自索引所列公布日2025年3月31日起施行 -/
def dehongLegislationCommencement (calendarDate : Nat) : Bool :=
  decide (20250331 ≤ calendarDate)

theorem publicationDateBoundary :
    dehongLegislationCommencement 20250331 = true ∧
    dehongLegislationCommencement 20250330 = false := by decide

example : dehongLegislationCommencement 20250401 = true := rfl
example : dehongLegislationCommencement 20250329 = false := rfl

end LocalLaw.«云南省».«德宏傣族景颇族自治州».«德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例»
