import Std

/- 《大同市燃煤污染防治条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-03-27，施行日 2019-06-01
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e
-/

namespace LocalLaw.«山西省».«大同市».«大同市燃煤污染防治条例»

/- 原文
第十九条　市人民政府应当依据重污染天气预警预报，及时发布预警信息，根据应急需要，可以采取责令有关燃煤企业停止生产或者限制生产等应急措施。
-/

/- 重污染天气预警与燃煤企业应急措施。市政府根据预警预报负有及时发布预警信息的义务，停止或限制有关燃煤企业生产的措施则依应急需要选择 -/
inductive CoalResponse where
  | warning
  | haltProduction
  | limitProduction

/-- 各措施在本条中的适用条件。预警发布为义务，生产管控为可选措施。 -/
def coalResponseApplies (forecast emergencyNeed : Bool) : CoalResponse → Bool
  | .warning => forecast
  | .haltProduction | .limitProduction => emergencyNeed

theorem forecast_without_need_requires_warning :
    coalResponseApplies true false .warning = true ∧
    coalResponseApplies true false .haltProduction = false ∧
    coalResponseApplies true false .limitProduction = false := by decide

example : coalResponseApplies true true .haltProduction = true := by decide
example : coalResponseApplies true false .limitProduction = false := by decide

end LocalLaw.«山西省».«大同市».«大同市燃煤污染防治条例»
