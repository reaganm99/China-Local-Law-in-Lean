import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第三十一条（节选）　前款规定的场所符合国家和省畜牧兽医行政管理部门规定的动物防疫条件的，由县级以上动物防疫监督机构发给动物防疫合格证。
分项核对（动物防疫合格证发给）
-/
-- 限前款场所已符合国家及省主管部门规定的条件时，核对县级以上动物防疫监督机构发证的职责，具体标准由外部认定。
def appliesTo_7cfaf9c5b680_31 (specifiedPremises nationalConditions provincialConditions issuingAuthority : Bool) : Bool :=
  specifiedPremises && (nationalConditions && (provincialConditions && issuingAuthority))
theorem rule_7cfaf9c5b680_31 (specifiedPremises nationalConditions provincialConditions issuingAuthority : Bool) :
    appliesTo_7cfaf9c5b680_31 specifiedPremises nationalConditions provincialConditions issuingAuthority = true ↔ specifiedPremises = true ∧ (nationalConditions = true ∧ (provincialConditions = true ∧ issuingAuthority = true)) := by
  simp [appliesTo_7cfaf9c5b680_31]
example : appliesTo_7cfaf9c5b680_31 true true true true = true := by decide
example : appliesTo_7cfaf9c5b680_31 true true true false = false := by decide
example : appliesTo_7cfaf9c5b680_31 true true false true = false := by decide
example : appliesTo_7cfaf9c5b680_31 true true false false = false := by decide
example : appliesTo_7cfaf9c5b680_31 true false true true = false := by decide
example : appliesTo_7cfaf9c5b680_31 true false true false = false := by decide

end LocalLaw.Supplement
