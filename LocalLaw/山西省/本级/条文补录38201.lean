import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第十四条（节选）　集体协商双方代表均有义务向对方提供有关情况和资料，涉及国家保密规定和商业秘密的，双方均负有保密责任。
集体协商代表之间的资料义务
-/
-- 只判定向对方同时提供有关情况和资料的履行情形，保密要求另核。
def appliesTo_ba35a0ef2261_14 (negotiatingDelegate otherSide relatedInformation relatedMaterials : Bool) : Bool :=
  negotiatingDelegate && otherSide && relatedInformation && relatedMaterials
theorem rule_ba35a0ef2261_14 : appliesTo_ba35a0ef2261_14 true true true true = true ∧ appliesTo_ba35a0ef2261_14 false true true true = false := by decide
example : appliesTo_ba35a0ef2261_14 true true true true = true := by decide
example : appliesTo_ba35a0ef2261_14 false true true true = false := by decide
example : appliesTo_ba35a0ef2261_14 true false true true = false := by decide
example : appliesTo_ba35a0ef2261_14 true true false true = false := by decide
example : appliesTo_ba35a0ef2261_14 true true true false = false := by decide

end LocalLaw.Supplement
