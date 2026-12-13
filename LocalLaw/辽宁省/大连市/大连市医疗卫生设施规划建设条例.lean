import Std

/- 《大连市医疗卫生设施规划建设条例》
大连市人民代表大会常务委员会 · 索引公布日 2017-04-28，施行日 2017-07-01
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1e4e2194732
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市医疗卫生设施规划建设条例»

/- 原文
第五条　市人民政府统一领导本行政区域内医疗卫生设施的规划和建设工作。
区（市）县人民政府按照规定权限负责本行政区域内医疗卫生设施的规划和建设工作。
发展改革、财政、国土房屋、城乡规划、城乡建设和环境保护等相关主管部门应当依照本条例和各自职责，做好与医疗卫生设施规划和建设相关的工作。
具有行政管理职能的市人民政府派出机构根据授权做好本区域医疗卫生设施的建设工作。
-/

/- 第二、四款的属地规划建设和派出机构职责。区（市）县政府依其规定权限负责辖区内规划建设，具有行政管理职能的市政府派出机构根据授权负责本区域建设 -/
def DistrictPlanningAndConstruction (withinDistrict withinPrescribedPowers : Bool) : Prop :=
  withinDistrict = true ∧ withinPrescribedPowers = true

def DispatchedOfficeConstruction (withinArea hasAdministrativeFunctions authorized : Bool) : Prop :=
  withinArea = true ∧ hasAdministrativeFunctions = true ∧ authorized = true

theorem dispatched_office_requires_authorization (area functions : Bool) :
    ¬ DispatchedOfficeConstruction area functions false := by
  simp [DispatchedOfficeConstruction]

example : DistrictPlanningAndConstruction true true ∧
    DispatchedOfficeConstruction true true true := by
  simp [DistrictPlanningAndConstruction, DispatchedOfficeConstruction]

example : ¬ DistrictPlanningAndConstruction true false ∧
    ¬ DispatchedOfficeConstruction true false true := by
  simp [DistrictPlanningAndConstruction, DispatchedOfficeConstruction]

/- 原文
第十六条　经批准的医疗卫生设施规划出现下列情形之一的，编制部门应当按照规划制定程序进行修改：
（一）国家医疗卫生资源配置政策调整确需修改规划的；
（二）国务院批准的重大建设工程确需修改规划的；
（三）行政区域调整确需修改规划的；
（四）城市总体规划调整确需修改规划的；
（五）突发重大公共卫生事件确需修改规划的；
（六）其他公共利益确需修改规划的。
-/

/- 已批准规划的修改程序。条文列举的事由确需修改规划时，编制部门应依规划制定程序修改 -/
inductive RevisionGround where
  | nationalResourcePolicy | stateCouncilProject | administrativeBoundary
  | urbanMasterPlan | majorPublicHealthEmergency | otherPublicInterest
  | unlisted
  deriving DecidableEq

def MustUsePlanningProcedure
    (approved necessary : Bool) (ground : RevisionGround) : Prop :=
  approved = true ∧ necessary = true ∧ ground ≠ .unlisted

theorem territory_change_can_require_plan_revision :
    MustUsePlanningProcedure true true .administrativeBoundary := by
  simp [MustUsePlanningProcedure]

example : MustUsePlanningProcedure true true .urbanMasterPlan := by
  simp [MustUsePlanningProcedure]

example : ¬ MustUsePlanningProcedure true false .urbanMasterPlan := by
  simp [MustUsePlanningProcedure]

example : ¬ MustUsePlanningProcedure false true .administrativeBoundary := by
  simp [MustUsePlanningProcedure]

end LocalLaw.«辽宁省».«大连市».«大连市医疗卫生设施规划建设条例»


/- 《大连市医疗卫生设施规划建设条例》
大连市人民代表大会常务委员会 · 索引公布日 2017-04-28，施行日 2017-07-01
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1e4e2194732
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市医疗卫生设施规划建设条例».Extra8

/- 原文
第八条　编制医疗卫生设施规划，应当按照国家相关技术规范和标准，以本行政区域内服务人口数量和规模为基础，综合考虑经济发展状况、地理条件、医疗卫生服务水平以及中医医疗、新型医疗技术应用、医养结合等对医疗卫生设施的需求等因素，合理规划医疗卫生资源的分配和布局。
-/

/- 设施规划的人口基础及综合考量。规划以辖区服务人口为基础并综合考虑经济地理与服务需求等因素，依国家标准合理分配布局 -/
def healthCareResourcePlanning (underNationalStandards basedOnServicePopulation considersEconomyGeography considersServiceDemand : Bool) : Bool :=
  underNationalStandards && basedOnServicePopulation && considersEconomyGeography && considersServiceDemand

theorem healthCareResourcePlanningBoundary :
    healthCareResourcePlanning true true true true = true ∧ healthCareResourcePlanning true true true false = false := by decide

example : healthCareResourcePlanning true true true true = true := by decide
example : healthCareResourcePlanning true true true false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市医疗卫生设施规划建设条例».Extra8
