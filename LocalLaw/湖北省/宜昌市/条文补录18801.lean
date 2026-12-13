import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宜昌市黄柏河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527
原文节选
第三十三条（节选）　前款规定以外的行政处罚权，由流域内县级以上人民政府及其有关行政主管部门依法实施。
事项与原文指定办理方
-/
def check_97c124674c42_33 : Rule :=
  ⟨"前款规定以外的行政处罚权，", "由流域内县级以上人民政府及其有关行政主管部门依法实施", .assignment⟩
theorem rule_97c124674c42_33 (e : Evidence) :
    applyRule check_97c124674c42_33 e = result check_97c124674c42_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_97c124674c42_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_97c124674c42_33.response = .yes :=
  triggered_iff check_97c124674c42_33 e
example : tests check_97c124674c42_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
