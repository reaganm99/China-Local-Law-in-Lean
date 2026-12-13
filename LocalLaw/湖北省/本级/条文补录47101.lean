import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第十五条（节选）　下列军事禁区应在其外围划定安全控制范围：
分项核对（划定职责）
-/
-- 仅核对首句所指列举对象与未落实划定职责的情形，归类由外部给定，不涉及选址、边界或具体标准。
def appliesTo_bed2130fce79_15 (listedArea designationMade : Bool) : Bool :=
  listedArea && !designationMade
theorem rule_bed2130fce79_15 (listedArea designationMade : Bool) :
    appliesTo_bed2130fce79_15 listedArea designationMade = true ↔ listedArea = true ∧ designationMade = false := by
  simp [appliesTo_bed2130fce79_15]
example : appliesTo_bed2130fce79_15 true false = true := by decide
example : appliesTo_bed2130fce79_15 true true = false := by decide
example : appliesTo_bed2130fce79_15 false true = false := by decide
example : appliesTo_bed2130fce79_15 false false = false := by decide

end LocalLaw.Supplement
