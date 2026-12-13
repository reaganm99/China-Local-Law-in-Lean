import Std

/- 《邢台市历史文化名城保护条例》
邢台市人民代表大会常务委员会 · 索引公布日 2024-06-13，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市历史文化名城保护条例»

/- 原文
第二十五条　在历史文化名镇、名村、街区核心保护范围内，不得进行新建、扩建活动。但是，新建、扩建必要的基础设施和公共服务设施除外。
在历史文化名镇、名村、街区核心保护范围内，新建、扩建必要的基础设施和公共服务设施的，应当依法办理建设工程规划许可证或者乡村建设规划许可证。
鼓励聘用传统工匠，采用传统工艺和传统材料，严格保护历史格局、街巷肌理和传统风貌。
-/

/- 核心保护范围内新建与扩建。在历史文化名镇、名村、街区核心保护范围内，新建、扩建一般禁止。必要的基础设施和公共服务设施属于例外，应依法办理适用的规划许可证。 -/
inductive ConstructionActivity where
  | newBuild
  | expansion
  | other

inductive ProtectedAreaFacility where
  | necessaryInfrastructure
  | necessaryPublicService
  | other

inductive CoreAreaRule where
  | prohibited
  | planningPermitRequired
  | outsideScope
  deriving DecidableEq

def coreAreaConstructionRule (inCoveredCoreArea : Bool) (activity : ConstructionActivity)
    (facility : ProtectedAreaFacility) : CoreAreaRule :=
  let qualifyingActivity := match activity with
    | .newBuild | .expansion => true
    | .other => false
  if inCoveredCoreArea && qualifyingActivity then
    match facility with
    | .necessaryInfrastructure | .necessaryPublicService => .planningPermitRequired
    | .other => .prohibited
  else .outsideScope

theorem necessaryPublicServiceExpansionNeedsPermit :
    coreAreaConstructionRule true .expansion .necessaryPublicService = .planningPermitRequired := by
  decide

example : coreAreaConstructionRule true .newBuild .necessaryInfrastructure = .planningPermitRequired := by
  decide

example : coreAreaConstructionRule true .newBuild .other = .prohibited := by decide

example : coreAreaConstructionRule false .expansion .other = .outsideScope := by decide

/- 原文
第二十八条　市、县级人民政府应当按照保护规划的要求，采用“绣花”、“织补”等微改造方式，优先安排并组织相关部门建设和改善历史文化名镇、名村、街区保护范围内的道路、供（排）水、电力、环卫、消防等基础设施和公共服务设施。
在历史文化名镇、名村、街区保护范围内，确因保护需要，无法按照现行技术标准和规范设置基础设施的，住房和城乡建设、城市管理、交通运输、水务、消防等主管部门应当在各自职责范围内，制定相应的保障方案。
-/

/- 基础设施保障方案义务。在历史文化名镇、名村、街区保护范围内，确因保护需要无法按照现行技术标准和规范设置基础设施时，主管部门应在各自职责范围内制定保障方案。 -/
def infrastructureSafeguardPlanRequired (inCoveredProtectionArea unableToMeetStandards : Bool)
    (causedByProtectionNeeds withinDepartmentResponsibility : Bool) : Bool :=
  inCoveredProtectionArea && unableToMeetStandards && causedByProtectionNeeds &&
    withinDepartmentResponsibility

theorem competentDepartmentMustPlanForProtectionConstraint :
    infrastructureSafeguardPlanRequired true true true true = true := by decide

example : infrastructureSafeguardPlanRequired true true true false = false := by decide

example : infrastructureSafeguardPlanRequired true true false true = false := by decide

example : infrastructureSafeguardPlanRequired true false true true = false := by decide

end LocalLaw.«河北省».«邢台市».«邢台市历史文化名城保护条例»
