import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《张家界市景区无障碍环境建设规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a6d5c33a117da
原文节选
第十五条（节选）　本规定的行为，其他法律法规有规定的，从其规定。
完整前件与适用依据分支
-/
def check_50eba88030dc_15 : Rule :=
  ⟨"本规定的行为，其他法律法规有规定的", "从其规定", .referral⟩
theorem rule_50eba88030dc_15 (e : Evidence) :
    applyRule check_50eba88030dc_15 e = result check_50eba88030dc_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_50eba88030dc_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_50eba88030dc_15.response = .yes :=
  triggered_iff check_50eba88030dc_15 e
example : tests check_50eba88030dc_15 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
