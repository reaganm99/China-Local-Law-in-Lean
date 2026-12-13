import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第二十八条（节选）　土地租金自合同签订之日起，按合同约定计缴。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_a7efacf4f037_28 : Rule :=
  ⟨"土地租金自合同签订之日起", "按合同约定计缴", .referral⟩
theorem rule_a7efacf4f037_28 (e : Evidence) :
    applyRule check_a7efacf4f037_28 e = result check_a7efacf4f037_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a7efacf4f037_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a7efacf4f037_28.response = .yes :=
  triggered_iff check_a7efacf4f037_28 e
example : tests check_a7efacf4f037_28 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
