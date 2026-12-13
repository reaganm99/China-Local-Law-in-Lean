import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第七条（节选）　产品的监制者应对被监制产品负责，保证产品质量符合规定的要求。
监制者的产品责任
-/
-- 仅判断监制者对被监制产品所负质量保证要求的落实。
def appliesTo_8eac5d407c67_7 (supervisingParty sameProduct meetsQualityRequirements : Bool) : Bool :=
  supervisingParty && sameProduct && meetsQualityRequirements
theorem rule_8eac5d407c67_7 : appliesTo_8eac5d407c67_7 true true true = true ∧ appliesTo_8eac5d407c67_7 false true true = false := by decide
example : appliesTo_8eac5d407c67_7 true true true = true := by decide
example : appliesTo_8eac5d407c67_7 false true true = false := by decide
example : appliesTo_8eac5d407c67_7 true false true = false := by decide
example : appliesTo_8eac5d407c67_7 true true false = false := by decide

end LocalLaw.Supplement
