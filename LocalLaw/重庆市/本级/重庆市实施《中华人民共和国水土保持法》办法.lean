import Std

/- 《重庆市实施《中华人民共和国水土保持法》办法》
重庆市人民代表大会常务委员会 · 索引公布日 2018-07-26，施行日 2018-07-26
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
-/

namespace LocalLaw.«重庆市».«本级».«重庆市实施《中华人民共和国水土保持法》办法»

/- 原文
第三十四条　生产建设项目在建设过程中发生的水土保持费用，从基本建设投资中列支；在生产过程中发生的水土保持费用，从企业成本费用中列支。
-/

/- 水土保持费用列支。生产建设项目建设阶段发生的费用列基建投资，生产阶段发生的费用列企业成本。 -/
inductive ProjectPhase where
  | construction | production
inductive ConservationExpenseAccount where
  | capitalConstructionInvestment | enterpriseOperatingCost
  deriving DecidableEq
def conservationExpenseAccount : ProjectPhase → ConservationExpenseAccount
  | .construction => .capitalConstructionInvestment
  | .production => .enterpriseOperatingCost
theorem constructionConservationExpenseAllocation :
    conservationExpenseAccount .construction = .capitalConstructionInvestment := by rfl
example : conservationExpenseAccount .production = .enterpriseOperatingCost := by decide
example : conservationExpenseAccount .production ≠ .capitalConstructionInvestment := by decide

end LocalLaw.«重庆市».«本级».«重庆市实施《中华人民共和国水土保持法》办法»
