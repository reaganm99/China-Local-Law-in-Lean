import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文节选
第二十四条（节选）　获准使用“吐鲁番葡萄干”地理标志专用标志、证明商标的，应当在其产品上标注该专用标志。
完整前件与应办分支
-/
def check_c22d4a6dd07b_24 : Rule :=
  ⟨"获准使用“吐鲁番葡萄干”地理标志专用标志、证明商标的", "应当在其产品上标注该专用标志", .duty⟩
theorem rule_c22d4a6dd07b_24 (e : Evidence) :
    applyRule check_c22d4a6dd07b_24 e = result check_c22d4a6dd07b_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c22d4a6dd07b_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c22d4a6dd07b_24.response = .yes :=
  triggered_iff check_c22d4a6dd07b_24 e
example : tests check_c22d4a6dd07b_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
