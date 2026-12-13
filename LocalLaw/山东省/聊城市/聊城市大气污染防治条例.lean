import Std

/- 《聊城市大气污染防治条例》
聊城市人民代表大会常务委员会 · 索引公布日 2026-07-27，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
-/

namespace LocalLaw.«山东省».«聊城市».«聊城市大气污染防治条例»

/- 原文
第二十二条　淘汰、拆除燃煤小锅炉、小型燃煤炉窑以及其他不能达到特别排放限值的燃用高污染燃料设施。
直接燃用煤、重油、渣油锅炉以及直接燃用生物质的锅炉，应当严格执行国家和省有关规定。
-/

/- 第一款。燃煤小锅炉、小型燃煤炉窑及未达到特别排放限值的其他高污染燃料设施纳入淘汰拆除。 -/
def removalRequired (smallCoalBoiler smallCoalFurnace highPollutionFuel meetsSpecialLimit : Bool) : Bool :=
  smallCoalBoiler || smallCoalFurnace || (highPollutionFuel && !meetsSpecialLimit)

theorem otherFacilityRemoval (highPollutionFuel meetsSpecialLimit : Bool) :
    removalRequired false false highPollutionFuel meetsSpecialLimit = true ↔
      highPollutionFuel = true ∧ meetsSpecialLimit = false := by
  cases highPollutionFuel <;> cases meetsSpecialLimit <;> decide

example : removalRequired true false true true = true := by decide
example : removalRequired false false true false = true := by decide
example : removalRequired false false true true = false := by decide

/- 原文
第二十三条　洗浴、理发、餐饮等服务行业、食品加工点和单位食堂应当使用清洁低碳能源作为燃料，不得使用煤炭、重油、渣油或者直接燃用生物质作为燃料。
-/

/- 第二十三条。服务行业、食品加工点和单位食堂使用清洁低碳能源，排除列明的禁用燃料。 -/
def fuelMeetsArticle (covered cleanLowCarbon coal heavyOil residualOil directBiomass : Bool) : Bool :=
  !covered || (cleanLowCarbon && !(coal || heavyOil || residualOil || directBiomass))

theorem coveredFuelRequirements (clean coal heavy residual biomass : Bool) :
    fuelMeetsArticle true clean coal heavy residual biomass = true ↔
      clean = true ∧ (coal || heavy || residual || biomass) = false := by
  cases clean <;> cases coal <;> cases heavy <;> cases residual <;> cases biomass <;> decide

example : fuelMeetsArticle true true false false false false = true := by decide
example : fuelMeetsArticle true false false false false true = false := by decide

end LocalLaw.«山东省».«聊城市».«聊城市大气污染防治条例»
