import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第十二条（节选）　农村牧区扶贫开发以年人均纯收入低于自治区扶贫标准，并具备劳动能力的农村牧区人口为主要对象，对扶贫对象中的军烈属、残疾人、计划生育户等特殊群体给予优先扶持。
农村牧区扶贫开发主要对象
-/
-- 年人均纯收入严格低于自治区扶贫标准，优先扶持情形另核。
def appliesTo_c79355125bd7_12 (ruralOrPastoral belowLocalThreshold ableToWork : Bool) : Bool :=
  ruralOrPastoral && belowLocalThreshold && ableToWork
theorem rule_c79355125bd7_12 : appliesTo_c79355125bd7_12 true true true = true ∧ appliesTo_c79355125bd7_12 false true true = false := by decide
example : appliesTo_c79355125bd7_12 true true true = true := by decide
example : appliesTo_c79355125bd7_12 false true true = false := by decide
example : appliesTo_c79355125bd7_12 true false true = false := by decide
example : appliesTo_c79355125bd7_12 true true false = false := by decide

end LocalLaw.Supplement
