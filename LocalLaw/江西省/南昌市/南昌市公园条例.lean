import Std

/- 《南昌市公园条例》
南昌市人民代表大会常务委员会 · 索引公布日 2019-12-16，施行日 2019-12-16
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市公园条例»

/- 原文
第二十四条　除老、幼、病、残者代步用的非机动车外，其他车辆未经公园经营管理单位同意不得进入公园。
-/

/- 未经同意的车辆入园禁令及代步车例外。未经公园经营管理单位同意车辆不得入园，老幼病残者代步非机动车除外 -/
def parkEntryVehicleBan (parkEntry vehicle parkManagerConsent nonMotorizedVehicle mobilityAidForCoveredPerson : Bool) : Bool :=
  parkEntry && vehicle && !parkManagerConsent && !(nonMotorizedVehicle && mobilityAidForCoveredPerson)

theorem parkEntryVehicleBanBoundary :
    parkEntryVehicleBan true true false true false = true ∧ parkEntryVehicleBan true true true true false = false := by decide

example : parkEntryVehicleBan true true false true false = true := by decide
example : parkEntryVehicleBan true true true true false = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市公园条例»
