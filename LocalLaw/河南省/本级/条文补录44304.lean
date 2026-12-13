import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第七条（节选）　禁止加工、经营未经检疫的种子、苗木等繁殖材料和在疫情发生区加工、经营未经检疫的其他应施检疫的植物、植物产品。
植物材料未经检疫的禁止经营分支
-/
-- 种子苗木等繁殖材料与疫情区内其他应检植物及产品分开判定。
def appliesTo_1dfc8830a085_7 (processing trading notInspected propagatingMaterial outbreakArea otherRegulatedPlantGoods : Bool) : Bool :=
  (processing || trading) && notInspected && (propagatingMaterial || (outbreakArea && otherRegulatedPlantGoods))
theorem rule_1dfc8830a085_7 : appliesTo_1dfc8830a085_7 false true true false true true = true ∧ appliesTo_1dfc8830a085_7 false false true true false false = false := by decide
example : appliesTo_1dfc8830a085_7 false true true false true true = true := by decide
example : appliesTo_1dfc8830a085_7 false true true true false false = true := by decide
example : appliesTo_1dfc8830a085_7 true false true false true true = true := by decide
example : appliesTo_1dfc8830a085_7 true false true true false false = true := by decide
example : appliesTo_1dfc8830a085_7 false false true true false false = false := by decide
example : appliesTo_1dfc8830a085_7 false true false true false false = false := by decide
example : appliesTo_1dfc8830a085_7 false true true false false false = false := by decide
example : appliesTo_1dfc8830a085_7 false true true false false true = false := by decide
example : appliesTo_1dfc8830a085_7 false true true false true false = false := by decide

end LocalLaw.Supplement
