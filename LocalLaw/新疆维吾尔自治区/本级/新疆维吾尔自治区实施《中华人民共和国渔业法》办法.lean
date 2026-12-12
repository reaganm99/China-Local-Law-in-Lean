import Std

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2018-09-21，施行日 2018-09-21
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国渔业法》办法»

/- 原文
第七条　水产养殖用水、用电应当列入计划。人工池塘养殖用水按粮食作物用水价格核定交纳水费，用电按农业电价交纳电费。
-/

/- 人工池塘养殖收费。水费按粮食作物用水价格核定，电费按农业电价交纳。 -/
def pondRatesComply (grainWaterRate agriculturalPowerRate : Bool) : Prop :=
  grainWaterRate = true ∧ agriculturalPowerRate = true

theorem electricityRateAloneInsufficient : ¬ pondRatesComply false true := by
  unfold pondRatesComply; decide

example : pondRatesComply true true := by unfold pondRatesComply; decide
example : ¬ pondRatesComply true false := by unfold pondRatesComply; decide

/- 原文
第十三条　自治区渔业行政主管部门应当根据捕捞量低于渔业资源增长量的原则，对渔业捕捞水域进行渔业资源的调查与评估，提出年度捕捞限额总量，报自治区人民政府批准后，下达捕捞限额。
-/

/- 年度捕捞限额下达程序。限额以捕捞量低于资源增长量为原则，经过调查评估和自治区政府批准后下达。 -/
def annualQuotaProcedureMet
    (catchAmount resourceGrowth : Nat) (assessed governmentApproved : Bool) : Prop :=
  catchAmount < resourceGrowth ∧ assessed = true ∧ governmentApproved = true

theorem equalCatchAndGrowthFailLimitPrinciple :
    ¬ annualQuotaProcedureMet 10 10 true true := by
  unfold annualQuotaProcedureMet; decide

example : annualQuotaProcedureMet 9 10 true true := by unfold annualQuotaProcedureMet; decide
example : ¬ annualQuotaProcedureMet 9 10 true false := by unfold annualQuotaProcedureMet; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国渔业法》办法»
