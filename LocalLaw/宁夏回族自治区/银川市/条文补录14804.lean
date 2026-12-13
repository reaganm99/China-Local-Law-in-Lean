import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《银川市公共安全监控报警系统管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
原文节选
第十一条（节选）　所有权属于国家的，由使用权人或者经营权人负责。
完整前件与指定办理分支
-/
def check_e87cadd6622b_11 : Rule :=
  ⟨"所有权属于国家的", "由使用权人或者经营权人负责", .assignment⟩
theorem rule_e87cadd6622b_11 (e : Evidence) :
    applyRule check_e87cadd6622b_11 e = result check_e87cadd6622b_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e87cadd6622b_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e87cadd6622b_11.response = .yes :=
  triggered_iff check_e87cadd6622b_11 e
example : tests check_e87cadd6622b_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
