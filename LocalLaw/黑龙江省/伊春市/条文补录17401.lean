import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第六十条（节选）　本条例未作规定的，法律、法规对城乡规划的制定、实施、修改、管理、监督、行政处罚等已作规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_e661935c6fa3_60 : Rule :=
  ⟨"本条例未作规定的，法律、法规对城乡规划的制定、实施、修改、管理、监督、行政处罚等已作规定的", "从其规定", .referral⟩
theorem rule_e661935c6fa3_60 (e : Evidence) :
    applyRule check_e661935c6fa3_60 e = result check_e661935c6fa3_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e661935c6fa3_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e661935c6fa3_60.response = .yes :=
  triggered_iff check_e661935c6fa3_60 e
example : tests check_e661935c6fa3_60 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
