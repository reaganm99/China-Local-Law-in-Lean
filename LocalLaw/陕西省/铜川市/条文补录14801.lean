import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《铜川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49809b73d66
原文节选
第十一条（节选）　携犬乘坐出租车和网约车的，应当征得驾驶人和同乘人的同意。
完整前件与应办分支
-/
def check_2ce4053916b3_11 : Rule :=
  ⟨"携犬乘坐出租车和网约车的", "应当征得驾驶人和同乘人的同意", .duty⟩
theorem rule_2ce4053916b3_11 (e : Evidence) :
    applyRule check_2ce4053916b3_11 e = result check_2ce4053916b3_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2ce4053916b3_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2ce4053916b3_11.response = .yes :=
  triggered_iff check_2ce4053916b3_11 e
example : tests check_2ce4053916b3_11 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
