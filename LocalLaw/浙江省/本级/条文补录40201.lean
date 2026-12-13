import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《浙江省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150
原文节选
第二十八条（节选）　农村老年人除缴纳国家规定的税款外，不承担社会性集资收费。
农村老年人的集资收费豁免
-/
-- 只对应社会性集资收费豁免，不免除国家规定税款。
def appliesTo_a606f180ae58_28 (rural elderly socialLevy statutoryTax : Bool) : Bool :=
  rural && elderly && socialLevy && !statutoryTax
theorem rule_a606f180ae58_28 : appliesTo_a606f180ae58_28 true true true false = true ∧ appliesTo_a606f180ae58_28 false true true false = false := by decide
example : appliesTo_a606f180ae58_28 true true true false = true := by decide
example : appliesTo_a606f180ae58_28 false true true false = false := by decide
example : appliesTo_a606f180ae58_28 true false true false = false := by decide
example : appliesTo_a606f180ae58_28 true true false false = false := by decide
example : appliesTo_a606f180ae58_28 true true true true = false := by decide

end LocalLaw.Supplement
