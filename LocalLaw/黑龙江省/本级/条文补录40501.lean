import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第三十五条（节选）　知道或者应当知道属于《产品质量法》和本条例规定禁止生产、销售的产品而为其提供运输、保管、仓储等便利条件的，或者为以假充真的产品提供制假生产技术的，没收全部运输、保管、仓储或者提供造假生产技术的收入，并处违法收入50％以上3倍以下的罚款。
为禁止产销产品提供便利的情形
-/
-- 仅译首类行为，不处理处罚及制假技术分支。
def appliesTo_d5e72f3df432_35 (knows shouldKnow prohibitedProduct transport custody warehousing : Bool) : Bool :=
  (knows || shouldKnow) && prohibitedProduct && (transport || custody || warehousing)
theorem rule_d5e72f3df432_35 : appliesTo_d5e72f3df432_35 false true true false false true = true ∧ appliesTo_d5e72f3df432_35 false false true false false true = false := by decide
example : appliesTo_d5e72f3df432_35 false true true false false true = true := by decide
example : appliesTo_d5e72f3df432_35 false true true false true false = true := by decide
example : appliesTo_d5e72f3df432_35 false true true true false false = true := by decide
example : appliesTo_d5e72f3df432_35 true false true false false true = true := by decide
example : appliesTo_d5e72f3df432_35 true false true false true false = true := by decide
example : appliesTo_d5e72f3df432_35 true false true true false false = true := by decide
example : appliesTo_d5e72f3df432_35 false false true false false true = false := by decide
example : appliesTo_d5e72f3df432_35 false true false false false true = false := by decide
example : appliesTo_d5e72f3df432_35 false true true false false false = false := by decide

end LocalLaw.Supplement
