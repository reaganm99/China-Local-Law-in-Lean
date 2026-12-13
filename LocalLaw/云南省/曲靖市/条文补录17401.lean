import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第四条（节选）　少数民族聚居的地方在不违反法律法规的情况下，可以按照少数民族风俗习惯开展纠纷化解工作。
条件或办理时点对应的完整前件与可选分支
-/
def check_4a84919ae7a7_4 : Rule :=
  ⟨"少数民族聚居的地方在不违反法律法规的情况下", "可以按照少数民族风俗习惯开展纠纷化解工作", .option⟩
theorem rule_4a84919ae7a7_4 (e : Evidence) :
    applyRule check_4a84919ae7a7_4 e = result check_4a84919ae7a7_4.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a84919ae7a7_4.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a84919ae7a7_4.response = .yes :=
  triggered_iff check_4a84919ae7a7_4 e
example : tests check_4a84919ae7a7_4 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
