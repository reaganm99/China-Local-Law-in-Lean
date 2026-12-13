import Std

/- 《乌鲁木齐市机动车停车场管理条例》
乌鲁木齐市人民代表大会常务委员会 · 索引公布日 2011-12-14，施行日 2012-02-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市机动车停车场管理条例»

/- 原文
第二十二条　公共停车场禁止停放无号牌机动车以及装载易燃、易爆、有毒、有害等危险物品或其他违禁物品的车辆。
-/

/- 公共停车场无牌及危险货物车辆禁停。无号牌机动车和装载列举危险品或其他违禁品的车辆不得停在公共停车场 -/
def publicParkingRestriction (publicParking motorVehicle noPlate listedDangerousOrProhibitedCargo : Bool) : Bool :=
  publicParking && ((motorVehicle && noPlate) || listedDangerousOrProhibitedCargo)

theorem publicParkingRestrictionBoundary :
    publicParkingRestriction true true true true = true ∧ publicParkingRestriction false true true true = false := by decide

example : publicParkingRestriction true true true true = true := by decide
example : publicParkingRestriction false true true true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市机动车停车场管理条例»
