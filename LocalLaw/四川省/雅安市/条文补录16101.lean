import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《雅安市自然灾害应急避险若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b26f6e53eff
原文节选
第十六条（节选）　单位和个人在应急避险工作中表现突出、成绩显著的，由市、县（区）人民政府按照规定给予表扬或者奖励。
分句明示条件·完整前件与指定办理分支
-/
def check_fadea460627b_16 : Rule :=
  ⟨"单位和个人在应急避险工作中表现突出、成绩显著的", "由市、县（区）人民政府按照规定给予表扬或者奖励", .assignment⟩
theorem rule_fadea460627b_16 (e : Evidence) :
    applyRule check_fadea460627b_16 e = result check_fadea460627b_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fadea460627b_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fadea460627b_16.response = .yes :=
  triggered_iff check_fadea460627b_16 e
example : tests check_fadea460627b_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
