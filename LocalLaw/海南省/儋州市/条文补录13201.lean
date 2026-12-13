import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《儋州市矿山生态修复规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2
原文节选
第二十六条（节选）　违反本规定的行为，根据国家和本省规定已实施综合行政执法管理的，从其规定。
完整前件与适用依据分支
-/
def check_8287cffa24ff_26 : Rule :=
  ⟨"违反本规定的行为，根据国家和本省规定已实施综合行政执法管理的", "从其规定", .referral⟩
theorem rule_8287cffa24ff_26 (e : Evidence) :
    applyRule check_8287cffa24ff_26 e = result check_8287cffa24ff_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8287cffa24ff_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8287cffa24ff_26.response = .yes :=
  triggered_iff check_8287cffa24ff_26 e
example : tests check_8287cffa24ff_26 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《儋州市矿山生态修复规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2
原文节选
第二十七条（节选）　矿山生态修复涉及土地复垦的，依照有关土地复垦的法律法规执行。
完整前件与适用依据分支
-/
def check_8287cffa24ff_27 : Rule :=
  ⟨"矿山生态修复涉及土地复垦的", "依照有关土地复垦的法律法规执行", .referral⟩
theorem rule_8287cffa24ff_27 (e : Evidence) :
    applyRule check_8287cffa24ff_27 e = result check_8287cffa24ff_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8287cffa24ff_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8287cffa24ff_27.response = .yes :=
  triggered_iff check_8287cffa24ff_27 e
example : tests check_8287cffa24ff_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
