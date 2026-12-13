import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第二十八条（节选）　设置的场景不适宜未成年人的，不得允许未成年人进入。
完整前件与禁止分支
-/
def check_b606c4ec4455_28 : Rule :=
  ⟨"设置的场景不适宜未成年人的", "不得允许未成年人进入", .ban⟩
theorem rule_b606c4ec4455_28 (e : Evidence) :
    applyRule check_b606c4ec4455_28 e = result check_b606c4ec4455_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b606c4ec4455_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b606c4ec4455_28.response = .yes :=
  triggered_iff check_b606c4ec4455_28 e
example : tests check_b606c4ec4455_28 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
