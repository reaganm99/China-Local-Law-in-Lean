import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第二十四条（节选）　农牧户已承包耕地退耕还林还草的，其承包经营权不变。
退耕后承包权不变
-/
-- 限农牧户已承包耕地，判断承包经营权不变的分支。
def appliesTo_485e4db4bdc5_24 (household contractedFarmland restoredToForest restoredToGrass : Bool) : Bool :=
  household && contractedFarmland && (restoredToForest || restoredToGrass)
theorem rule_485e4db4bdc5_24 : appliesTo_485e4db4bdc5_24 true true false true = true ∧ appliesTo_485e4db4bdc5_24 false true false true = false := by decide
example : appliesTo_485e4db4bdc5_24 true true false true = true := by decide
example : appliesTo_485e4db4bdc5_24 true true true false = true := by decide
example : appliesTo_485e4db4bdc5_24 false true false true = false := by decide
example : appliesTo_485e4db4bdc5_24 true false false true = false := by decide
example : appliesTo_485e4db4bdc5_24 true true false false = false := by decide

end LocalLaw.Supplement
