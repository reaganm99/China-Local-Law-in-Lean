import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第二十一条（节选）　外商投资企业发生职工停工、怠工事件，工会应当会同企业行政方面或者有关方面，协商解决职工提出的可以解决的合理的要求，尽快恢复正常生产秩序。
外商投资企业工会协商的触发
-/
-- 只核工会会同企业行政或有关方面协商解决的职工要求范围。
def appliesTo_56290dbb403d_21 (foreignInvested workStoppage slowdown reasonableRequest solvable : Bool) : Bool :=
  foreignInvested && (workStoppage || slowdown) && reasonableRequest && solvable
theorem rule_56290dbb403d_21 : appliesTo_56290dbb403d_21 true false true true true = true ∧ appliesTo_56290dbb403d_21 false false true true true = false := by decide
example : appliesTo_56290dbb403d_21 true false true true true = true := by decide
example : appliesTo_56290dbb403d_21 true true false true true = true := by decide
example : appliesTo_56290dbb403d_21 false false true true true = false := by decide
example : appliesTo_56290dbb403d_21 true false false true true = false := by decide
example : appliesTo_56290dbb403d_21 true false true false true = false := by decide
example : appliesTo_56290dbb403d_21 true false true true false = false := by decide

end LocalLaw.Supplement
