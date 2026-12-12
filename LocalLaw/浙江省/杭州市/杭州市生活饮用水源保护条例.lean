import Std

/- 《杭州市生活饮用水源保护条例》
杭州市人民代表大会常务委员会 · 索引公布日 2026-10-13，施行日 2026-10-13
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7dfdade2e53
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市生活饮用水源保护条例»

/- 原文
第二条　本条例适用于杭州市行政区域内生活饮用水水源的保护工作。
-/

/- 条例适用范围。适用于杭州市行政区域内生活饮用水水源的保护工作。 -/
abbrev article2Applies (withinHangzhou drinkingWaterSourceProtection : Bool) : Prop :=
  withinHangzhou = true ∧ drinkingWaterSourceProtection = true

theorem article2_scope_conditions {withinHangzhou drinkingWaterSourceProtection : Bool}
    (h : article2Applies withinHangzhou drinkingWaterSourceProtection) :
    withinHangzhou = true ∧ drinkingWaterSourceProtection = true := h

example : article2Applies true true := by decide
example : ¬ article2Applies false true := by decide
example : ¬ article2Applies true false := by decide

/- 原文
第三条　本条例所称的生活饮用水水源（以下简称饮用水源），是指在本市行政区域内集中式供水的江河、湖泊、溪潭、水库、涵渠等生活饮用水地表水水源和地下水水源。
本条例所称集中式供水，是指自来水供水企业以公共供水系统向居（村）民提供生活饮用水和用水单位以其自行建设的供水系统向本单位提供生活饮用水的供水方式。
-/

/- 生活饮用水水源和集中式供水的定义。市内的生活饮用地表水、地下水水源须用于集中式供水。集中式供水可以是供水企业经公共系统向居（村）民供水，也可以是用水单位经自建系统向本单位供水。 -/
inductive Article3SupplyRoute where
  | enterpriseViaPublicSystemToResidents
  | organizationViaOwnSystemToItself
  | other

inductive Article3SourceKind where
  | domesticDrinkingSurfaceWater
  | domesticDrinkingGroundwater
  | other

def article3IsCentralSupply : Article3SupplyRoute → Bool
  | .enterpriseViaPublicSystemToResidents => true
  | .organizationViaOwnSystemToItself => true
  | .other => false

def article3IsDrinkingSource (withinHangzhou : Bool) (route : Article3SupplyRoute) :
    Article3SourceKind → Bool
  | .domesticDrinkingSurfaceWater | .domesticDrinkingGroundwater =>
      withinHangzhou && article3IsCentralSupply route
  | .other => false

theorem article3_central_supply_routes :
    article3IsCentralSupply .enterpriseViaPublicSystemToResidents = true ∧
    article3IsCentralSupply .organizationViaOwnSystemToItself = true ∧
    article3IsCentralSupply .other = false := by decide

example :
    article3IsDrinkingSource true .enterpriseViaPublicSystemToResidents
      .domesticDrinkingSurfaceWater = true := rfl
example :
    article3IsDrinkingSource true .organizationViaOwnSystemToItself
      .domesticDrinkingGroundwater = true := rfl
example :
    article3IsDrinkingSource true .other .domesticDrinkingGroundwater = false := rfl

end LocalLaw.«浙江省».«杭州市».«杭州市生活饮用水源保护条例»
