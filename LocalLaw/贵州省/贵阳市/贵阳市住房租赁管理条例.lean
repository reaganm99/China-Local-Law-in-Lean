import Std

/- 《贵阳市住房租赁管理条例》
贵阳市人民代表大会常务委员会 · 索引公布日 2026-09-28，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市住房租赁管理条例»

/- 原文
第九条　按间出租住房的，每间房间人均建筑面积不得低于五平方米，居住人具有法定赡养、抚养、扶养关系和医疗护理等特殊情况的除外。
按间出租住房的，每间房间安装独立式感烟火灾探测报警器、断路器（熔断器）和剩余电流动作保护器（漏电保护器），配备灭火器。
-/

/- 按间出租面积及安全设备。按间出租每人不少于五平方米，法定关系或医疗护理等特殊情形除外；仍须安装条文所列安全设备并配灭火器。 -/
def rentalRoomCompliance (rentedByRoom hasAreaException : Bool) (floorArea occupants : Nat)
    (smokeAlarm breakerOrFuse residualCurrentDevice extinguisher : Bool) : Bool :=
  !rentedByRoom || ((hasAreaException || decide (5 * occupants ≤ floorArea)) &&
    smokeAlarm && breakerOrFuse && residualCurrentDevice && extinguisher)
theorem rentalRoomAreaAndEquipmentIff (floorArea occupants : Nat)
    (smokeAlarm breakerOrFuse residualCurrentDevice extinguisher : Bool) :
    rentalRoomCompliance true false floorArea occupants smokeAlarm breakerOrFuse
      residualCurrentDevice extinguisher = true ↔
    5 * occupants ≤ floorArea ∧ smokeAlarm = true ∧ breakerOrFuse = true ∧
    residualCurrentDevice = true ∧ extinguisher = true := by
  simp [rentalRoomCompliance, Bool.and_eq_true, and_assoc]
example : rentalRoomCompliance true false 10 2 true true true true = true := by decide
example : rentalRoomCompliance true false 9 2 true true true true = false := by decide
example : rentalRoomCompliance true true 9 2 true true true false = false := by decide

end LocalLaw.«贵州省».«贵阳市».«贵阳市住房租赁管理条例»
