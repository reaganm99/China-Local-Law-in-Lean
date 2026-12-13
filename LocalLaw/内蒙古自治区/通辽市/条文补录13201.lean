import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《通辽市蒙药保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019661914c6b1e34
原文节选
第二条（节选）　上位法已经作出规定的，从其规定。
完整前件与适用依据分支
-/
def check_18d7ca693cf3_2 : Rule :=
  ⟨"上位法已经作出规定的", "从其规定", .referral⟩
theorem rule_18d7ca693cf3_2 (e : Evidence) :
    applyRule check_18d7ca693cf3_2 e = result check_18d7ca693cf3_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_18d7ca693cf3_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_18d7ca693cf3_2.response = .yes :=
  triggered_iff check_18d7ca693cf3_2 e
example : tests check_18d7ca693cf3_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
