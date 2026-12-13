import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《泰州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
原文节选
第二十五条（节选）　本条第二款、第三款规定的激励措施由市人民政府制定具体办法。
事项与原文指定办理方
-/
def check_75d69d44958f_25 : Rule :=
  ⟨"本条第二款、第三款规定的激励措施", "由市人民政府制定具体办法", .assignment⟩
theorem rule_75d69d44958f_25 (e : Evidence) :
    applyRule check_75d69d44958f_25 e = result check_75d69d44958f_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_75d69d44958f_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_75d69d44958f_25.response = .yes :=
  triggered_iff check_75d69d44958f_25 e
example : tests check_75d69d44958f_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
