import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第二条（节选）　历史文化街区保护范围内涉及文物保护的，适用文物保护法律、法规的规定。
完整前件与适用依据分支
-/
def check_c2d1111a3d47_2 : Rule :=
  ⟨"历史文化街区保护范围内涉及文物保护的", "适用文物保护法律、法规的规定", .referral⟩
theorem rule_c2d1111a3d47_2 (e : Evidence) :
    applyRule check_c2d1111a3d47_2 e = result check_c2d1111a3d47_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c2d1111a3d47_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c2d1111a3d47_2.response = .yes :=
  triggered_iff check_c2d1111a3d47_2 e
example : tests check_c2d1111a3d47_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
