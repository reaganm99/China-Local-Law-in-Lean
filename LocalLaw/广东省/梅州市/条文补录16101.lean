import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第二十四条（节选）　确因不可移动红色资源保护需要，无法按照标准和规范设置的，由市、县级人民政府消防救援机构会同自然资源、住房城乡建设主管部门制订相应的防火安全保障方案。
分句明示条件·完整前件与指定办理分支
-/
def check_dc5c40e35aa3_24 : Rule :=
  ⟨"确因不可移动红色资源保护需要，无法按照标准和规范设置的", "由市、县级人民政府消防救援机构会同自然资源、住房城乡建设主管部门制订相应的防火安全保障方案", .assignment⟩
theorem rule_dc5c40e35aa3_24 (e : Evidence) :
    applyRule check_dc5c40e35aa3_24 e = result check_dc5c40e35aa3_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dc5c40e35aa3_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dc5c40e35aa3_24.response = .yes :=
  triggered_iff check_dc5c40e35aa3_24 e
example : tests check_dc5c40e35aa3_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
