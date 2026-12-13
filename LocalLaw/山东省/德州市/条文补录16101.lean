import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第十七条（节选）　登记有效期满未按照规定续签的，由公安机关注销养犬登记证。
分句明示条件·完整前件与指定办理分支
-/
def check_8d0b85326c95_17 : Rule :=
  ⟨"登记有效期满未按照规定续签的", "由公安机关注销养犬登记证", .assignment⟩
theorem rule_8d0b85326c95_17 (e : Evidence) :
    applyRule check_8d0b85326c95_17 e = result check_8d0b85326c95_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8d0b85326c95_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8d0b85326c95_17.response = .yes :=
  triggered_iff check_8d0b85326c95_17 e
example : tests check_8d0b85326c95_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
