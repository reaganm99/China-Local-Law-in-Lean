import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文节选
第二条（节选）　本条例未作规定的，适用有关法律、法规的规定。
分句明示条件·完整前件与适用依据分支
-/
def check_a385226236e7_2 : Rule :=
  ⟨"本条例未作规定的", "适用有关法律、法规的规定", .referral⟩
theorem rule_a385226236e7_2 (e : Evidence) :
    applyRule check_a385226236e7_2 e = result check_a385226236e7_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a385226236e7_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a385226236e7_2.response = .yes :=
  triggered_iff check_a385226236e7_2 e
example : tests check_a385226236e7_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
