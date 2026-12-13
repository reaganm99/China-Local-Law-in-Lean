import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第十三条（节选）　1982年2月13日《村镇建房用地管理条例》（以下简称《村镇条例》）实施以前，个人在村镇范围内用于建房连续使用至申请土地确权时的国有土地，对该使用者确定国有划拨土地使用权。
村镇建房国有土地使用权
-/
-- 以村镇条例实施前开始使用且持续到确权申请为前提，判断确定国有划拨土地使用权的情形。
def appliesTo_21ef2179a007_13 (beforeRule individual villageOrTown stateOwned forHousing continuousToApplication : Bool) : Bool :=
  beforeRule && individual && villageOrTown && stateOwned && forHousing && continuousToApplication
theorem rule_21ef2179a007_13 : appliesTo_21ef2179a007_13 true true true true true true = true ∧ appliesTo_21ef2179a007_13 false true true true true true = false := by decide
example : appliesTo_21ef2179a007_13 true true true true true true = true := by decide
example : appliesTo_21ef2179a007_13 false true true true true true = false := by decide
example : appliesTo_21ef2179a007_13 true false true true true true = false := by decide
example : appliesTo_21ef2179a007_13 true true false true true true = false := by decide
example : appliesTo_21ef2179a007_13 true true true false true true = false := by decide
example : appliesTo_21ef2179a007_13 true true true true false true = false := by decide
example : appliesTo_21ef2179a007_13 true true true true true false = false := by decide

end LocalLaw.Supplement
