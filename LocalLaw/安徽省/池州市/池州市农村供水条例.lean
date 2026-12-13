import Std

/- 《池州市农村供水条例》
池州市人民代表大会常务委员会 · 索引公布日 2024-12-06，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
-/

namespace LocalLaw.«安徽省».«池州市».«池州市农村供水条例»

/- 原文
第九条　农村供水工程建设和运营符合规定条件的，享受有关优惠政策。
农村供水工程建设用地作为公益性项目，纳入市、县区年度建设用地计划，优先安排。
农村供水工程运行用电执行农业生产用电价格。
-/

/- 优惠政策、建设用地及运行用电。符合规定条件的工程建设和运营享受有关优惠政策。工程建设用地作为公益性项目列入市、县区年度建设用地计划并优先安排，运行用电执行农业生产用电价格。 -/
inductive LandArrangement where
  | publicInterestAnnualPlanWithPriority
  deriving DecidableEq

inductive PowerTariff where
  | agriculturalProduction
  deriving DecidableEq

def waterSupplyBenefits (constructionEligible operationEligible : Bool) :
    Bool × Bool × LandArrangement × PowerTariff :=
  (constructionEligible, operationEligible,
    .publicInterestAnnualPlanWithPriority, .agriculturalProduction)

theorem waterSupplyBenefits_preservesLandAndPower (construction operation : Bool) :
    (waterSupplyBenefits construction operation).2.2 =
      (LandArrangement.publicInterestAnnualPlanWithPriority, PowerTariff.agriculturalProduction) := by
  rfl

example : (waterSupplyBenefits true false).1 = true := by decide
example : (waterSupplyBenefits false true).1 = false := by decide

end LocalLaw.«安徽省».«池州市».«池州市农村供水条例»
