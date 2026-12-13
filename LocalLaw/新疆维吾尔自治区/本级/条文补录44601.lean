import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第三十二条（节选）　用人单位招用人员，不得以劳动者是传染病病原携带者或者曾患传染病为由拒绝录用，不得以劳动者患传染病为由与其解除劳动关系，法律、行政法规和国务院卫生行政部门另有规定的除外。
拒绝录用和解除劳动关系的歧视禁令
-/
-- 按用人单位行为及相应原因分支，传染病状态取自外部，保留法律、行政法规和国务院卫生行政部门另有规定的例外。
def appliesTo_b55d1ba6d076_32 (statutoryException refusedEmployment carrierReason pastDiseaseReason dismissed currentDiseaseReason : Bool) : Bool :=
  !statutoryException && ((refusedEmployment && (carrierReason || pastDiseaseReason)) || (dismissed && currentDiseaseReason))
theorem rule_b55d1ba6d076_32 : appliesTo_b55d1ba6d076_32 false false false false true true = true ∧ appliesTo_b55d1ba6d076_32 true false false false true true = false := by decide
example : appliesTo_b55d1ba6d076_32 false false false false true true = true := by decide
example : appliesTo_b55d1ba6d076_32 false true false true false false = true := by decide
example : appliesTo_b55d1ba6d076_32 false true true false false false = true := by decide
example : appliesTo_b55d1ba6d076_32 true false false false true true = false := by decide
example : appliesTo_b55d1ba6d076_32 false false false true false false = false := by decide
example : appliesTo_b55d1ba6d076_32 false true false false false false = false := by decide
example : appliesTo_b55d1ba6d076_32 false false false false false true = false := by decide
example : appliesTo_b55d1ba6d076_32 false false false false true false = false := by decide

end LocalLaw.Supplement
