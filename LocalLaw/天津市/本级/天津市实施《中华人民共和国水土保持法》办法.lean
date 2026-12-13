import Std

/- 《天津市实施《中华人民共和国水土保持法》办法》
天津市人民代表大会常务委员会 · 索引公布日 2018-12-14，施行日 2018-12-14
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f
-/

namespace LocalLaw.«天津市».«本级».«天津市实施《中华人民共和国水土保持法》办法»

/- 原文
第二十二条　生产建设项目在建设过程中发生的水土保持费用，从基本建设投资中列支；在生产过程中发生的水土保持费用，从企业成本费用中列支。
-/

/- 水土保持费用分类列支。建设过程中列基本建设投资，生产过程中列企业成本 -/
def soilWaterConservationExpenseSource (constructionStage capitalConstructionInvestment productionStage enterpriseOperatingCost : Bool) : Bool :=
  (constructionStage && capitalConstructionInvestment) || (productionStage && enterpriseOperatingCost)

theorem soilWaterConservationExpenseSourceBoundary :
    soilWaterConservationExpenseSource true true true true = true ∧ soilWaterConservationExpenseSource true false true false = false := by decide

example : soilWaterConservationExpenseSource true true true true = true := by decide
example : soilWaterConservationExpenseSource true false true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市实施《中华人民共和国水土保持法》办法»
