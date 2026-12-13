import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第八条（节选）　调运植物和植物产品，属于下列情况之一的必须实施检疫：（一）种子、苗木和其他繁殖材料，调运出县级行政区域的；
调出县域的繁殖材料检疫分支
-/
-- 仅译第一项调运出县级行政区域的强制检疫范围。
def appliesTo_1dfc8830a085_8 (seeds seedlings otherReproductiveMaterials leavingCounty : Bool) : Bool :=
  (seeds || seedlings || otherReproductiveMaterials) && leavingCounty
theorem rule_1dfc8830a085_8 : appliesTo_1dfc8830a085_8 false false true true = true ∧ appliesTo_1dfc8830a085_8 false false false true = false := by decide
example : appliesTo_1dfc8830a085_8 false false true true = true := by decide
example : appliesTo_1dfc8830a085_8 false true false true = true := by decide
example : appliesTo_1dfc8830a085_8 true false false true = true := by decide
example : appliesTo_1dfc8830a085_8 false false false true = false := by decide
example : appliesTo_1dfc8830a085_8 false false true false = false := by decide

end LocalLaw.Supplement
