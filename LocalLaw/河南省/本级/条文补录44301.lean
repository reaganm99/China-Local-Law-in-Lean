import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第十四条（节选）　禁止经营下列动物、动物产品：（一）封锁疫区内与所发生动物疫病有关的；（二）疫区内易感染的；（三）依法应当检疫而未经检疫或经检疫不合格的；
动物及动物产品经营禁令中的检疫条件
-/
-- 仅译第三项，依法应检而未检与检疫不合格分别触发。
def appliesTo_7cfaf9c5b680_14 (tradingCoveredGoods inspectionRequired notInspected failedInspection : Bool) : Bool :=
  tradingCoveredGoods && ((inspectionRequired && notInspected) || failedInspection)
theorem rule_7cfaf9c5b680_14 : appliesTo_7cfaf9c5b680_14 true false false true = true ∧ appliesTo_7cfaf9c5b680_14 false false false true = false := by decide
example : appliesTo_7cfaf9c5b680_14 true false false true = true := by decide
example : appliesTo_7cfaf9c5b680_14 true true true false = true := by decide
example : appliesTo_7cfaf9c5b680_14 false false false true = false := by decide
example : appliesTo_7cfaf9c5b680_14 true false true false = false := by decide
example : appliesTo_7cfaf9c5b680_14 true true false false = false := by decide
example : appliesTo_7cfaf9c5b680_14 true false false false = false := by decide

end LocalLaw.Supplement
