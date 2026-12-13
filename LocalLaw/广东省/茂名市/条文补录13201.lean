import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第四十九条（节选）　有关村民住宅建设管理的具体事项，本章没有特别规定的，适用第三章有关村庄建设管理的一般规定。
完整前件与适用依据分支
-/
def check_666a5303770d_49 : Rule :=
  ⟨"有关村民住宅建设管理的具体事项，本章没有特别规定的", "适用第三章有关村庄建设管理的一般规定", .referral⟩
theorem rule_666a5303770d_49 (e : Evidence) :
    applyRule check_666a5303770d_49 e = result check_666a5303770d_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_666a5303770d_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_666a5303770d_49.response = .yes :=
  triggered_iff check_666a5303770d_49 e
example : tests check_666a5303770d_49 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
