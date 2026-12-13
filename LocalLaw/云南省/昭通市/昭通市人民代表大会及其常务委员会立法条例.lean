import Std

/- 《昭通市人民代表大会及其常务委员会立法条例》
昭通市人民代表大会 · 索引公布日 2025-04-01，施行日 2025-04-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
-/

namespace LocalLaw.«云南省».«昭通市».«昭通市人民代表大会及其常务委员会立法条例»

/- 原文
第七条　市人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）依法行使审议、研究地方性法规案的职权。
-/

/- 法规案审议研究机构，编号依次为市人大专门委员会、常委会工作委员会。按本条列明事项分类 -/
def billCommittee (x : Nat) : Bool :=
  x == 0 || x == 1

theorem billCommitteeExcludesOther : billCommittee 2 = false := by decide

example : billCommittee 1 = true := by decide
example : billCommittee 3 = false := by decide

/- 原文
第八条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排，未列入年度立法计划的法规项目，一般不列入常务委员会会议议程。
-/

/- 通常议程安排。年度计划之外的项目通常不进入常务委员会会议议程 -/
def agendaCompatibleWithOrdinaryRule (inAnnualPlan onAgenda : Bool) : Bool :=
  !onAgenda || inAnnualPlan

theorem unplannedNormallyExcluded : agendaCompatibleWithOrdinaryRule false true = false := by decide

example : agendaCompatibleWithOrdinaryRule true true = true := by decide
example : agendaCompatibleWithOrdinaryRule false true = false := by decide

/- 原文
第三十三条　常务委员会会议审议地方性法规案时，会议工作人员应当全面、准确地记录分组会议审议的意见，由常务委员会工作机构整理后，形成简报，发送常务委员会会议并分送法制委员会、法制工作委员会以及其他有关委员会。
-/

/- 分组意见记录、整理和简报分送要求。各项条件同时满足 -/
def reviewBulletin (recordComplete recordAccurate collated circulatedToSession sentToLegalCommittee sentToLegalAffairsCommission sentToRelevantCommittees : Bool) : Bool := recordComplete && recordAccurate && collated && circulatedToSession && sentToLegalCommittee && sentToLegalAffairsCommission && sentToRelevantCommittees

theorem reviewBulletinRequiresFirst (recordAccurate collated circulatedToSession sentToLegalCommittee sentToLegalAffairsCommission sentToRelevantCommittees : Bool) :
    reviewBulletin false recordAccurate collated circulatedToSession sentToLegalCommittee sentToLegalAffairsCommission sentToRelevantCommittees = false := by rfl

example : reviewBulletin true true true true true true true = true := by decide
example : reviewBulletin false true true true true true true = false := by decide

/- 原文
第四十三条　常务委员会会议对地方性法规案进行第三次审议或者多次审议时，由法制委员会作法规草案修改情况的报告，由分组会议对法规草案修改稿进行审议。
-/

/- 第三次及其后审议。第三次及其后由法制委员会报告、分组审议修改稿 -/
def lateReadingComplete (reading : Nat) (report groupReview : Bool) : Bool :=
  decide (reading < 3) || (report && groupReview)

theorem thirdReviewNeedsBoth (report groupReview : Bool) :
    lateReadingComplete 3 report groupReview = (report && groupReview) := by rfl

example : lateReadingComplete 3 true true = true := by decide
example : lateReadingComplete 4 true false = false := by decide

/- 原文
第四十六条　报请批准的地方性法规，省人民代表大会常务委员会审议、审查后退回修改的，由法制委员会或者有关委员会根据省人民代表大会常务委员会提出的修改意见进行审议、修改，提出报告，经主任会议决定，由市人民代表大会或者常务委员会审议通过后，重新报请批准。
-/

/- 省级退回修改后的再报批程序。各项条件同时满足 -/
def resubmissionProcedure (revisedAccordingToFeedback reportIssued directorsDecided cityOrganPassed : Bool) : Bool := revisedAccordingToFeedback && reportIssued && directorsDecided && cityOrganPassed

theorem resubmissionProcedureRequiresFirst (reportIssued directorsDecided cityOrganPassed : Bool) :
    resubmissionProcedure false reportIssued directorsDecided cityOrganPassed = false := by rfl

example : resubmissionProcedure true true true true = true := by decide
example : resubmissionProcedure false true true true = false := by decide

/- 原文
第四十九条　市人民代表大会及其常务委员会通过地方性法规的解释权属于常务委员会。
常务委员会对地方性法规的解释同地方性法规具有同等效力。
-/

/- 解释权与解释效力。常委会解释本级地方性法规，解释和法规同等效力 -/
def localInterpretationRecognized (passedByCityAssembly passedByStandingCommittee interpreterIsStandingCommittee : Bool) : Bool :=
  (passedByCityAssembly || passedByStandingCommittee) && interpreterIsStandingCommittee

theorem assemblyLawInterpretedByStandingCommittee :
    localInterpretationRecognized true false true = true := by decide

example : localInterpretationRecognized false true true = true := by decide
example : localInterpretationRecognized true false false = false := by decide

/- 原文
第五十五条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的有关程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的地方性法规案，应当提请市人民代表大会审议决定。
-/

/- 未获通过后重提的审议机关。市人大未通过的法规案重提须提请市人大审议决定 -/
def refileForumValid (rejectedByAssembly referredToAssembly : Bool) : Bool :=
  !rejectedByAssembly || referredToAssembly

theorem assemblyRejectionRequiresAssembly (referredToAssembly : Bool) :
    refileForumValid true referredToAssembly = referredToAssembly := by rfl

example : refileForumValid true true = true := by decide
example : refileForumValid true false = false := by decide

/- 原文
第五十九条　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本市行政区域或者有关区域内实施。
-/

/- 区域协同立法授权范围。各项条件同时满足 -/
def regionalLegislation (regionalNeed eligiblePartner implementationInCityOrRelevantRegion : Bool) : Bool := regionalNeed && eligiblePartner && implementationInCityOrRelevantRegion

theorem regionalLegislationRequiresFirst (eligiblePartner implementationInCityOrRelevantRegion : Bool) :
    regionalLegislation false eligiblePartner implementationInCityOrRelevantRegion = false := by rfl

example : regionalLegislation true true true = true := by decide
example : regionalLegislation false true true = false := by decide

/- 原文
第六十三条　本条例自公布之日起施行。
-/

/- 公布日施行。档案载明公布日为2025年4月1日 -/
def onOrAfterPublication (yyyymmdd : Nat) : Bool := decide (20250401 ≤ yyyymmdd)

theorem publicationBoundary :
    onOrAfterPublication 20250331 = false ∧ onOrAfterPublication 20250401 = true := by decide

example : onOrAfterPublication 20250402 = true := by decide
example : onOrAfterPublication 20250330 = false := by decide

end LocalLaw.«云南省».«昭通市».«昭通市人民代表大会及其常务委员会立法条例»
