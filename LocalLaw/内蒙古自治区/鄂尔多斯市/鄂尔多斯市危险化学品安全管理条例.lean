import Std

/- 《鄂尔多斯市危险化学品安全管理条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2024-12-11，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市危险化学品安全管理条例»

/- 原文
第一条　为了加强危险化学品安全管理，预防和减少危险化学品事故，保障危险化学品领域安全发展，保护人民群众生命财产安全，保护环境，依照《中华人民共和国安全生产法》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 制定目的中的保护目标。立法目的包括保护人民群众生命财产安全及保护环境。 -/
def protectivePurposes (protectsLifeAndProperty protectsEnvironment : Bool) : Bool :=
  protectsLifeAndProperty && protectsEnvironment

theorem protectivePurposes_iff (protectsLifeAndProperty protectsEnvironment : Bool) :
    protectivePurposes protectsLifeAndProperty protectsEnvironment = true ↔ protectsLifeAndProperty = true ∧ protectsEnvironment = true := by
  simp [protectivePurposes, Bool.and_eq_true]

example : protectivePurposes true true = true := by decide
example : protectivePurposes true false = false := by decide

/- 原文
第三条　危险化学品安全管理工作应当以人为本，坚持人民至上、生命至上，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险。
危险化学品安全管理工作坚持管行业必须管安全、管业务必须管安全、管生产经营必须管安全，强化危险化学品生产、储存、使用、经营、运输和废弃处置单位（以下统称危险化学品单位）的安全生产主体责任与政府监督管理责任。
-/

/- 工作原则。管理工作坚持人民至上、生命至上。 -/
def peopleAndLifePrinciples (prioritizesPeople prioritizesLife : Bool) : Bool :=
  prioritizesPeople && prioritizesLife

theorem peopleAndLifePrinciples_iff (prioritizesPeople prioritizesLife : Bool) :
    peopleAndLifePrinciples prioritizesPeople prioritizesLife = true ↔ prioritizesPeople = true ∧ prioritizesLife = true := by
  simp [peopleAndLifePrinciples, Bool.and_eq_true]

example : peopleAndLifePrinciples true true = true := by decide
example : peopleAndLifePrinciples true false = false := by decide

/- 原文
第四条　市、旗区人民政府应当加强对危险化学品安全管理工作的领导，协调解决重大问题，将危险化学品安全管理所需经费列入本级财政预算。
经济技术开发区（园区）管理机构负责园区内危险化学品安全监督管理工作。
苏木乡镇人民政府、街道办事处应当按照职责，加强对本辖区内危险化学品安全生产的监督检查，协助市、旗区人民政府及其有关部门依法履行安全监督管理职责。
-/

/- 市、旗区人民政府职责。依法落实领导、重大问题协调和本级财政预算安排。 -/
def localGovernmentDuties (leads coordinatesMajorIssues fundsFromOwnBudget : Bool) : Bool :=
  leads && coordinatesMajorIssues && fundsFromOwnBudget

theorem localGovernmentDuties_iff (leads coordinatesMajorIssues fundsFromOwnBudget : Bool) :
    localGovernmentDuties leads coordinatesMajorIssues fundsFromOwnBudget = true ↔ leads = true ∧ coordinatesMajorIssues = true ∧ fundsFromOwnBudget = true := by
  simp [localGovernmentDuties, Bool.and_eq_true, and_assoc]

example : localGovernmentDuties true true true = true := by decide
example : localGovernmentDuties true true false = false := by decide

/- 原文
第七条　负有危险化学品安全监督管理职责的部门，应当把本部门负责监督管理的危险化学品单位其他配套和附属设施纳入安全监管范围。其他有关部门应当把本部门主管行业领域的生产经营单位涉及危险化学品的配套和附属设施等纳入安全监管范围。
-/

/- 配套和附属设施监管管辖。负有专门监督管理职责的部门负责其监管单位的配套和附属设施，其他有关部门负责主管行业领域内涉及条例监管事项的配套和附属设施。 -/
def associatedFacilitiesWithinScope
    (specializedDepartment assignedUnit sectorUnit relevantFacility : Bool) : Bool :=
  if specializedDepartment then assignedUnit else sectorUnit && relevantFacility

theorem associatedFacilitiesWithinScope_iff
    (specializedDepartment assignedUnit sectorUnit relevantFacility : Bool) :
    associatedFacilitiesWithinScope specializedDepartment assignedUnit sectorUnit relevantFacility = true ↔
      (specializedDepartment = true ∧ assignedUnit = true) ∨
        (specializedDepartment = false ∧ sectorUnit = true ∧ relevantFacility = true) := by
  cases specializedDepartment <;> simp [associatedFacilitiesWithinScope, Bool.and_eq_true]

example : associatedFacilitiesWithinScope true true false false = true := by decide
example : associatedFacilitiesWithinScope false false true true = true := by decide
example : associatedFacilitiesWithinScope false true true false = false := by decide

/- 原文
第八条　危险化学品单位是危险化学品安全生产的责任主体。
危险化学品单位的主要负责人是本单位危险化学品安全生产第一责任人，对危险化学品安全生产工作负全面领导责任；分管安全生产的负责人对危险化学品安全生产工作负综合管理领导责任；其他负责人对分管范围内的危险化学品安全生产工作负直接领导责任。
-/

/- 领导职责。主要负责人负全面领导责任，分管安全生产的负责人负综合管理领导责任，其他负责人负分管范围内的直接领导责任。 -/
def leadershipResponsibilities (headHasOverallResponsibility safetyLeadHasManagementResponsibility otherLeadsHaveDirectResponsibility : Bool) : Bool :=
  headHasOverallResponsibility && safetyLeadHasManagementResponsibility && otherLeadsHaveDirectResponsibility

theorem leadershipResponsibilities_iff (headHasOverallResponsibility safetyLeadHasManagementResponsibility otherLeadsHaveDirectResponsibility : Bool) :
    leadershipResponsibilities headHasOverallResponsibility safetyLeadHasManagementResponsibility otherLeadsHaveDirectResponsibility = true ↔ headHasOverallResponsibility = true ∧ safetyLeadHasManagementResponsibility = true ∧ otherLeadsHaveDirectResponsibility = true := by
  simp [leadershipResponsibilities, Bool.and_eq_true, and_assoc]

example : leadershipResponsibilities true true true = true := by decide
example : leadershipResponsibilities true true false = false := by decide

/- 原文
第十条　新闻、出版、广播、电视、报刊、网络等单位应当开展危险化学品安全生产公益性宣传教育。
-/

/- 公益性宣传教育。新闻、出版、广播、电视、报刊、网络等单位应当开展公益性宣传教育。 -/
def publicInterestEducation (educates servesPublicInterest : Bool) : Bool :=
  educates && servesPublicInterest

theorem publicInterestEducation_iff (educates servesPublicInterest : Bool) :
    publicInterestEducation educates servesPublicInterest = true ↔ educates = true ∧ servesPublicInterest = true := by
  simp [publicInterestEducation, Bool.and_eq_true]

example : publicInterestEducation true true = true := by decide
example : publicInterestEducation true false = false := by decide

/- 原文
第四十三条　市、旗区人民政府应当支持并督促负有危险化学品安全监督管理职责的部门依法履行职责，建立危险化学品安全管理部门联席会议制度，及时协调、解决危险化学品安全管理的重大问题。
-/

/- 政府协调和督促。市、旗区人民政府支持并督促有关部门依法履职，建立部门联席会议制度，及时协调解决重大问题。 -/
def oversightCoordination (supportsDepartments urgesLawfulPerformance establishesJointMeetings coordinatesMajorIssuesPromptly : Bool) : Bool :=
  supportsDepartments && urgesLawfulPerformance && establishesJointMeetings && coordinatesMajorIssuesPromptly

theorem oversightCoordination_iff (supportsDepartments urgesLawfulPerformance establishesJointMeetings coordinatesMajorIssuesPromptly : Bool) :
    oversightCoordination supportsDepartments urgesLawfulPerformance establishesJointMeetings coordinatesMajorIssuesPromptly = true ↔ supportsDepartments = true ∧ urgesLawfulPerformance = true ∧ establishesJointMeetings = true ∧ coordinatesMajorIssuesPromptly = true := by
  simp [oversightCoordination, Bool.and_eq_true, and_assoc]

example : oversightCoordination true true true true = true := by decide
example : oversightCoordination true true true false = false := by decide

/- 原文
第四十四条　市、旗区人民政府应当完善安全生产约谈制度，对本行政区域内发生较大以上危险化学品生产安全事故或者危险化学品安全生产工作不力的本级人民政府有关部门、下级人民政府以及有关生产经营单位主要负责人进行约谈。
-/

/- 约谈触发条件。本行政区域内发生较大以上事故或相关安全生产工作不力时，市、旗区人民政府应对规定范围内的主要负责人进行约谈。 -/
def administrativeInterview (withinJurisdiction coveredPrincipal qualifyingIncident weakPerformance : Bool) : Bool :=
  withinJurisdiction && coveredPrincipal && (qualifyingIncident || weakPerformance)

theorem administrativeInterview_iff (withinJurisdiction coveredPrincipal qualifyingIncident weakPerformance : Bool) :
    administrativeInterview withinJurisdiction coveredPrincipal qualifyingIncident weakPerformance = true ↔
      withinJurisdiction = true ∧ coveredPrincipal = true ∧
        (qualifyingIncident = true ∨ weakPerformance = true) := by
  simp [administrativeInterview, Bool.and_eq_true, Bool.or_eq_true, and_assoc]

example : administrativeInterview true true false true = true := by decide
example : administrativeInterview true true true false = true := by decide
example : administrativeInterview false true true true = false := by decide
example : administrativeInterview true true false false = false := by decide

/- 原文
第五十条　市人民政府应急管理、教育体育、工业和信息化、人力资源和社会保障等部门应当建立满足本市危险化学品安全生产需要的人才培养机制。
-/

/- 人才培养部门。市人民政府应急管理、教育体育、工业和信息化、人力资源和社会保障等部门应当建立人才培养机制。 -/
inductive TrainingDepartment where
  | emergencyManagement | educationAndSports | industryAndIT | humanResourcesAndSocialSecurity | other
  deriving DecidableEq

def explicitlyNamedForTraining : TrainingDepartment → Bool
  | .emergencyManagement | .educationAndSports | .industryAndIT | .humanResourcesAndSocialSecurity => true
  | .other => false

theorem namedTrainingDepartments (department : TrainingDepartment) :
    explicitlyNamedForTraining department = true ↔ department ≠ .other := by
  cases department <;> decide

example : explicitlyNamedForTraining .educationAndSports = true := by decide
example : explicitlyNamedForTraining .other = false := by decide

/- 原文
第五十一条　负有危险化学品安全监督管理职责的部门应当建立危险化学品违法行为举报奖励制度，公开举报电话、通信地址或者电子邮箱，接受社会公众的举报和监督，举报属实的应当给予奖励。
任何单位或者个人发现违法行为，有权向负有危险化学品安全监督管理职责的部门举报。
-/

/- 举报渠道公开与属实举报奖励。负有监督管理职责的部门公开至少一种列明的联系渠道，并奖励属实的举报。 -/
def publicReportChannel (phone address email : Bool) : Bool :=
  phone || address || email

def reportRewardRequired (responsibleDepartment substantiatedReport : Bool) : Bool :=
  responsibleDepartment && substantiatedReport

theorem reportReward_iff (responsibleDepartment substantiatedReport : Bool) :
    reportRewardRequired responsibleDepartment substantiatedReport = true ↔
      responsibleDepartment = true ∧ substantiatedReport = true := by
  simp [reportRewardRequired, Bool.and_eq_true]

example : publicReportChannel false false true = true := by decide
example : publicReportChannel false false false = false := by decide
example : reportRewardRequired true true = true := by decide
example : reportRewardRequired true false = false := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市危险化学品安全管理条例»
