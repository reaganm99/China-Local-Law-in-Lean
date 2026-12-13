import Std

/- 《云浮市排水与污水处理条例》
云浮市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
-/

namespace LocalLaw.«广东省».«云浮市».«云浮市排水与污水处理条例»

/- 原文
第四十条　在城镇公共排水与污水处理设施保护范围内，从事爆破、钻探、打桩、隧道掘进、顶进、挖掘、取土、注浆等可能影响设施安全的活动的，建设单位应当查明城镇公共排水与污水处理设施信息，与施工单位、城镇公共排水与污水处理设施维护运营单位共同制定设施保护方案，并采取相应的安全防护措施。
-/

/- 公共设施保护范围内的资料核查与会同编制程序。在保护范围内从事可能影响设施的活动，触发建设单位查明设施信息及会同施工单位、维护运营单位制定保护方案的程序。 -/
def protectionProcedureApplies (withinProtectionArea mayAffectFacility : Bool) : Bool :=
  withinProtectionArea && mayAffectFacility

def protectionProcedureSatisfied (withinProtectionArea mayAffectFacility informationChecked
    constructionUnitInPlan contractorInPlan operatorInPlan : Bool) : Bool :=
  !(protectionProcedureApplies withinProtectionArea mayAffectFacility) ||
    (informationChecked && constructionUnitInPlan && contractorInPlan && operatorInPlan)

theorem coveredActivityRequiresInformationAndJointPlan
    (informationChecked constructionUnitInPlan contractorInPlan operatorInPlan : Bool) :
    protectionProcedureSatisfied true true informationChecked constructionUnitInPlan contractorInPlan operatorInPlan =
      (informationChecked && constructionUnitInPlan && contractorInPlan && operatorInPlan) := rfl

example : protectionProcedureSatisfied true true true true true true = true := rfl
example : protectionProcedureSatisfied true true true true true false = false := rfl
example : protectionProcedureSatisfied true true false true true true = false := rfl

/- 原文
第四十一条　任何单位和个人不得从事下列危害城镇公共排水与污水处理设施安全的活动：
（一）损毁、盗窃城镇公共排水与污水处理设施；
（二）穿凿、堵塞城镇公共排水与污水处理设施；
（三）向城镇公共排水与污水处理设施排放或者倾倒剧毒、易燃易爆、腐蚀性废液和废渣；
（四）向城镇公共排水与污水处理设施倾倒垃圾、渣土、施工泥浆、沙浆、混凝土浆等废弃物；
（五）建设占压城镇公共排水与污水处理设施的建筑物、构筑物或者其他设施；
（六）其他危及城镇公共排水与污水处理设施安全的活动。
-/

/- 第四、五项所列行为。禁止向城镇公共排水与污水处理设施倾倒第四项所列废弃物，以及建设占压该设施的建筑物、构筑物或其他设施。 -/
def prohibitedDumpingOrBuilding (publicUrbanFacility listedWasteDumping encroachingConstruction : Bool) : Bool :=
  publicUrbanFacility && (listedWasteDumping || encroachingConstruction)

theorem listedWasteDumpingIsProhibited (encroachingConstruction : Bool) :
    prohibitedDumpingOrBuilding true true encroachingConstruction = true := rfl

example : prohibitedDumpingOrBuilding true false true = true := rfl
example : prohibitedDumpingOrBuilding true false false = false := rfl

/- 原文
第四十九条　农户自建的生活污水处理设施由产权所有人或者使用人自行管理，负责做好户用化粪池、接户管道、清淘井等设施设备的日常管理维护和安全防护。
-/

/- 农户自建设施日常管理维护责任。农户自建生活污水处理设施的日常管理维护由产权所有人或者使用人负责。 -/
def householdMaintenanceResponsible (householdBuilt owner user : Bool) : Bool :=
  householdBuilt && (owner || user)

theorem ownersAndUsersQualifyForHouseholdMaintenance :
    householdMaintenanceResponsible true true false = true ∧
    householdMaintenanceResponsible true false true = true := ⟨rfl, rfl⟩

example : householdMaintenanceResponsible true true true = true := rfl
example : householdMaintenanceResponsible true false false = false := rfl
example : householdMaintenanceResponsible false true false = false := rfl

end LocalLaw.«广东省».«云浮市».«云浮市排水与污水处理条例»
