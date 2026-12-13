import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第六十六条（节选）　法律、法规对城乡规划的制定、实施、修改、管理、监督以及行政处罚已作规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_f83da281729f_66 : Rule :=
  ⟨"法律、法规对城乡规划的制定、实施、修改、管理、监督以及行政处罚已作规定的", "从其规定", .referral⟩
theorem rule_f83da281729f_66 (e : Evidence) :
    applyRule check_f83da281729f_66 e = result check_f83da281729f_66.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f83da281729f_66.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f83da281729f_66.response = .yes :=
  triggered_iff check_f83da281729f_66 e
example : tests check_f83da281729f_66 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
