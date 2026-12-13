import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第十七条（节选）　承包合同自成立之日起生效。承包方自承包合同生效时取得土地承包经营权。
承包经营权取得节点
-/
-- 仅在合同已经成立时核对自成立生效及取得承包经营权的起始边界，不断言后续存续。
def appliesTo_5f82e110aae9_17 (contractConcluded atOrAfterConclusion : Bool) : Bool :=
  contractConcluded && atOrAfterConclusion
theorem rule_5f82e110aae9_17 : appliesTo_5f82e110aae9_17 true true = true ∧ appliesTo_5f82e110aae9_17 false true = false := by decide
example : appliesTo_5f82e110aae9_17 true true = true := by decide
example : appliesTo_5f82e110aae9_17 false true = false := by decide
example : appliesTo_5f82e110aae9_17 true false = false := by decide

end LocalLaw.Supplement
