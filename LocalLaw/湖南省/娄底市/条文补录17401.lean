import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文节选
第三十四条（节选）　逾期不拆除的，根据《中华人民共和国城乡规划法》第六十五条的规定，组织拆除。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_a48e59a5e5f7_34 : Rule :=
  ⟨"逾期不拆除的", "根据《中华人民共和国城乡规划法》第六十五条的规定，组织拆除", .referral⟩
theorem rule_a48e59a5e5f7_34 (e : Evidence) :
    applyRule check_a48e59a5e5f7_34 e = result check_a48e59a5e5f7_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a48e59a5e5f7_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a48e59a5e5f7_34.response = .yes :=
  triggered_iff check_a48e59a5e5f7_34 e
example : tests check_a48e59a5e5f7_34 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文节选
第三十五条（节选）　本条例未规定法律责任的行为，法律和其他法规有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_a48e59a5e5f7_35 : Rule :=
  ⟨"本条例未规定法律责任的行为，法律和其他法规有规定的", "从其规定", .referral⟩
theorem rule_a48e59a5e5f7_35 (e : Evidence) :
    applyRule check_a48e59a5e5f7_35 e = result check_a48e59a5e5f7_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a48e59a5e5f7_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a48e59a5e5f7_35.response = .yes :=
  triggered_iff check_a48e59a5e5f7_35 e
example : tests check_a48e59a5e5f7_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
