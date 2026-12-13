import Std

/- 《四平市市区饮用水水源地保护条例》
四平市人民代表大会常务委员会 · 索引公布日 2026-10-13，施行日 2026-10-13
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97
-/

namespace LocalLaw.«吉林省».«四平市».«四平市市区饮用水水源地保护条例»

/- 原文
第二条　本条例适用于市区饮用水水源地保护及相关管理活动。
前款所称市区饮用水水源地，是指为市区居民提供生活用水的在用、备用和规划中的地表水水源地，包括二龙山水库、山门水库和下三台水库等饮用水水源地。
-/

/- 市区饮用水水源地的定义。为市区居民提供生活用水的在用、备用及规划中的地表水水源地属于定义范围 -/
inductive WaterSourceStage where
  | inUse | reserve | planned | other

def isUrbanDrinkingWaterSource (surfaceWater servesUrbanDomesticWaterNeeds : Bool)
    (stage : WaterSourceStage) : Bool :=
  surfaceWater && servesUrbanDomesticWaterNeeds &&
    (match stage with
    | .inUse | .reserve | .planned => true
    | .other => false)

theorem sourceScopeRequiresSurfaceWater (servesUrbanDomesticWaterNeeds : Bool)
    (stage : WaterSourceStage) :
    isUrbanDrinkingWaterSource false servesUrbanDomesticWaterNeeds stage = false := by
  rfl

example : isUrbanDrinkingWaterSource true true .reserve = true := by decide
example : isUrbanDrinkingWaterSource true true .planned = true := by decide
example : isUrbanDrinkingWaterSource true false .inUse = false := by decide
example : isUrbanDrinkingWaterSource true true .other = false := by decide

end LocalLaw.«吉林省».«四平市».«四平市市区饮用水水源地保护条例»


/- 《四平市市区饮用水水源地保护条例》
四平市人民代表大会常务委员会 · 索引公布日 2026-10-13，施行日 2026-10-13
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97
-/

namespace LocalLaw.«吉林省».«四平市».«四平市市区饮用水水源地保护条例».Extra23

/- 原文
第二十三条　本条例未规定的水源地保护措施、监管责任及法律责任，适用有关法律法规的规定。
-/

/- 水源地保护事项的法律补充适用。条例未规定的保护措施、监管责任或法律责任，依有关法律法规 -/
def supplementaryWaterProtectionLawApplies (unaddressedByRegulation protectionMeasure supervisoryDuty legalLiability : Bool) : Bool :=
  unaddressedByRegulation && (protectionMeasure || supervisoryDuty || legalLiability)

theorem supplementaryWaterProtectionLawAppliesBoundary :
    supplementaryWaterProtectionLawApplies true true true true = true ∧ supplementaryWaterProtectionLawApplies false true true true = false := by decide

example : supplementaryWaterProtectionLawApplies true true true true = true := by decide
example : supplementaryWaterProtectionLawApplies false true true true = false := by decide

end LocalLaw.«吉林省».«四平市».«四平市市区饮用水水源地保护条例».Extra23
