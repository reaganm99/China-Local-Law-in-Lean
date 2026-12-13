import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第十五条（节选）　确需引入的，由保护区管理机构组织论证后，报有审批权限的主管部门批准。
完整前件与指定办理分支
-/
def check_8ea69aa23dd1_15 : Rule :=
  ⟨"确需引入的", "由保护区管理机构组织论证后，报有审批权限的主管部门批准", .assignment⟩
theorem rule_8ea69aa23dd1_15 (e : Evidence) :
    applyRule check_8ea69aa23dd1_15 e = result check_8ea69aa23dd1_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8ea69aa23dd1_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8ea69aa23dd1_15.response = .yes :=
  triggered_iff check_8ea69aa23dd1_15 e
example : tests check_8ea69aa23dd1_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
