import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第十六条（节选）　需要对红色资源保护名录进行调整的，按原申报列入红色资源保护名录的程序予以调整。
完整前件与适用依据分支
-/
def check_dc5c40e35aa3_16 : Rule :=
  ⟨"需要对红色资源保护名录进行调整的", "按原申报列入红色资源保护名录的程序予以调整", .referral⟩
theorem rule_dc5c40e35aa3_16 (e : Evidence) :
    applyRule check_dc5c40e35aa3_16 e = result check_dc5c40e35aa3_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dc5c40e35aa3_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dc5c40e35aa3_16.response = .yes :=
  triggered_iff check_dc5c40e35aa3_16 e
example : tests check_dc5c40e35aa3_16 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
