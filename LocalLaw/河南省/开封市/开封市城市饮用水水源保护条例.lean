import Std

/- 《开封市城市饮用水水源保护条例》
开封市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
-/

namespace LocalLaw.«河南省».«开封市».«开封市城市饮用水水源保护条例»

/- 原文
第三十一条　卫生健康部门负责对城市饮用水水源保护区影响饮用水水质的卫生防疫和饮用水安全卫生的监督管理。
-/

/- 城市饮用水水源保护区内的卫生监督管理职责。卫生健康部门承担影响饮用水水质的卫生防疫和饮用水安全卫生两项监督管理职责。 -/
def meetsHealthDepartmentOversight (inSourceProtectionZone
    qualityRelatedSanitaryOversight drinkingWaterSanitaryOversight : Bool) : Bool :=
  !inSourceProtectionZone || (qualityRelatedSanitaryOversight && drinkingWaterSanitaryOversight)

theorem sourceZoneRequiresQualityRelatedOversight (drinkingWaterSanitaryOversight : Bool) :
    meetsHealthDepartmentOversight true false drinkingWaterSanitaryOversight = false := by rfl

example : meetsHealthDepartmentOversight true true true = true := by decide
example : meetsHealthDepartmentOversight true true false = false := by decide

end LocalLaw.«河南省».«开封市».«开封市城市饮用水水源保护条例»
