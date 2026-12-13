import Std

/- 《大理白族自治州人民代表大会及其常务委员会立法条例》
大理白族自治州人民代表大会 · 索引公布日 2025-03-31，施行日 2025-03-31
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c81d2031a06
-/

namespace LocalLaw.«云南省».«大理白族自治州».«大理白族自治州人民代表大会及其常务委员会立法条例»

/- 原文
第二条　自治州地方性法规、自治条例和单行条例（以下统称法规）的制定、修改和废止，适用本条例。
-/

/- 法规类别和行为。三类法规的制定、修改和废止适用本条例 -/
inductive RegulationKind where
  | localRegulation | autonomousRegulation | separateRegulation | other
inductive LegislativeAction where
  | enact | amend | repeal | interpret
def article2Applies : RegulationKind → LegislativeAction → Bool
  | .other, _ => false
  | _, .interpret => false
  | _, _ => true
theorem autonomousRepealCovered :
    article2Applies .autonomousRegulation .repeal = true := rfl
example : article2Applies .localRegulation .amend = true := rfl
example : article2Applies .other .enact = false := rfl

/- 原文
第八条　自治州人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）依法行使审议、研究法规案的职权。
-/

/- 有关委员会职权。自治州人大专门委员会与常委会工作委员会依法行使法规案审议、研究职权 -/
inductive CommitteeKind where
  | congressSpecialCommittee | standingWorkingCommittee | other
inductive BillWork where
  | deliberate | study
def article8Authority (committee : CommitteeKind) (_work : BillWork)
    (lawful : Bool) : Bool :=
  match committee with
  | .congressSpecialCommittee | .standingWorkingCommittee => lawful
  | .other => false
theorem workingCommitteeMayStudy :
    article8Authority .standingWorkingCommittee .study true = true := rfl
example : article8Authority .congressSpecialCommittee .deliberate true = true := rfl
example : article8Authority .other .study true = false := rfl
example : article8Authority .standingWorkingCommittee .deliberate false = false := rfl

/- 原文
第九条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排，未列入年度立法计划的法规项目，一般不列入常务委员会会议议程。
-/

/- 立法统筹及通常排期。可通过立法规划、年度立法计划等形式统筹，未入年度计划的一般不列入常委会会议议程 -/
inductive PlanningForm where
  | legislativeProgram | yearlyPlan | otherCoordination
def article9Coordinates (form : PlanningForm) (usedByStandingCommittee : Bool) : Bool :=
  match form with
  | .legislativeProgram | .yearlyPlan | .otherCoordination => usedByStandingCommittee
def article9OrdinarilyExclude (listedInAnnualPlan : Bool) : Bool :=
  !listedInAnnualPlan
theorem omissionTriggersDefaultExclusion :
    article9OrdinarilyExclude false = true := rfl
example : article9OrdinarilyExclude false = true := rfl
example : article9OrdinarilyExclude true = false := rfl

/- 原文
第三十八条　报请批准的法规，省人民代表大会常务委员会审议、审查后退回修改的，由法制和监察司法委员会或者有关委员会根据省人民代表大会常务委员会提出的修改意见进行审议、修改，提出报告，经主任会议决定，由自治州人民代表大会或者常务委员会审议通过后，重新报请批准。
-/

/- 退回修改及重新报批顺序。省人大常委会退回后，由指定委员会依据修改意见审议修改并报告，经主任会议决定后由自治州人大或其常委会审议通过，再重新报批 -/
inductive RevisingCommittee where
  | lawSupervisionAndJustice | relevantCommittee | other
inductive PassingBody where
  | prefectureCongress | prefectureStandingCommittee | other
inductive RevisionStep where
  | provincialReturn | reviseAgainstComments (committee : RevisingCommittee)
  | report | directorsDecide | pass (body : PassingBody)
def article38MayResubmit : List RevisionStep → Bool
  | [.provincialReturn, .reviseAgainstComments committee, .report,
      .directorsDecide, .pass body] =>
    match committee, body with
    | .other, _ | _, .other => false
    | _, _ => true
  | _ => false
theorem resubmissionRequiresDirectorsDecision (c : RevisingCommittee) (b : PassingBody) :
    article38MayResubmit [.provincialReturn, .reviseAgainstComments c, .report, .pass b] =
      false := rfl
example : article38MayResubmit [.provincialReturn, .reviseAgainstComments .relevantCommittee,
    .report, .directorsDecide, .pass .prefectureCongress] = true := rfl
example : article38MayResubmit [.provincialReturn, .reviseAgainstComments .other,
    .report, .directorsDecide, .pass .prefectureStandingCommittee] = false := rfl

/- 原文
第四十一条　自治州人民代表大会及其常务委员会通过的法规的解释权属于常务委员会。常务委员会对法规的解释同法规具有同等效力。
-/

/- 法规解释机关及效力。本州人大及其常委会通过的法规由常委会解释，解释同法规具有同等效力 -/
inductive EnactingBody where
  | prefectureCongress | prefectureStandingCommittee | other
inductive Interpreter where
  | standingCommittee | other
def article41EqualForce : EnactingBody → Interpreter → Bool
  | .prefectureCongress, .standingCommittee
  | .prefectureStandingCommittee, .standingCommittee => true
  | _, _ => false
theorem standingCommitteeInterpretationHasEqualForce :
    article41EqualForce .prefectureCongress .standingCommittee = true := rfl
example : article41EqualForce .prefectureStandingCommittee .standingCommittee = true := rfl
example : article41EqualForce .prefectureCongress .other = false := rfl

/- 原文
第四十七条　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本州行政区域或者有关区域内实施。
-/

/- 区域协同立法及实施地域。按区域协调发展需要，与有关设区市、自治州人大及其常委会建立工作机制并协同制定地方性法规，在本州或有关区域实施 -/
inductive LocalLegislature where
  | prefectureCongress | prefectureStandingCommittee | other
inductive PartnerLegislature where
  | districtedCityCongress | districtedCityStandingCommittee
  | autonomousPrefectureCongress | autonomousPrefectureStandingCommittee | other
inductive ImplementationArea where
  | thisPrefecture | relevantRegion | elsewhere
def article47Permits (regionalNeed : Bool) :
    LocalLegislature → PartnerLegislature → ImplementationArea → Bool
  | .other, _, _ | _, .other, _ | _, _, .elsewhere => false
  | _, _, _ => regionalNeed
theorem districtedCityStandingCommitteeCanCooperate :
    article47Permits true .prefectureCongress .districtedCityStandingCommittee .relevantRegion =
      true := rfl
example : article47Permits true .prefectureStandingCommittee .autonomousPrefectureCongress
    .thisPrefecture = true := rfl
example : article47Permits false .prefectureCongress .districtedCityCongress
    .thisPrefecture = false := rfl
example : article47Permits true .prefectureCongress .districtedCityCongress
    .elsewhere = false := rfl

/- 原文
第五十一条　本条例自公布之日起施行。
-/

/- 施行起点。按照索引中的公布日，条例自2025年3月31日起施行 -/
def article51StartReached (calendarDate : Nat) : Bool :=
  decide (20250331 ≤ calendarDate)
theorem effectiveOnPublicationDay : article51StartReached 20250331 = true := by decide
example : article51StartReached 20250331 = true := by decide
example : article51StartReached 20250330 = false := by decide

end LocalLaw.«云南省».«大理白族自治州».«大理白族自治州人民代表大会及其常务委员会立法条例»
