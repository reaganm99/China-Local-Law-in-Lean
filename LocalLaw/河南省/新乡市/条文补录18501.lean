import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第十四条（节选）　前款规定以外的绿地，建设责任不明确的，由市、县（市、区）人民政府根据实际情况，按照有利于建设、方便养护管理的原则确定。
按条内指引核对完整前件与指定办理分支
-/
def check_bb090d543ca6_14 : Rule :=
  ⟨"前款规定以外的绿地，建设责任不明确的", "由市、县（市、区）人民政府根据实际情况，按照有利于建设、方便养护管理的原则确定", .assignment⟩
theorem rule_bb090d543ca6_14 (e : Evidence) :
    applyRule check_bb090d543ca6_14 e = result check_bb090d543ca6_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bb090d543ca6_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bb090d543ca6_14.response = .yes :=
  triggered_iff check_bb090d543ca6_14 e
example : tests check_bb090d543ca6_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
