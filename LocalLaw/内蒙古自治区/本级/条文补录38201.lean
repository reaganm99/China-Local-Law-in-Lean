import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文节选
第十五条（节选）　双方协商代表均有义务向对方提供有关情况和资料，涉及国家保密规定和商业秘密的，双方均负有保密责任。
协商双方的资料提供义务
-/
-- 只核对协商代表向对方提供有关情况和资料的分支，保密事由另核。
def appliesTo_71cb23cbecdd_15 (negotiatingDelegate otherSide relatedInformation relatedMaterials : Bool) : Bool :=
  negotiatingDelegate && otherSide && relatedInformation && relatedMaterials
theorem rule_71cb23cbecdd_15 : appliesTo_71cb23cbecdd_15 true true true true = true ∧ appliesTo_71cb23cbecdd_15 false true true true = false := by decide
example : appliesTo_71cb23cbecdd_15 true true true true = true := by decide
example : appliesTo_71cb23cbecdd_15 false true true true = false := by decide
example : appliesTo_71cb23cbecdd_15 true false true true = false := by decide
example : appliesTo_71cb23cbecdd_15 true true false true = false := by decide
example : appliesTo_71cb23cbecdd_15 true true true false = false := by decide

end LocalLaw.Supplement
