import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第二十三条（节选）　确因不可移动红色文化资源保护需要，无法按照标准和规范设置的，由市、县（区）人民政府消防救援机构和自然资源、住房城乡建设等主管部门共同制订相应的防火安全保障方案。
分句明示条件·完整前件与指定办理分支
-/
def check_c27a8ab3f674_23 : Rule :=
  ⟨"确因不可移动红色文化资源保护需要，无法按照标准和规范设置的", "由市、县（区）人民政府消防救援机构和自然资源、住房城乡建设等主管部门共同制订相应的防火安全保障方案", .assignment⟩
theorem rule_c27a8ab3f674_23 (e : Evidence) :
    applyRule check_c27a8ab3f674_23 e = result check_c27a8ab3f674_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c27a8ab3f674_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c27a8ab3f674_23.response = .yes :=
  triggered_iff check_c27a8ab3f674_23 e
example : tests check_c27a8ab3f674_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
