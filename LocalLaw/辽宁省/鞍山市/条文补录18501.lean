import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第四十一条（节选）　违反本条例的行为，涉及建设、规划、房地产开发、土地、工商、物价、技术监督等部门管理权限的，由上述部门依据有关法律、法规、规章予以处罚。
按条内指引核对完整前件与指定办理分支
-/
def check_0b7d940cc60a_41 : Rule :=
  ⟨"违反本条例的行为，涉及建设、规划、房地产开发、土地、工商、物价、技术监督等部门管理权限的", "由上述部门依据有关法律、法规、规章予以处罚", .assignment⟩
theorem rule_0b7d940cc60a_41 (e : Evidence) :
    applyRule check_0b7d940cc60a_41 e = result check_0b7d940cc60a_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0b7d940cc60a_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0b7d940cc60a_41.response = .yes :=
  triggered_iff check_0b7d940cc60a_41 e
example : tests check_0b7d940cc60a_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
