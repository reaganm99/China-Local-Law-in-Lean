import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第五十条（节选）　国家对电动自行车及其标准有新规定的，从其规定。
完整前件与适用依据分支
-/
def check_ea365291c51e_50 : Rule :=
  ⟨"国家对电动自行车及其标准有新规定的", "从其规定", .referral⟩
theorem rule_ea365291c51e_50 (e : Evidence) :
    applyRule check_ea365291c51e_50 e = result check_ea365291c51e_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ea365291c51e_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ea365291c51e_50.response = .yes :=
  triggered_iff check_ea365291c51e_50 e
example : tests check_ea365291c51e_50 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
