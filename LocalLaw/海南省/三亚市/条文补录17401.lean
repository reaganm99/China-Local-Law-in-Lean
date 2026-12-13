import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文节选
第三十一条（节选）　违反本规定的行为，本规定未设定处罚，但是其他法律、法规已设定处罚的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_fcd175a53953_31 : Rule :=
  ⟨"违反本规定的行为，本规定未设定处罚，但是其他法律、法规已设定处罚的", "从其规定", .referral⟩
theorem rule_fcd175a53953_31 (e : Evidence) :
    applyRule check_fcd175a53953_31 e = result check_fcd175a53953_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fcd175a53953_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fcd175a53953_31.response = .yes :=
  triggered_iff check_fcd175a53953_31 e
example : tests check_fcd175a53953_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
