import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文节选
第四十一条（节选）　国家机关及其工作人员违反本条例规定，在文明行为促进工作中失职、渎职或者其他未正确履行职责的，由其上级主管部门、监察机关或者所在单位依法处理。
完整前件与指定办理分支
-/
def check_f7999c9f8478_41 : Rule :=
  ⟨"国家机关及其工作人员违反本条例规定，在文明行为促进工作中失职、渎职或者其他未正确履行职责的", "由其上级主管部门、监察机关或者所在单位依法处理", .assignment⟩
theorem rule_f7999c9f8478_41 (e : Evidence) :
    applyRule check_f7999c9f8478_41 e = result check_f7999c9f8478_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f7999c9f8478_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f7999c9f8478_41.response = .yes :=
  triggered_iff check_f7999c9f8478_41 e
example : tests check_f7999c9f8478_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
