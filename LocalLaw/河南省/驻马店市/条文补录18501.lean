import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第三十四条（节选）　市、县（区）人民政府有关部门及其工作人员有下列情形之一的，由有关部门和单位责令限期改正；
按条内指引核对完整前件与指定办理分支
-/
def check_2e9d104412a2_34 : Rule :=
  ⟨"市、县（区）人民政府有关部门及其工作人员有下列情形之一的", "由有关部门和单位责令限期改正", .assignment⟩
theorem rule_2e9d104412a2_34 (e : Evidence) :
    applyRule check_2e9d104412a2_34 e = result check_2e9d104412a2_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2e9d104412a2_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2e9d104412a2_34.response = .yes :=
  triggered_iff check_2e9d104412a2_34 e
example : tests check_2e9d104412a2_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
