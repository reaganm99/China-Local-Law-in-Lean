import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第三十四条（节选）　城乡供水单位和用水户另有约定的，从其约定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_85f4f6db0340_34 : Rule :=
  ⟨"城乡供水单位和用水户另有约定的", "从其约定", .referral⟩
theorem rule_85f4f6db0340_34 (e : Evidence) :
    applyRule check_85f4f6db0340_34 e = result check_85f4f6db0340_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_85f4f6db0340_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_85f4f6db0340_34.response = .yes :=
  triggered_iff check_85f4f6db0340_34 e
example : tests check_85f4f6db0340_34 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
