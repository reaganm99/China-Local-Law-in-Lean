import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《泰安市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6293a8d10a38
原文节选
第十七条（节选）　献血者捐献全血的，每次献血量一般为二百毫升，最多不得超过四百毫升；
分句明示条件·完整前件与禁止分支
-/
def check_9d554cd35a04_17 : Rule :=
  ⟨"献血者捐献全血的", "每次献血量一般为二百毫升，最多不得超过四百毫升", .ban⟩
theorem rule_9d554cd35a04_17 (e : Evidence) :
    applyRule check_9d554cd35a04_17 e = result check_9d554cd35a04_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9d554cd35a04_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9d554cd35a04_17.response = .yes :=
  triggered_iff check_9d554cd35a04_17 e
example : tests check_9d554cd35a04_17 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
