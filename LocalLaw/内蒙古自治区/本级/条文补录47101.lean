import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区国防动员条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016db4a3a661326e
原文节选
第三十二条（节选）　国家决定实施国防动员后，承担转产、扩大生产军品和维修保障任务的单位，应当由动员准备状态转入动员实施状态，
分项核对（法定状态转换）
-/
-- 仅译国家决定实施国防动员后，承担原文明列任务的单位未由准备状态转入实施状态的情形，不涉及任务实施方式。
def appliesTo_12c85ed2d521_32 (nationalDecision assignedUnit enteredImplementation : Bool) : Bool :=
  nationalDecision && (assignedUnit && !enteredImplementation)
theorem rule_12c85ed2d521_32 (nationalDecision assignedUnit enteredImplementation : Bool) :
    appliesTo_12c85ed2d521_32 nationalDecision assignedUnit enteredImplementation = true ↔ nationalDecision = true ∧ (assignedUnit = true ∧ enteredImplementation = false) := by
  simp [appliesTo_12c85ed2d521_32]
example : appliesTo_12c85ed2d521_32 true true false = true := by decide
example : appliesTo_12c85ed2d521_32 true true true = false := by decide
example : appliesTo_12c85ed2d521_32 true false true = false := by decide
example : appliesTo_12c85ed2d521_32 true false false = false := by decide
example : appliesTo_12c85ed2d521_32 false true true = false := by decide
example : appliesTo_12c85ed2d521_32 false true false = false := by decide

end LocalLaw.Supplement
