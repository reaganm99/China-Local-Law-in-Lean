import Std

/- 《吐鲁番市城镇居民住宅小区电动车停放充电消防安全管理规定》
吐鲁番市人民代表大会常务委员会 · 索引公布日 2025-10-23，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8e1df196031
-/

namespace LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«吐鲁番市城镇居民住宅小区电动车停放充电消防安全管理规定»

/- 原文
第二条　本规定所称电动车，主要包括电动自行车、电动摩托车、电动三轮车、低速电动四轮车。
-/

/- 主要列举的电动车种类。电动自行车、电动摩托车、电动三轮车及低速电动四轮车为主要列举种类 -/
inductive VehicleKind where
  | electricBicycle | electricMotorcycle | electricTricycle | lowSpeedElectricFourWheeler | other
def explicitlyListedVehicle : VehicleKind → Bool
  | .electricBicycle | .electricMotorcycle | .electricTricycle | .lowSpeedElectricFourWheeler => true
  | .other => false

theorem listedThreeAndFourWheelVehicles : explicitlyListedVehicle .electricTricycle = true ∧ explicitlyListedVehicle .lowSpeedElectricFourWheeler = true := by decide

example : explicitlyListedVehicle .electricBicycle = true := by decide
example : explicitlyListedVehicle .other = false := by decide

end LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«吐鲁番市城镇居民住宅小区电动车停放充电消防安全管理规定»
