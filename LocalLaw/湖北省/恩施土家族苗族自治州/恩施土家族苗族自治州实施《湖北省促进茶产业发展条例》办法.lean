import Std

/- 《恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法》
恩施土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2024-04-03，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93d8621b0d9e
-/

namespace LocalLaw.«湖北省».«恩施土家族苗族自治州».«恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法»

/- 原文
第五条　州、县（市）人民政府应当安排茶产业发展专项资金，并纳入本级财政预算。
-/

/- 茶产业专项资金的预算安排。州及县市政府须安排专项资金并纳入本级财政预算。 -/
def teaFundBudgetCompliant (fundArranged inSameLevelBudget : Bool) : Bool :=
  fundArranged && inSameLevelBudget

theorem appropriation_without_budget_insufficient :
    teaFundBudgetCompliant true false = false := by
  decide

example : teaFundBudgetCompliant true true = true := by decide
example : teaFundBudgetCompliant false true = false := by decide

/- 原文
第九条　州、县（市）人民政府应当加强区域公用品牌建设，健全公用品牌、企业品牌、产品品牌相结合的品牌体系，完善品牌运行、管理、推介、保护机制。
茶叶区域公用品牌持有者应当制定使用管理规范，明确统一的外在形态、内在品质、包装标识等内容，定期评估授权对象的品牌使用情况，对授权对象进行动态调整。
茶叶区域公用品牌授权使用者应当执行品牌管理规范。未经授权不得使用茶叶区域公用品牌。
-/

/- 茶叶区域公用品牌使用。使用者须取得授权并执行品牌管理规范。 -/
def teaBrandUseCompliant (authorized followsRules : Bool) : Bool :=
  authorized && followsRules

theorem brand_use_without_authorization (followsRules : Bool) :
    teaBrandUseCompliant false followsRules = false := by
  rfl

example : teaBrandUseCompliant true true = true := by decide
example : teaBrandUseCompliant true false = false := by decide

end LocalLaw.«湖北省».«恩施土家族苗族自治州».«恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法»
