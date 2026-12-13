import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第八十一条（节选）　不予配合的，由卫生健康主管部门追究其责任。
按条内指引核对完整前件与指定办理分支
-/
def check_c558358b5288_81 : Rule :=
  ⟨"不予配合的", "由卫生健康主管部门追究其责任", .assignment⟩
theorem rule_c558358b5288_81 (e : Evidence) :
    applyRule check_c558358b5288_81 e = result check_c558358b5288_81.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c558358b5288_81.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c558358b5288_81.response = .yes :=
  triggered_iff check_c558358b5288_81 e
example : tests check_c558358b5288_81 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
