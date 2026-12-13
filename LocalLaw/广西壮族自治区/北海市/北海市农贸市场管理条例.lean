import Std

/- 《北海市农贸市场管理条例》
北海市人民代表大会常务委员会 · 索引公布日 2021-10-13，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c
-/

namespace LocalLaw.«广西壮族自治区».«北海市».«北海市农贸市场管理条例»

/- 原文
第五条　市场监督管理部门是农贸市场的主管部门，负责农贸市场的综合监督管理。
商务部门负责组织编制农贸市场专项规划，指导农贸市场网点规划布局。
农业农村部门负责对农贸市场的动物防疫条件进行审查和监督管理。
卫生健康部门负责对农贸市场爱国卫生、病媒生物预防控制工作实施监督管理。
公安、自然资源、环境卫生、住房城乡建设、行政审批、消防救援、综合执法等有关部门在各自的职责范围内，对农贸市场实施监督管理。
-/

/- 商务部门的农贸市场规划职责。组织编制专项规划并指导网点规划布局 -/
def commercePlanningDuties (specialPlan layoutGuidance : Bool) : Bool :=
  specialPlan && layoutGuidance

theorem planningWithoutLayoutGuidance : commercePlanningDuties true false = false := rfl

example : commercePlanningDuties true true = true := rfl
example : commercePlanningDuties false true = false := rfl

/- 原文
第九条　农贸市场建设与管理规范应当对下列事项作出规定：
（一）农贸市场的建设标准，包括食品检测、应急通道、道路、停车场、公共厕所、垃圾分类收集、污水处理、水电、监控等设备设施建设要求；
（二）农贸市场的不同功能区域设施标准；
（三）农贸市场的具体管理制度、管理机构和专职管理人员要求；
（四）法律、法规规定的其他事项。
-/

/- 建设与管理规范的功能区及管理要求。规范应包括各功能区设施标准和管理制度、机构、专职人员要求 -/
def marketManagementStandards (zoneFacilities rules organization fullTimeStaff : Bool) : Bool :=
  zoneFacilities && rules && organization && fullTimeStaff

theorem personnelRequirementsNecessary : marketManagementStandards true true true false = false := rfl

example : marketManagementStandards true true true true = true := rfl
example : marketManagementStandards true false true true = false := rfl

/- 原文
第十一条　本条例实施前已建成的不符合本市、县农贸市场建设与管理规范要求的农贸市场，市、县（区）人民政府应当采取有效措施组织、督促市场开办者进行升级改造。
-/

/- 既有不合规农贸市场升级改造。条例实施前已建成且不符合当地规范时，属地政府应组织并督促开办者升级改造 -/
def marketUpgradeRequired (builtBefore conforms : Bool) : Bool :=
  builtBefore && !conforms

def marketUpgradeGovernmentDuties (organize urge : Bool) : Bool := organize && urge

theorem compliantLegacyMarketNoUpgradeTrigger :
    marketUpgradeRequired true true = false := rfl

example : marketUpgradeRequired true false && marketUpgradeGovernmentDuties true true = true := rfl
example : marketUpgradeRequired false false = false := rfl

end LocalLaw.«广西壮族自治区».«北海市».«北海市农贸市场管理条例»
