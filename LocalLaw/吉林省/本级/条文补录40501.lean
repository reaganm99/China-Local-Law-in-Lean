import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第十六条（节选）　在实验区采收芦苇须在保护局规定的时间内进行。
实验区采收芦苇的时间合规
-/
-- 判断该区芦苇采收是否在保护局指定期间。
def appliesTo_a52e78b2d8da_16 (experimentalZone harvestReeds withinBureauPeriod : Bool) : Bool :=
  experimentalZone && harvestReeds && withinBureauPeriod
theorem rule_a52e78b2d8da_16 : appliesTo_a52e78b2d8da_16 true true true = true ∧ appliesTo_a52e78b2d8da_16 false true true = false := by decide
example : appliesTo_a52e78b2d8da_16 true true true = true := by decide
example : appliesTo_a52e78b2d8da_16 false true true = false := by decide
example : appliesTo_a52e78b2d8da_16 true false true = false := by decide
example : appliesTo_a52e78b2d8da_16 true true false = false := by decide

end LocalLaw.Supplement
