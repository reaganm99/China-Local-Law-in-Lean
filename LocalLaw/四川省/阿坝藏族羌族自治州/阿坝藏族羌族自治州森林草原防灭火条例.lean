import Std

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
阿坝藏族羌族自治州人民代表大会常务委员会 · 索引公布日 2021-01-29，施行日 2021-02-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
-/

namespace LocalLaw.«四川省».«阿坝藏族羌族自治州».«阿坝藏族羌族自治州森林草原防灭火条例»

/- 原文
第五条　自治州、县（市）人民政府应当将森林草原防灭火基础设施建设纳入国民经济和社会发展规划及年度工作计划，将森林草原火灾预防、扑救、装备和队伍建设等防灭火经费列入本级预算。
-/

/- 自治州、县（市）人民政府的规划和预算义务。基础设施建设应列入发展规划和年度工作计划，防灭火经费应列入本级预算 -/
def planningAndBudget (developmentPlan annualPlan ownBudget : Bool) : Bool :=
  developmentPlan && annualPlan && ownBudget

theorem missingAnnualPlan (developmentPlan ownBudget : Bool) :
    planningAndBudget developmentPlan false ownBudget = false := by
  cases developmentPlan <;> rfl

example : planningAndBudget true true true = true := by decide
example : planningAndBudget true true false = false := by decide

/- 原文
第七条　自治州、县（市）人大常委会应当加强同级人民政府森林草原防灭火工作监督。乡（镇）人民政府应当每年向乡（镇）人民代表大会报告森林草原防灭火工作情况。
-/

/- 乡（镇）人民政府年度报告。每年向乡（镇）人民代表大会报告工作情况 -/
def annualTownshipReport (everyYear toTownshipCongress : Bool) : Bool :=
  everyYear && toTownshipCongress

theorem incorrectReportRecipient (everyYear : Bool) :
    annualTownshipReport everyYear false = false := by
  cases everyYear <;> rfl

example : annualTownshipReport true true = true := by decide
example : annualTownshipReport false true = false := by decide

end LocalLaw.«四川省».«阿坝藏族羌族自治州».«阿坝藏族羌族自治州森林草原防灭火条例»
