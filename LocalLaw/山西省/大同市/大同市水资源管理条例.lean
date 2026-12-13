import Std

/- 《大同市水资源管理条例》
大同市人民代表大会常务委员会 · 索引公布日 2023-09-27，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
-/

namespace LocalLaw.«山西省».«大同市».«大同市水资源管理条例»

/- 原文
第十七条　市、县（区）人民政府水行政主管部门根据本地区用水状况、水中长期供求规划，制定年度取用水计划，实行用水总量控制。
-/

/- 年度取用水计划和总量控制。水行政主管部门根据本地区用水状况和水中长期供求规划制定年度取用水计划，并实行总量控制 -/
def fulfillsAnnualWaterPlanning (usesLocalWaterConditions usesSupplyDemandPlan
    makesAnnualPlan controlsTotalUse : Bool) : Bool :=
  usesLocalWaterConditions && usesSupplyDemandPlan && makesAnnualPlan && controlsTotalUse

theorem missingSupplyDemandBasis (usesLocalWaterConditions makesAnnualPlan controlsTotalUse : Bool) :
    fulfillsAnnualWaterPlanning usesLocalWaterConditions false makesAnnualPlan controlsTotalUse =
      false := by
  cases usesLocalWaterConditions <;> rfl

example : fulfillsAnnualWaterPlanning true true true true = true := rfl
example : fulfillsAnnualWaterPlanning true false true true = false := rfl
example : fulfillsAnnualWaterPlanning true true true false = false := rfl

end LocalLaw.«山西省».«大同市».«大同市水资源管理条例»
