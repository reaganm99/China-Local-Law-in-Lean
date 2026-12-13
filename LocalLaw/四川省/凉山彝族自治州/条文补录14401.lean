import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第七条（节选）　符合条件的，可以申请知识产权相关资金支持。
完整前件与可选分支
-/
def check_570e1d1c54eb_7 : Rule :=
  ⟨"符合条件的", "可以申请知识产权相关资金支持", .option⟩
theorem rule_570e1d1c54eb_7 (e : Evidence) :
    applyRule check_570e1d1c54eb_7 e = result check_570e1d1c54eb_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_570e1d1c54eb_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_570e1d1c54eb_7.response = .yes :=
  triggered_iff check_570e1d1c54eb_7 e
example : tests check_570e1d1c54eb_7 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
完整前件与适用依据分支
-/
def check_570e1d1c54eb_27 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有规定的", "从其规定", .referral⟩
theorem rule_570e1d1c54eb_27 (e : Evidence) :
    applyRule check_570e1d1c54eb_27 e = result check_570e1d1c54eb_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_570e1d1c54eb_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_570e1d1c54eb_27.response = .yes :=
  triggered_iff check_570e1d1c54eb_27 e
example : tests check_570e1d1c54eb_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
