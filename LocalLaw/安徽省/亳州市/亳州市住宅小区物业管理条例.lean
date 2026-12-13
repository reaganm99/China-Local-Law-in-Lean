import Std

/- 《亳州市住宅小区物业管理条例》
亳州市人民代表大会常务委员会 · 索引公布日 2026-06-05，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
-/

namespace LocalLaw.«安徽省».«亳州市».«亳州市住宅小区物业管理条例»

/- 原文
第二十五条　物业服务企业被解聘、不再续聘或者退出物业管理区域时，业主大会未选聘到新物业服务企业，经业主委员会申请，街道办事处（乡镇人民政府）应当指导、监督居（村）民委员会实施环境卫生、秩序维护、电梯运行等应急物业服务，费用由业主承担。
-/

/- 应急物业服务的启动及费用。原物业服务企业被解聘、不再续聘或者退出管理区域，业主大会未选聘到新企业且业委会提出申请时，街道办事处或乡镇人民政府应指导、监督居委会或村委会实施应急物业服务，业主承担费用。 -/
def emergencyServiceDuties
    (dismissed notRenewed withdrew newEnterpriseSelected committeeApplied : Bool) : Bool × Bool :=
  let triggered := (dismissed || notRenewed || withdrew) &&
    !newEnterpriseSelected && committeeApplied
  (triggered, triggered)

theorem anyDepartureTriggersEmergencyServiceDuties (dismissed notRenewed withdrew : Bool)
    (hDeparture : (dismissed || notRenewed || withdrew) = true) :
    emergencyServiceDuties dismissed notRenewed withdrew false true = (true, true) := by
  simp [emergencyServiceDuties, hDeparture]

example : emergencyServiceDuties false true false false true = (true, true) := by decide
example : emergencyServiceDuties true false false true true = (false, false) := by decide
example : emergencyServiceDuties false false true false false = (false, false) := by decide

end LocalLaw.«安徽省».«亳州市».«亳州市住宅小区物业管理条例»
