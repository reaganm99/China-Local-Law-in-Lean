import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第十七条（节选）　从外地调入的种子、苗木等繁殖材料及其他应施检疫的植物和植物产品，再次调出所在县级行政区域的，应重新办理植物检疫手续。
外地调入后再调出县域的手续
-/
-- 核对重新办理植物检疫手续的情形，其他应检对象含植物和植物产品。
def appliesTo_1dfc8830a085_17 (broughtFromElsewhere outOfCountyAgain propagationMaterials otherRegulatedPlantProducts : Bool) : Bool :=
  broughtFromElsewhere && outOfCountyAgain && (propagationMaterials || otherRegulatedPlantProducts)
theorem rule_1dfc8830a085_17 : appliesTo_1dfc8830a085_17 true true false true = true ∧ appliesTo_1dfc8830a085_17 false true false true = false := by decide
example : appliesTo_1dfc8830a085_17 true true false true = true := by decide
example : appliesTo_1dfc8830a085_17 true true true false = true := by decide
example : appliesTo_1dfc8830a085_17 false true false true = false := by decide
example : appliesTo_1dfc8830a085_17 true false false true = false := by decide
example : appliesTo_1dfc8830a085_17 true true false false = false := by decide

end LocalLaw.Supplement
