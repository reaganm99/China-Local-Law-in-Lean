import Std

/- 《重庆市公园管理条例》
重庆市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
-/

namespace LocalLaw.«重庆市».«本级».«重庆市公园管理条例»

/- 原文
第二十六条　单位和个人在公园内举办大型游乐、展览等活动，应征得公园管理机构和城市园林绿化主管部门及公安等部门的同意，并依法办理有关手续。
-/

/- 公园内举办大型游乐、展览等活动。须经公园管理机构、城市园林绿化主管部门和公安等部门同意，并依法办理有关手续 -/
def meetsParkEventRequirements (parkApproval greeningApproval otherRequiredApprovals
    formalitiesCompleted : Bool) : Bool :=
  parkApproval && greeningApproval && otherRequiredApprovals && formalitiesCompleted

theorem approvalsDoNotReplaceParkEventFormalities (formalitiesCompleted : Bool) :
    meetsParkEventRequirements true true true formalitiesCompleted = formalitiesCompleted := by
  simp [meetsParkEventRequirements]

example : meetsParkEventRequirements true true true true = true := by decide
example : meetsParkEventRequirements true false true true = false := by decide

/- 原文
第二十八条　除老、幼、病、残者专用的代步车辆外，其他车辆未经公园管理机构许可不得进入公园。
-/

/- 车辆进入公园。老、幼、病、残者专用的代步车辆豁免本条许可要求，其余车辆未经公园管理机构许可不得进入 -/
def barredFromPark (dedicatedMobilityVehicle hasParkPermission : Bool) : Bool :=
  !dedicatedMobilityVehicle && !hasParkPermission

theorem dedicatedMobilityVehicleIsExempt (hasParkPermission : Bool) :
    barredFromPark true hasParkPermission = false := by
  simp [barredFromPark]

example : barredFromPark false false = true := by decide
example : barredFromPark false true = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市公园管理条例»
