import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第二十四条（节选）　各级植物检疫机构应加强对本辖区内从国外引进或从省外转口引进种子、苗木的检疫监管，禁止擅自种植未经检疫审批的境外引进种子、苗木及其他繁殖材料。
擅自种植引进材料的禁令
-/
-- 限本条境外引进的种子、苗木及其他繁殖材料，未获检疫审批须经确认。
def appliesTo_1dfc8830a085_24 (introducedFromAbroad propagationMaterial approvalGranted unauthorizedPlanting : Bool) : Bool :=
  introducedFromAbroad && propagationMaterial && !approvalGranted && unauthorizedPlanting
theorem rule_1dfc8830a085_24 : appliesTo_1dfc8830a085_24 true true false true = true ∧ appliesTo_1dfc8830a085_24 false true false true = false := by decide
example : appliesTo_1dfc8830a085_24 true true false true = true := by decide
example : appliesTo_1dfc8830a085_24 false true false true = false := by decide
example : appliesTo_1dfc8830a085_24 true false false true = false := by decide
example : appliesTo_1dfc8830a085_24 true true true true = false := by decide
example : appliesTo_1dfc8830a085_24 true true false false = false := by decide

end LocalLaw.Supplement
