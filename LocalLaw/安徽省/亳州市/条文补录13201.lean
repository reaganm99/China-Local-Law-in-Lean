import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第二条（节选）　涉及文物保护的，适用文物保护法律、法规的规定。
完整前件与适用依据分支
-/
def check_58af7047817d_2 : Rule :=
  ⟨"涉及文物保护的", "适用文物保护法律、法规的规定", .referral⟩
theorem rule_58af7047817d_2 (e : Evidence) :
    applyRule check_58af7047817d_2 e = result check_58af7047817d_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_58af7047817d_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_58af7047817d_2.response = .yes :=
  triggered_iff check_58af7047817d_2 e
example : tests check_58af7047817d_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第二十九条（节选）　需要恢复或者更名的，按照规定程序办理。
完整前件与适用依据分支
-/
def check_58af7047817d_29 : Rule :=
  ⟨"需要恢复或者更名的", "按照规定程序办理", .referral⟩
theorem rule_58af7047817d_29 (e : Evidence) :
    applyRule check_58af7047817d_29 e = result check_58af7047817d_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_58af7047817d_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_58af7047817d_29.response = .yes :=
  triggered_iff check_58af7047817d_29 e
example : tests check_58af7047817d_29 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
