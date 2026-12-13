import Std

/- 《成都市公园条例》
成都市人民代表大会常务委员会 · 施行日 2006-09-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
-/

namespace LocalLaw.«四川省».«成都市».«成都市公园条例»

/- 原文
第三十条　防火区、禁烟区和禁止游泳、钓鱼等区域应设置明显的禁止标志。
-/

/- 限制区域禁止标识义务。防火、禁烟、禁止游泳或钓鱼等区域设置明显禁止标志 -/
def parkRestrictedAreaSigns (fireProtectionZone smokeFreeZone swimmingOrFishingProhibitedZone prominentProhibitionSign : Bool) : Bool :=
  (fireProtectionZone || smokeFreeZone || swimmingOrFishingProhibitedZone) && prominentProhibitionSign

theorem parkRestrictedAreaSignsBoundary :
    parkRestrictedAreaSigns true true true true = true ∧ parkRestrictedAreaSigns true true true false = false := by decide

example : parkRestrictedAreaSigns true true true true = true := by decide
example : parkRestrictedAreaSigns true true true false = false := by decide

/- 原文
第三十一条　除老年人、残疾人的自用轮椅和婴幼儿车外，其他车辆未经允许不得进入公园。
-/

/- 车辆入园批准与代步器具例外。老年残疾人自用轮椅及婴幼儿车除外，其余车辆未经允许不得入园 -/
def parkVehicleEntryRestrictions (vehicle entersPark authorized elderlyOrDisabledPersonalWheelchair babyCarriage : Bool) : Bool :=
  vehicle && entersPark && !authorized && !elderlyOrDisabledPersonalWheelchair && !babyCarriage

theorem parkVehicleEntryRestrictionsBoundary :
    parkVehicleEntryRestrictions true true false false false = true ∧ parkVehicleEntryRestrictions true true true false false = false := by decide

example : parkVehicleEntryRestrictions true true false false false = true := by decide
example : parkVehicleEntryRestrictions true true true false false = false := by decide

end LocalLaw.«四川省».«成都市».«成都市公园条例»
