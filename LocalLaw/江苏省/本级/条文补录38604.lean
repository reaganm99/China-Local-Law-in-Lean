import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第二十六条（节选）　经营者的工作人员履行职务的行为，视为经营者的行为。
经营者履职行为归属
-/
-- 核对工作人员行为视为经营者行为的身份与职务要件。
def appliesTo_5105daa0642a_26 (staffOfOperator performanceOfDuties : Bool) : Bool :=
  staffOfOperator && performanceOfDuties
theorem rule_5105daa0642a_26 : appliesTo_5105daa0642a_26 true true = true ∧ appliesTo_5105daa0642a_26 false true = false := by decide
example : appliesTo_5105daa0642a_26 true true = true := by decide
example : appliesTo_5105daa0642a_26 false true = false := by decide
example : appliesTo_5105daa0642a_26 true false = false := by decide

end LocalLaw.Supplement
