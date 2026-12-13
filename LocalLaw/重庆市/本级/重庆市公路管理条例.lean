import Std

/- 《重庆市公路管理条例》
重庆市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
-/

namespace LocalLaw.«重庆市».«本级».«重庆市公路管理条例»

/- 原文
第十五条　从事公路养护作业的单位应当符合国家规定的资质条件，按照国家和本市规定的技术规范和操作规程实施作业。
对乡道、村道实施日常养护，乡（镇）人民政府、街道办事处可以承包给前款规定以外的养护组织和个人。公路管理机构应当对养护组织和个人进行指导、培训。
公路养护作业人员应当统一穿着符合相关标准的反光安全标志服，公路养护作业车辆应当喷涂明显反光标志图案。
-/

/- 乡道、村道日常养护的承包例外。乡（镇）人民政府、街道办事处可将乡道、村道的日常养护承包给第一款规定以外的养护组织或个人 -/
def mayUseMaintenanceContractingException (authorizedAuthority townshipRoad villageRoad
    routineMaintenance : Bool) : Bool :=
  authorizedAuthority && (townshipRoad || villageRoad) && routineMaintenance

theorem nonRoutineMaintenanceIsOutsideContractingException
    (authorizedAuthority townshipRoad villageRoad : Bool) :
    mayUseMaintenanceContractingException authorizedAuthority townshipRoad villageRoad false
      = false := by
  simp [mayUseMaintenanceContractingException]

example : mayUseMaintenanceContractingException true false true true = true := by decide
example : mayUseMaintenanceContractingException true false false true = false := by decide

/- 原文
第三十五条　乡（镇）人民政府、街道办事处可以根据保护公路的需要，在乡道、村道的入口处设置必要的限高、限宽设施，但是，不得影响消防、卫生急救、抢险救灾等应急通行需要。
-/

/- 乡道、村道入口限高或限宽设施。乡（镇）人民政府、街道办事处可为保护公路在乡道、村道入口设置必要设施，但不得影响应急通行 -/
def mayInstallRoadRestriction (authorizedAuthority townshipEntrance villageEntrance
    necessaryForProtection affectsEmergencyAccess : Bool) : Bool :=
  authorizedAuthority && (townshipEntrance || villageEntrance) && necessaryForProtection &&
    !affectsEmergencyAccess

theorem emergencyAccessBarsRoadRestriction
    (authorizedAuthority townshipEntrance villageEntrance necessaryForProtection : Bool) :
    mayInstallRoadRestriction authorizedAuthority townshipEntrance villageEntrance
      necessaryForProtection true = false := by
  simp [mayInstallRoadRestriction]

example : mayInstallRoadRestriction true false true true false = true := by decide
example : mayInstallRoadRestriction true true false false false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市公路管理条例»
