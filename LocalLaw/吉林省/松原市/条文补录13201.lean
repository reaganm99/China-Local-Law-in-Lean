import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第九条（节选）　国家对生活垃圾分类标准调整的，从其规定。
完整前件与适用依据分支
-/
def check_ce6447a3e0bb_9 : Rule :=
  ⟨"国家对生活垃圾分类标准调整的", "从其规定", .referral⟩
theorem rule_ce6447a3e0bb_9 (e : Evidence) :
    applyRule check_ce6447a3e0bb_9 e = result check_ce6447a3e0bb_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ce6447a3e0bb_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ce6447a3e0bb_9.response = .yes :=
  triggered_iff check_ce6447a3e0bb_9 e
example : tests check_ce6447a3e0bb_9 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
