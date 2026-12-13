import Std

/- 《重庆市平安建设条例》
重庆市人民代表大会常务委员会 · 索引公布日 2025-11-28，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
-/

namespace LocalLaw.«重庆市».«重庆市平安建设条例»

/- 原文
第七条　市、区县（自治县）人民政府应当履行本行政区域内的平安建设管理职责，将平安建设工作纳入国民经济和社会发展规划，将所需经费纳入本级财政预算，加强基础设施、人员和装备保障。
市、区县（自治县）人民政府有关部门应当履行行业领域平安建设管理职责。
乡镇人民政府、街道办事处应当明确专门机构和人员负责辖区平安建设工作，加强风险隐患排查化解、社会治安防控、突发事件应急处置等工作。
-/

/- 第一款，市、区县（自治县）人民政府。将工作纳入发展规划、将经费纳入本级预算，并加强基础设施、人员和装备保障。 -/
def localPlanningComplete (inPlan inBudget infrastructure personnel equipment : Bool) : Bool :=
  inPlan && inBudget && infrastructure && personnel && equipment

theorem localPlanningRequiresPlanAndBudget
    (inPlan inBudget infrastructure personnel equipment : Bool)
    (h : localPlanningComplete inPlan inBudget infrastructure personnel equipment = true) :
    inPlan = true ∧ inBudget = true := by
  cases inPlan <;> cases inBudget <;> simp_all [localPlanningComplete]

example : localPlanningComplete true true true true true = true := by decide
example : localPlanningComplete true false true true true = false := by decide

/- 原文
第九条　村民委员会、居民委员会应当在乡镇人民政府、街道办事处指导下，建立健全村、社区平安建设联防联控等工作制度，推动将平安建设相关内容纳入村规民约、居民公约，组织引导村民、居民参与平安建设活动，促进自治、法治、德治相结合。
-/

/- 村民委员会、居民委员会的社区工作。在乡镇人民政府、街道办事处指导下建立健全相关制度，推动相关内容入规约，组织引导居民参与。 -/
def communityWorkComplete (guided systems incorporation participation : Bool) : Bool :=
  guided && systems && incorporation && participation

theorem communityWorkIncludesBothParticipationSteps
    (guided systems incorporation participation : Bool)
    (h : communityWorkComplete guided systems incorporation participation = true) :
    incorporation = true ∧ participation = true := by
  cases incorporation <;> cases participation <;> simp_all [communityWorkComplete]

example : communityWorkComplete true true true true = true := by decide
example : communityWorkComplete true true true false = false := by decide

/- 原文
第四十七条　平安建设统筹协调机构应当建立健全平安建设目标体系和评价体系，可以委托第三方机构开展安全感调查，平安建设相关评价结果纳入对领导班子和领导干部的综合考核评价。对平安建设成绩突出的单位按照规定给予表扬。
-/

/- 平安建设统筹协调机构的体系建设及综合考核评价。应建立健全目标体系和评价体系，相关评价结果纳入对领导班子和领导干部的综合考核评价，可以委托第三方机构开展安全感调查。 -/
def evaluationDutiesComplete
    (goalSystem evaluationSystem leadershipAssessment cadreAssessment _thirdPartySurvey : Bool) : Bool :=
  goalSystem && evaluationSystem && leadershipAssessment && cadreAssessment

theorem thirdPartySurveyIsOptional
    (goalSystem evaluationSystem leadershipAssessment cadreAssessment : Bool) :
    evaluationDutiesComplete goalSystem evaluationSystem leadershipAssessment cadreAssessment false =
      evaluationDutiesComplete goalSystem evaluationSystem leadershipAssessment cadreAssessment true := by
  rfl

example : evaluationDutiesComplete true true true true false = true := by decide
example : evaluationDutiesComplete true true true false true = false := by decide

/- 原文
第四十九条　各级人民代表大会常务委员会依法加强对平安建设工作的监督。
任何单位、组织和个人发现平安建设工作中存在突出问题或者重大风险隐患的，有权向平安建设统筹协调机构及其成员单位反映，相关部门和单位应当及时研究处理并反馈处理情况。
有关部门和单位开展平安建设工作应当主动接受新闻媒体的舆论监督和公众的社会监督。
-/

/- 第二款，反映事项及相关部门和单位的处理反馈。发现突出问题或者重大风险隐患，可向平安建设统筹协调机构及其成员单位反映，相关部门和单位应当及时研究处理并反馈处理情况。 -/
def reportDutiesSatisfied
    (prominentProblem majorRisk sentToListedRecipient timelyHandled feedback : Bool) : Bool :=
  !(sentToListedRecipient && (prominentProblem || majorRisk)) || (timelyHandled && feedback)

theorem qualifiedReportsRequireHandlingAndFeedback
    (prominentProblem majorRisk timelyHandled feedback : Bool)
    (qualifies : (prominentProblem || majorRisk) = true)
    (h : reportDutiesSatisfied prominentProblem majorRisk true timelyHandled feedback = true) :
    timelyHandled = true ∧ feedback = true := by
  cases timelyHandled <;> cases feedback <;> simp_all [reportDutiesSatisfied]

example : reportDutiesSatisfied false true true true true = true := by decide
example : reportDutiesSatisfied true false true true false = false := by decide
example : reportDutiesSatisfied false false true false false = true := by decide

end LocalLaw.«重庆市».«重庆市平安建设条例»


/- 《重庆市平安建设条例》
重庆市人民代表大会常务委员会 · 索引公布日 2025-11-28，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
-/

namespace LocalLaw.«重庆市».«本级».«重庆市平安建设条例».Extra5

/- 原文
第五条　本市建立健全与周边地区以及其他流入本市人口较多地区的平安建设合作机制，在信息共享、重大风险防范化解、突发事件应急处置等方面加强合作，促进平安建设协同发展。
-/

/- 跨区平安建设。与周边和人口较多流入地建立机制，协作信息、风险防化、应急处置。 -/
def crossRegionPeacebuilding (neighboringAndHighMigrationOriginAreas cooperationMechanism informationSharing jointRiskPrevention emergencyCooperation : Bool) : Bool :=
  neighboringAndHighMigrationOriginAreas && cooperationMechanism && informationSharing && jointRiskPrevention && emergencyCooperation

theorem crossRegionPeacebuildingIff (neighboringAndHighMigrationOriginAreas cooperationMechanism informationSharing jointRiskPrevention emergencyCooperation : Bool) :
    crossRegionPeacebuilding neighboringAndHighMigrationOriginAreas cooperationMechanism informationSharing jointRiskPrevention emergencyCooperation = true ↔ neighboringAndHighMigrationOriginAreas = true ∧ cooperationMechanism = true ∧ informationSharing = true ∧ jointRiskPrevention = true ∧ emergencyCooperation = true := by
  simp [crossRegionPeacebuilding, Bool.and_eq_true, and_assoc]

example : crossRegionPeacebuilding true true true true true = true := by decide
example : crossRegionPeacebuilding false true true true true = false := by decide
example : crossRegionPeacebuilding true false true true true = false := by decide
example : crossRegionPeacebuilding true true false true true = false := by decide
example : crossRegionPeacebuilding true true true false true = false := by decide
example : crossRegionPeacebuilding true true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市平安建设条例».Extra5
