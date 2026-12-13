import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《延安市宝塔山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
原文节选
第二十七条（节选）　本条例未规定的，适用延安革命旧址保护相关规定。
分句明示条件·完整前件与适用依据分支
-/
def check_f598022aefb8_27 : Rule :=
  ⟨"本条例未规定的", "适用延安革命旧址保护相关规定", .referral⟩
theorem rule_f598022aefb8_27 (e : Evidence) :
    applyRule check_f598022aefb8_27 e = result check_f598022aefb8_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f598022aefb8_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f598022aefb8_27.response = .yes :=
  triggered_iff check_f598022aefb8_27 e
example : tests check_f598022aefb8_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
