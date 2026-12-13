import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第二十五条（节选）　动物在出售、调出产地前，货主必须凭有效免疫证明向所在地动物防疫监督机构申报检疫。
出售或调离产地前货主的申报要素
-/
-- 核对货主在所列行为前凭有效证明向所在地动物防疫监督机构申报的分支。
def appliesTo_7cfaf9c5b680_25 (priorToSale priorToRemoval owner validImmunityProof declaredLocally : Bool) : Bool :=
  (priorToSale || priorToRemoval) && owner && validImmunityProof && declaredLocally
theorem rule_7cfaf9c5b680_25 : appliesTo_7cfaf9c5b680_25 false true true true true = true ∧ appliesTo_7cfaf9c5b680_25 false false true true true = false := by decide
example : appliesTo_7cfaf9c5b680_25 false true true true true = true := by decide
example : appliesTo_7cfaf9c5b680_25 true false true true true = true := by decide
example : appliesTo_7cfaf9c5b680_25 false false true true true = false := by decide
example : appliesTo_7cfaf9c5b680_25 false true false true true = false := by decide
example : appliesTo_7cfaf9c5b680_25 false true true false true = false := by decide
example : appliesTo_7cfaf9c5b680_25 false true true true false = false := by decide

end LocalLaw.Supplement
