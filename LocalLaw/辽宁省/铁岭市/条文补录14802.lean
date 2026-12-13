import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《铁岭市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
原文节选
第八条（节选）　对不符合登记、备案条件的，不予登记、备案，并向申请人说明理由。
完整前件与排除分支
-/
def check_9eb4f95aee79_8 : Rule :=
  ⟨"对不符合登记、备案条件的", "不予登记、备案，并向申请人说明理由", .exclusion⟩
theorem rule_9eb4f95aee79_8 (e : Evidence) :
    applyRule check_9eb4f95aee79_8 e = result check_9eb4f95aee79_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9eb4f95aee79_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9eb4f95aee79_8.response = .yes :=
  triggered_iff check_9eb4f95aee79_8 e
example : tests check_9eb4f95aee79_8 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
