import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文节选
第四十条（节选）　本条例规定的行政处罚，按照城市管理相对集中行政处罚权相关规定，应当由城市管理综合行政执法部门行使的，从其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_7cea6337b33b_40 : Rule :=
  ⟨"本条例规定的行政处罚，按照城市管理相对集中行政处罚权相关规定，应当由城市管理综合行政执法部门行使的", "从其规定", .referral⟩
theorem rule_7cea6337b33b_40 (e : Evidence) :
    applyRule check_7cea6337b33b_40 e = result check_7cea6337b33b_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7cea6337b33b_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7cea6337b33b_40.response = .yes :=
  triggered_iff check_7cea6337b33b_40 e
example : tests check_7cea6337b33b_40 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
