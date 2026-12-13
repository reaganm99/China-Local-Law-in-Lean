import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第三十四条（节选）　工伤职工工伤复发，确认需要治疗的，享受本条例第二十四条、第二十五条和第二十七条规定的工伤待遇。
工伤复发待遇的条件
-/
-- 仅核对引用第二十四、二十五、二十七条待遇的共同条件，是否需要治疗由外部认定。
def appliesTo_bc79c915c2e6_34 (injuredWorker recurrence confirmedTreatmentNeed : Bool) : Bool :=
  injuredWorker && recurrence && confirmedTreatmentNeed
theorem rule_bc79c915c2e6_34 : appliesTo_bc79c915c2e6_34 true true true = true ∧ appliesTo_bc79c915c2e6_34 false true true = false := by decide
example : appliesTo_bc79c915c2e6_34 true true true = true := by decide
example : appliesTo_bc79c915c2e6_34 false true true = false := by decide
example : appliesTo_bc79c915c2e6_34 true false true = false := by decide
example : appliesTo_bc79c915c2e6_34 true true false = false := by decide

end LocalLaw.Supplement
