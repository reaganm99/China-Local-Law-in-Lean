import Std

/- 《绥化市规模以下畜禽养殖污染防治条例》
绥化市人民代表大会常务委员会 · 索引公布日 2024-12-31，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014
-/

namespace LocalLaw.«黑龙江省».«绥化市».«绥化市规模以下畜禽养殖污染防治条例»

/- 原文
第五条　本条例由市、县（市、区）人民政府指定的规模以下畜禽养殖污染防治行政主管部门负责组织实施。
生态环境、农业农村、发展和改革、自然资源、住房和城乡建设、财政、公安、卫生健康、水务、林业和草原、市场监督管理、城市管理行政执法等部门在各自职责范围内，做好规模以下畜禽养殖污染防治相关工作。
乡（镇）人民政府、街道办事处在职责范围内负责本区域内规模以下畜禽养殖污染防治执法监督、畜禽养殖废弃物无害化处理等相关工作。
-/

/- 组织实施和职责分工。市、县（市、区）人民政府可以指定相应行政主管部门负责组织实施。相关部门在各自职责范围内履职，乡镇政府和街道办事处在职责及辖区内履职。 -/
inductive DesignatingLevel where
  | city | countyLevel | township
  deriving DecidableEq

def OrganizesImplementation (level : DesignatingLevel)
    (designated : Bool) : Prop :=
  designated = true ∧ (level = .city ∨ level = .countyLevel)

def HasLocalAdministrativeDuty (withinFunctions withinTerritory : Bool) : Prop :=
  withinFunctions = true ∧ withinTerritory = true

theorem designated_authority_organizes_implementation
    (level : DesignatingLevel) (h : level = .city ∨ level = .countyLevel) :
    OrganizesImplementation level true := ⟨rfl, h⟩

example : OrganizesImplementation .countyLevel true := by
  exact designated_authority_organizes_implementation .countyLevel (Or.inr rfl)
example : ¬ OrganizesImplementation .township true := by
  unfold OrganizesImplementation
  decide
example : HasLocalAdministrativeDuty true true := ⟨rfl, rfl⟩
example : ¬ HasLocalAdministrativeDuty true false := by
  unfold HasLocalAdministrativeDuty
  decide

/- 原文
第二十一条　市人民政府及其有关部门应当自本条例颁布实施两年后组织评估行政处罚的实施情况和必要性，对不适当的行政处罚事项、种类、罚款数额以及乡（镇）人民政府或者街道办事处不能有效承接行政处罚权情况等，应当向市人大常委会提出修改或者废止的建议。
-/

/- 行政处罚评估和修改废止建议。市人民政府及有关部门在条例颁布实施两年后组织评估行政处罚实施情况和必要性，发现处罚设定不适当或基层不能有效承接处罚权等情况时向市人大常委会提出修改或者废止建议。 -/
def MustOrganizePenaltyReview (twoYearsElapsed : Bool) : Prop :=
  twoYearsElapsed = true

def MustRecommendAmendmentOrRepeal
    (inappropriatePenalty ineffectiveLocalAssumption otherReviewIssue : Bool) : Prop :=
  inappropriatePenalty = true ∨ ineffectiveLocalAssumption = true ∨ otherReviewIssue = true

theorem ineffective_local_assumption_requires_recommendation
    (inappropriatePenalty otherReviewIssue : Bool) :
    MustRecommendAmendmentOrRepeal inappropriatePenalty true otherReviewIssue :=
  Or.inr (Or.inl rfl)

example : MustOrganizePenaltyReview true := rfl
example : ¬ MustOrganizePenaltyReview false := by
  unfold MustOrganizePenaltyReview
  decide
example : MustRecommendAmendmentOrRepeal true false false := Or.inl rfl
example : ¬ MustRecommendAmendmentOrRepeal false false false := by
  unfold MustRecommendAmendmentOrRepeal
  decide

/- 原文
第二十二条　负有规模以下畜禽养殖污染防治监督管理职责的单位、部门及其工作人员违反本条例，未依法履行职责的，由有权机关责令改正，对负有直接责任的主管人员和其他直接责任人员依法给予处分。
-/

/- 监督管理机关及人员失职责任。负有监督管理职责的单位、部门及工作人员违反条例且未依法履职，由有权机关责令改正，对负有直接责任的主管人员和其他直接责任人员依法给予处分。 -/
def MustOrderCorrection (hasDuty violatesOrdinance failedLawfulPerformance : Bool) : Prop :=
  hasDuty = true ∧ violatesOrdinance = true ∧ failedLawfulPerformance = true

def MustDiscipline (hasDuty violatesOrdinance failedLawfulPerformance
    directlyResponsible : Bool) : Prop :=
  MustOrderCorrection hasDuty violatesOrdinance failedLawfulPerformance ∧
  directlyResponsible = true

theorem direct_responsibility_requires_discipline
    (hasDuty violatesOrdinance failedLawfulPerformance : Bool)
    (h : MustOrderCorrection hasDuty violatesOrdinance failedLawfulPerformance) :
    MustDiscipline hasDuty violatesOrdinance failedLawfulPerformance true := ⟨h, rfl⟩

example : MustDiscipline true true true true := ⟨⟨rfl, rfl, rfl⟩, rfl⟩
example : ¬ MustDiscipline true true true false := by
  unfold MustDiscipline MustOrderCorrection
  decide
example : ¬ MustOrderCorrection false true true := by
  unfold MustOrderCorrection
  decide

end LocalLaw.«黑龙江省».«绥化市».«绥化市规模以下畜禽养殖污染防治条例»


/- 《绥化市规模以下畜禽养殖污染防治条例》
绥化市人民代表大会常务委员会 · 索引公布日 2024-12-31，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014
-/

namespace LocalLaw.«黑龙江省».«绥化市».«绥化市规模以下畜禽养殖污染防治条例».Extra19

/- 原文
第十九条　任何单位和个人都有权对畜禽养殖废弃物直接排放、随意弃置和处理染疫畜禽或者病死畜禽等污染环境行为向负有监管职责的行政主管部门进行举报。
-/

/- 举报权。单位和个人均有权就列举的污染环境行为以及其他污染环境行为，向负有监管职责的行政主管部门举报。 -/
inductive PollutionReporter where
  | organization | individual

inductive ReportedPollution where
  | directLivestockWasteDischarge
  | arbitraryDisposalOfAffectedOrDeadAnimals
  | arbitraryHandlingOfAffectedOrDeadAnimals
  | otherPollutingConduct
  | nonpollutingConduct

def hasPollutionReportRight (reporter : PollutionReporter) (conduct : ReportedPollution)
    (competentAdministrativeAuthority : Bool) : Bool :=
  let eligible := match reporter with
    | .organization | .individual => true
  eligible && competentAdministrativeAuthority &&
    match conduct with
    | .nonpollutingConduct => false
    | _ => true

theorem directDischargeReportByEither (reporter : PollutionReporter) :
    hasPollutionReportRight reporter .directLivestockWasteDischarge true = true := by
  cases reporter <;> rfl

example : hasPollutionReportRight .individual .otherPollutingConduct true = true := by decide
example : hasPollutionReportRight .organization .directLivestockWasteDischarge false = false := by decide
example : hasPollutionReportRight .individual .nonpollutingConduct true = false := by decide

end LocalLaw.«黑龙江省».«绥化市».«绥化市规模以下畜禽养殖污染防治条例».Extra19
