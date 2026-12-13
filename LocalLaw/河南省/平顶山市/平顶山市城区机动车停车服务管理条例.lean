import Std

/- 《平顶山市城区机动车停车服务管理条例》
平顶山市人民代表大会常务委员会 · 索引公布日 2025-10-28，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
-/

namespace LocalLaw.«河南省».«平顶山市».«平顶山市城区机动车停车服务管理条例»

/- 原文
第十七条　经营性停车场免费停车时间不少于三十分钟，路内收费停车泊位免费停车时间不少于六十分钟。
军车和执行公务的警车、消防车、救护车、救援抢险车、行政执法车等以及残疾人专用机动车实行免费停放。
-/

/- 两类收费停车设施及法定免费车辆。经营性停车场免费时段最低三十分钟，路内收费泊位最低六十分钟，法定免费车辆免收停车费。 -/
inductive ParkingFacility where
  | commercialLot
  | paidOnStreet

def meetsMinimumFreeTime (facility : ParkingFacility) (minutes : Nat) : Bool :=
  match facility with
  | .commercialLot => decide (30 ≤ minutes)
  | .paidOnStreet => decide (60 ≤ minutes)

def parkingFeeAllowed (legallyExempt : Bool) (parkedMinutes freeMinutes : Nat) : Bool :=
  !legallyExempt && decide (freeMinutes < parkedMinutes)

theorem fortyFiveMinutesDistinguishFacilities :
    meetsMinimumFreeTime .commercialLot 45 = true ∧
    meetsMinimumFreeTime .paidOnStreet 45 = false := by decide

example : meetsMinimumFreeTime .paidOnStreet 60 = true := by decide
example : meetsMinimumFreeTime .commercialLot 29 = false := by decide
example : parkingFeeAllowed true 90 30 = false := by decide
example : parkingFeeAllowed false 90 30 = true := by decide

end LocalLaw.«河南省».«平顶山市».«平顶山市城区机动车停车服务管理条例»
