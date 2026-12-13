import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第二十五条（节选）　需要关闭、搬迁的，由市或者县（市、区）人民政府决定并组织实施。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_0919c8706069_25 : Rule :=
  ⟨"需要关闭、搬迁的", "由市或者县（市、区）人民政府决定并组织实施", .assignment⟩
theorem rule_0919c8706069_25 (e : Evidence) :
    applyRule check_0919c8706069_25 e = result check_0919c8706069_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0919c8706069_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0919c8706069_25.response = .yes :=
  triggered_iff check_0919c8706069_25 e
example : tests check_0919c8706069_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
