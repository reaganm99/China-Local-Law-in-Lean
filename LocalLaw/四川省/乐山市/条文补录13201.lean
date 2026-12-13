import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《乐山市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、法规另有法律责任规定的，按照有关法律法规的规定执行。
完整前件与适用依据分支
-/
def check_5e7772b01814_23 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规另有法律责任规定的", "按照有关法律法规的规定执行", .referral⟩
theorem rule_5e7772b01814_23 (e : Evidence) :
    applyRule check_5e7772b01814_23 e = result check_5e7772b01814_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5e7772b01814_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5e7772b01814_23.response = .yes :=
  triggered_iff check_5e7772b01814_23 e
example : tests check_5e7772b01814_23 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
