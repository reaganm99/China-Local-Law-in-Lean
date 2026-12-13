import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《大同市村务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744799ab360453
原文节选
第二十条（节选）　市、县（区）、乡（镇）人民政府及其有关行政部门的工作人员在指导、服务和监督本条例工作中弄虚作假、玩忽职守、滥用职权的，视情节轻重，由本级人民政府或者有关行政部门给予批评教育或者行政处分。
事项与原文指定办理方
-/
def check_6b9f14cb7402_20 : Rule :=
  ⟨"市、县（区）、乡（镇）人民政府及其有关行政部门的工作人员在指导、服务和监督本条例工作中弄虚作假、玩忽职守、滥用职权的，视情节轻重，", "由本级人民政府或者有关行政部门给予批评教育或者行政处分", .assignment⟩
theorem rule_6b9f14cb7402_20 (e : Evidence) :
    applyRule check_6b9f14cb7402_20 e = result check_6b9f14cb7402_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6b9f14cb7402_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6b9f14cb7402_20.response = .yes :=
  triggered_iff check_6b9f14cb7402_20 e
example : tests check_6b9f14cb7402_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
