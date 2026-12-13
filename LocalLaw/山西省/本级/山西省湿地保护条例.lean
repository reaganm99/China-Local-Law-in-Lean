import Std

/- 《山西省湿地保护条例》
山西省人民代表大会常务委员会 · 索引公布日 2023-04-01，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
-/

namespace LocalLaw.«山西省».«本级».«山西省湿地保护条例»

/- 原文
第十二条　湿地符合下列条件之一，并且面积二十公顷以上的，可以认定为省级重要湿地：
（一）国家和本省重点保护野生动植物集中分布的；
（二）国家级、省级湿地类型自然保护区和湿地公园的；
（三）鸟类集中繁殖地、越冬地、迁徙停歇地的；
（四）鱼类等水生动物产卵场、索饵场、越冬场和洄游通道的；
（五）位于河流及其源头区或者其他重要水源地，具有重要生态功能和生态价值的；
（六）其他具有特殊保护价值的。
-/

/- 认定门槛及备选条件。面积至少二十公顷且符合任一列举条件，可以认定为省级重要湿地 -/
def meetsProvincialWetlandCriteria (areaHectares : Rat)
    (protectedSpecies reserveOrPark birdHabitat aquaticHabitat importantWaterSource specialValue : Bool) :
    Bool :=
  decide (20 ≤ areaHectares) &&
    (protectedSpecies || reserveOrPark || birdHabitat || aquaticHabitat ||
      importantWaterSource || specialValue)

theorem area_below_twenty_precludes_recognition (areaHectares : Rat)
    (protectedSpecies reserveOrPark birdHabitat aquaticHabitat importantWaterSource specialValue : Bool)
    (h : areaHectares < 20) :
    meetsProvincialWetlandCriteria areaHectares protectedSpecies reserveOrPark birdHabitat
      aquaticHabitat importantWaterSource specialValue = false := by
  simp [meetsProvincialWetlandCriteria, Rat.not_le.mpr h]

example : meetsProvincialWetlandCriteria 20 false false false false false true = true := by decide
example : meetsProvincialWetlandCriteria (19.5) true false false false false false = false := by decide +kernel

/- 原文
第十八条　一般湿地的名录以及范围由设区的市、县级人民政府或者县级以上人民政府授权的部门发布，并报省人民政府林业草原主管部门备案。
-/

/- 一般湿地名录和范围的发布与备案。设区的市政府、县级政府或县级以上政府授权的部门发布名录和范围，并报省人民政府林业草原主管部门备案 -/
def completesWetlandPublication (cityWithDistricts countyGovernment authorizedDepartment
    filedWithProvincialForestryAndGrasslandAuthority : Bool) : Bool :=
  (cityWithDistricts || countyGovernment || authorizedDepartment) &&
    filedWithProvincialForestryAndGrasslandAuthority

theorem authorized_publication_still_requires_filing
    (cityWithDistricts countyGovernment authorizedDepartment : Bool)
    (h : completesWetlandPublication cityWithDistricts countyGovernment authorizedDepartment false = true) :
    False := by
  simp [completesWetlandPublication] at h

example : completesWetlandPublication false false true true = true := by decide
example : completesWetlandPublication false false false true = false := by decide +kernel

end LocalLaw.«山西省».«本级».«山西省湿地保护条例»
