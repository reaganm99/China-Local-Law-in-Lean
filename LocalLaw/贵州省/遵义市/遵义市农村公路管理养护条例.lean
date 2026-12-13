import Std

/- 《遵义市农村公路管理养护条例》
遵义市人民代表大会常务委员会 · 索引公布日 2025-08-13，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
-/

namespace LocalLaw.«贵州省».«遵义市».«遵义市农村公路管理养护条例»

/- 原文
第二十条　县级人民政府交通运输主管部门或者乡镇人民政府（街道办事处）可以根据保护的需要，在乡道、村道、组道出入口设置必要的限高、限宽设施，但是不得影响消防和卫生急救等应急通行需要，不得向通行车辆收费。
县级人民政府交通运输主管部门可以在农村公路的重要路段和节点，经过法制和技术审核，合理设置符合国家标准的电子技术监控设备，并向社会公布设置地点，在醒目处设置告知标志。
-/

/- 乡道、村道、组道出入口限高限宽设施。对适格机关基于保护需要设置的设施，核对不妨碍应急通行、不收费。 -/
def clearanceFacilityConditions (authorized protectiveNeed obstructsEmergency charges : Bool) : Bool :=
  authorized && protectiveNeed && !(obstructsEmergency || charges)
theorem charging_disqualifies_clearance_facility : clearanceFacilityConditions true true false true = false := rfl
example : clearanceFacilityConditions true true false false = true := rfl
example : clearanceFacilityConditions true true true false = false := rfl

/- 原文
第二十五条　农村公路养护采取日常养护和养护工程相结合的方式进行。
日常养护包括日常保养和日常维修。
养护工程包括预防养护工程、修复养护工程、专项养护和应急养护工程。
-/

/- 养护类型。区分日常养护与养护工程，按列举判定是否属养护工程。 -/
inductive Maintenance where
  | routineCare | routineRepair | preventive | restorative | special | emergency
def isMaintenanceProject : Maintenance → Bool
  | .routineCare | .routineRepair => false
  | _ => true
theorem emergency_maintenance_is_project : isMaintenanceProject .emergency = true := rfl
example : isMaintenanceProject .restorative = true := rfl
example : isMaintenanceProject .routineRepair = false := rfl

end LocalLaw.«贵州省».«遵义市».«遵义市农村公路管理养护条例»
