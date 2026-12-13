import Std

/- 《成都市城市景观风貌保护条例》
成都市人民代表大会常务委员会 · 索引公布日 2019-05-30，施行日 2019-08-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
-/

namespace LocalLaw.«四川省».«成都市».«成都市城市景观风貌保护条例»

/- 原文
第四十六条　成都历史城区实施建设用地强度分区保护，降低开发强度、降低建筑尺度、降低人口密度，保持历史文化风貌。
-/

/- 历史城区强度分区保护。实行用地强度分区保护并降低开发建筑尺度和人口密度以保持历史风貌 -/
def historicCityDensityManagement (historicalUrbanArea zonedDevelopmentIntensity reducedDevelopmentIntensity reducedBuildingScale reducedPopulationDensity : Bool) : Bool :=
  historicalUrbanArea && zonedDevelopmentIntensity && reducedDevelopmentIntensity && reducedBuildingScale && reducedPopulationDensity

theorem historicCityDensityManagementBoundary :
    historicCityDensityManagement true true true true true = true ∧ historicCityDensityManagement true true true true false = false := by decide

example : historicCityDensityManagement true true true true true = true := by decide
example : historicCityDensityManagement true true true true false = false := by decide

end LocalLaw.«四川省».«成都市».«成都市城市景观风貌保护条例»
