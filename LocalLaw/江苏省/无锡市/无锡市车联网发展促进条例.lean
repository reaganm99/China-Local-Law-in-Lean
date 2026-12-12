import Std

/- 《无锡市车联网发展促进条例》
无锡市人民代表大会常务委员会 · 索引公布日 2023-01-31，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市车联网发展促进条例»

/- 原文
第十五条　市场主体因特定应用场景需要，在现有公共基础设施上搭建车联网相关设备，依法提出申请的，相关公共基础设施管理部门应当给予支持。
-/

/- 既有公共基础设施上的车联网设备申请。市场主体为特定应用场景所需，在现有公共基础设施上搭建设备并依法申请的，相关管理部门应给予支持 -/
def infrastructureSupportRequired
    (marketActor specificNeed existingInfrastructure vehicleNetworkEquipment lawfulApplication : Bool) : Bool :=
  marketActor && specificNeed && existingInfrastructure && vehicleNetworkEquipment && lawfulApplication

theorem lawfulApplicationRequiresSupport :
    infrastructureSupportRequired true true true true true = true := rfl

example : infrastructureSupportRequired true true true true false = false := rfl
example : infrastructureSupportRequired true true false true true = false := rfl

/- 原文
第四十三条　市、县级市、区人民政府及其有关部门应当创新政策措施，为车联网企业提供便捷化政务服务，营造稳定、公平、透明、可预期的营商环境。
-/

/- 车联网企业政务服务的职责主体。市、县级市、区人民政府及其有关部门应当为车联网企业提供便捷化政务服务 -/
inductive ServiceLevel where
  | city | countyLevelCity | district | other

inductive ServiceOffice where
  | government | relevantDepartment | other

def convenientServicesRequired (level : ServiceLevel) (office : ServiceOffice)
    (vehicleNetworkEnterprise : Bool) : Bool :=
  match level, office with
  | .other, _ | _, .other => false
  | _, _ => vehicleNetworkEnterprise

theorem coveredAuthoritiesProvideServices
    (level : ServiceLevel) (covered : level ≠ .other) :
    convenientServicesRequired level .government true = true ∧
    convenientServicesRequired level .relevantDepartment true = true := by
  cases level <;> simp_all [convenientServicesRequired]

example : convenientServicesRequired .countyLevelCity .relevantDepartment true = true := rfl
example : convenientServicesRequired .district .other true = false := rfl
example : convenientServicesRequired .city .government false = false := rfl

end LocalLaw.«江苏省».«无锡市».«无锡市车联网发展促进条例»
