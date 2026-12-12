import Std

/- 《杭州市公共汽车客运管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2013-04-09
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市公共汽车客运管理条例»

/- 原文
第二十六条　禁止下列损害公共汽车客运服务设施或者影响其正常运行的行为:
（一）擅自拆除、迁移、占用客运服务设施；
（二）在线路站点沿道路前后三十米内停放非公交车辆、堆放物品；
（三）在电车触线净空高度内修建建（构）筑物或者其他设施；
（四）其他损害公共汽车客运服务设施或者影响其正常运行的行为。
利用公共汽车客运服务设施、车辆发布广告的，不得覆盖站牌标识和车辆运行标识，不得妨碍车辆行车、进出站观察视线，不得影响安全驾驶。
-/

/- 第二项。沿道路距站点不超过三十米时，不得停放非公交车辆或堆放物品 -/
def stationRestriction (distance : Nat) (nonBusParked goodsStored : Bool) : Bool :=
  decide (distance ≤ 30) && (nonBusParked || goodsStored)

theorem stationRestrictionOutside (distance : Nat) (vehicle goods : Bool)
    (h : 30 < distance) : stationRestriction distance vehicle goods = false := by
  simp [stationRestriction, Nat.not_le_of_gt h]

example : stationRestriction 30 true false = true := by decide
example : stationRestriction 30 false true = true := by decide
example : stationRestriction 31 true true = false := by decide
example : stationRestriction 15 false false = false := by decide

/- 原文
第四十条　装有空调设施的公共汽车营运时，驾驶员、乘务员应当按照规定开启空调设施。具体规定由道路运输管理机构制定。
除前款规定应当开启空调设施的情形外，驾驶员、乘务员应当开启车辆通风换气设施。
-/

/- 空调和通风设备开启义务。营运时有空调且按规定应开启的，开启空调，其余情形开启通风换气设施 -/
inductive CabinEquipment where
  | airConditioning
  | ventilation
  deriving DecidableEq

def requiredCabinEquipment (operating hasAC policyRequiresAC : Bool) :
    Option CabinEquipment :=
  if operating then
    some (if hasAC && policyRequiresAC then .airConditioning else .ventilation)
  else
    none

theorem ventilationWithoutAirConditioning (policyRequiresAC : Bool) :
    requiredCabinEquipment true false policyRequiresAC = some .ventilation := by
  rfl

example : requiredCabinEquipment true true true = some .airConditioning := by decide
example : requiredCabinEquipment true true false = some .ventilation := by decide
example : requiredCabinEquipment false true true = none := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市公共汽车客运管理条例»
