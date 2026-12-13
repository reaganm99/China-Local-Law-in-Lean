import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第二十一条（节选）　任何单位或个人对涟江干、支流堤防、护岸和其他水工程设施造成损坏或者造成河道淤积的，由责任者负责修复清淤，逾期不修复清淤的，由水行政主管部门组织修复清淤，所需费用由责任者承担。
按条内指引核对完整前件与指定办理分支
-/
def check_045539edf29e_21 : Rule :=
  ⟨"任何单位或个人对涟江干、支流堤防、护岸和其他水工程设施造成损坏或者造成河道淤积的，由责任者负责修复清淤，逾期不修复清淤的", "由水行政主管部门组织修复清淤，所需费用由责任者承担", .assignment⟩
theorem rule_045539edf29e_21 (e : Evidence) :
    applyRule check_045539edf29e_21 e = result check_045539edf29e_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_045539edf29e_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_045539edf29e_21.response = .yes :=
  triggered_iff check_045539edf29e_21 e
example : tests check_045539edf29e_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
