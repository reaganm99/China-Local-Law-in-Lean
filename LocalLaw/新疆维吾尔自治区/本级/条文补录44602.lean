import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第十六条（节选）　屠宰场所屠宰的畜禽，应当依法检疫合格，并附具检疫证明、加施检疫标志。
屠宰场所畜禽的检疫与凭证要求
-/
-- 限在屠宰场所屠宰的畜禽，检疫合格、证明、标志均须具备。
def appliesTo_fa1568400a61_16 (slaughteredAtSite quarantinePassed certificateAttached markApplied : Bool) : Bool :=
  slaughteredAtSite && quarantinePassed && certificateAttached && markApplied
theorem rule_fa1568400a61_16 : appliesTo_fa1568400a61_16 true true true true = true ∧ appliesTo_fa1568400a61_16 false true true true = false := by decide
example : appliesTo_fa1568400a61_16 true true true true = true := by decide
example : appliesTo_fa1568400a61_16 false true true true = false := by decide
example : appliesTo_fa1568400a61_16 true false true true = false := by decide
example : appliesTo_fa1568400a61_16 true true false true = false := by decide
example : appliesTo_fa1568400a61_16 true true true false = false := by decide

end LocalLaw.Supplement
