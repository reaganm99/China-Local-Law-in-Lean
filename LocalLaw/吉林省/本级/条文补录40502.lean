import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第二十九条（节选）　"四荒"开发经营前，应当由集体经济组织委托具有资质的评估机构对"四荒"进行资产评估。
四荒开发经营前的评估
-/
-- 核对开发前集体委托具备资质机构完成资产评估。
def appliesTo_a225ee1f527c_29 (beforeDevelopment collectiveCommissioned qualifiedEvaluator assetsValued : Bool) : Bool :=
  beforeDevelopment && collectiveCommissioned && qualifiedEvaluator && assetsValued
theorem rule_a225ee1f527c_29 : appliesTo_a225ee1f527c_29 true true true true = true ∧ appliesTo_a225ee1f527c_29 false true true true = false := by decide
example : appliesTo_a225ee1f527c_29 true true true true = true := by decide
example : appliesTo_a225ee1f527c_29 false true true true = false := by decide
example : appliesTo_a225ee1f527c_29 true false true true = false := by decide
example : appliesTo_a225ee1f527c_29 true true false true = false := by decide
example : appliesTo_a225ee1f527c_29 true true true false = false := by decide

end LocalLaw.Supplement
