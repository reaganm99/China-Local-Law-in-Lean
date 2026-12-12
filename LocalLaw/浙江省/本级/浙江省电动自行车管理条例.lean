import Std

/- 《浙江省电动自行车管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-05-15，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216
-/

namespace LocalLaw.«浙江省».«本级».«浙江省电动自行车管理条例»

/- 原文
第十三条　在非机动车道上划设机动车停车位(包括限时停车位）的，余留的非机动车道的宽度不得小于一点五米，但划设机动车临时上下客的车位除外。
大型车辆通行频繁的道路，应当在机动车右转弯位置设置右转弯导向线和危险警示区，防止大型车辆右转弯时与电动自行车发生刮擦、碾压等安全事故。
农村公路交通事故多发路段、路口，应当设置减速标线、右转弯导向线、让行标志、减速标志、爆闪灯等标线、标志和设施。
-/

/- 非机动车道内划设机动车停车位的剩余宽度。机动车停车位含限时停车位，划设后剩余宽度至少150厘米，临时上下客车位除外 -/
inductive MotorVehicleParkingSpace where
  | ordinary
  | timeLimited
  | temporaryPassengerPickupOrDropoff
  deriving DecidableEq

def meetsRemainingLaneWidthRule (space : MotorVehicleParkingSpace) (remainingCm : Nat) : Bool :=
  space == .temporaryPassengerPickupOrDropoff || decide (150 ≤ remainingCm)

theorem parkingWidthBoundaryAndException :
    meetsRemainingLaneWidthRule .timeLimited 149 = false ∧
    meetsRemainingLaneWidthRule .timeLimited 150 = true ∧
    meetsRemainingLaneWidthRule .temporaryPassengerPickupOrDropoff 149 = true := by decide

example : meetsRemainingLaneWidthRule .ordinary 151 = true := by decide
example : meetsRemainingLaneWidthRule .ordinary 149 = false := by decide

/- 原文
第十八条　禁止实施下列改装、拼装、加装电动自行车的行为：
（一）拆除或者改变电动自行车限速装置，导致最高时速超过强制性国家标准的；
（二）改变电动机、蓄电池组等影响车辆安全性能的部件的；
（三）拼装电动自行车或者将无动力装置的非机动车加装动力装置的；
（四）加装座位、车篷、车厢、支架等改变外形结构影响驾驶安全的装置的。
禁止驾驶具有前款所列情形之一的电动自行车上道路行驶。
-/

/- 四类禁止行为及具有相应情形的电动自行车上道路行驶。限速装置拆改导致超标、改变安全性能部件、拼装或给无动力非机动车加装动力、加装改变外形结构并影响驾驶安全的装置，任一情形即可触发上道路行驶禁令 -/
structure ElectricBicycleChanges where
  limiterRemovedOrAltered : Bool
  topSpeedExceedsMandatoryStandardAsResult : Bool
  changedSafetyRelevantComponent : Bool
  assembledElectricBicycle : Bool
  addedPowerToUnpoweredNonMotorVehicle : Bool
  addedDeviceChangingStructureAndAffectingDrivingSafety : Bool

def prohibitedModificationPresent (changes : ElectricBicycleChanges) : Bool :=
  (changes.limiterRemovedOrAltered && changes.topSpeedExceedsMandatoryStandardAsResult) ||
  changes.changedSafetyRelevantComponent || changes.assembledElectricBicycle ||
  changes.addedPowerToUnpoweredNonMotorVehicle ||
  changes.addedDeviceChangingStructureAndAffectingDrivingSafety

def prohibitedRoadUse (changes : ElectricBicycleChanges) (drivenOnRoad : Bool) : Bool :=
  drivenOnRoad && prohibitedModificationPresent changes

theorem speedLimiterBranchProhibitsRoadUse (component assembled power device : Bool) :
    prohibitedRoadUse ⟨true, true, component, assembled, power, device⟩ true = true := by rfl

example : prohibitedRoadUse ⟨false, false, false, false, true, false⟩ true = true := by decide
example : prohibitedRoadUse ⟨true, false, false, false, false, false⟩ true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省电动自行车管理条例»
