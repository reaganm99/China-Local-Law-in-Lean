import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第三十七条（节选）　违反本条例第十六条第一款、第十九条第一款、第二十六条第二款规定，有下列情形之一的，由民政部门责令限期改正；
按条内指引核对完整前件与指定办理分支
-/
def check_e2dbbb55ca39_37 : Rule :=
  ⟨"违反本条例第十六条第一款、第十九条第一款、第二十六条第二款规定，有下列情形之一的", "由民政部门责令限期改正", .assignment⟩
theorem rule_e2dbbb55ca39_37 (e : Evidence) :
    applyRule check_e2dbbb55ca39_37 e = result check_e2dbbb55ca39_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e2dbbb55ca39_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e2dbbb55ca39_37.response = .yes :=
  triggered_iff check_e2dbbb55ca39_37 e
example : tests check_e2dbbb55ca39_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
