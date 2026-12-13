import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《滨州市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280
原文节选
第二十二条（节选）　对违反本条例规定的行为，法律法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_32e6baa2528e_22 : Rule :=
  ⟨"对违反本条例规定的行为，法律法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_32e6baa2528e_22 (e : Evidence) :
    applyRule check_32e6baa2528e_22 e = result check_32e6baa2528e_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_32e6baa2528e_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_32e6baa2528e_22.response = .yes :=
  triggered_iff check_32e6baa2528e_22 e
example : tests check_32e6baa2528e_22 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
