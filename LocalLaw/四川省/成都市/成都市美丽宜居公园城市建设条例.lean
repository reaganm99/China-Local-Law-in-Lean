import Std

/- 《成都市美丽宜居公园城市建设条例》
成都市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
-/

namespace LocalLaw.«四川省».«成都市».«成都市美丽宜居公园城市建设条例»

/- 原文
第八条　本市依托以大熊猫国家公园为主体的自然保护地、生态廊道、天府绿道、天府蓝网以及全域公园体系等构建山水林田湖城为一体的生态基础。
-/

/- 生态基础的规划构成。以自然保护地及生态廊道、绿道、蓝网和全域公园体系构建一体生态基础 -/
def parkCityEcologicalNetwork (protectedNaturalAreas ecologicalCorridors greenways waterNetwork citywideParks : Bool) : Bool :=
  protectedNaturalAreas && ecologicalCorridors && greenways && waterNetwork && citywideParks

theorem parkCityEcologicalNetworkBoundary :
    parkCityEcologicalNetwork true true true true true = true ∧ parkCityEcologicalNetwork true true true true false = false := by decide

example : parkCityEcologicalNetwork true true true true true = true := by decide
example : parkCityEcologicalNetwork true true true true false = false := by decide

end LocalLaw.«四川省».«成都市».«成都市美丽宜居公园城市建设条例»
