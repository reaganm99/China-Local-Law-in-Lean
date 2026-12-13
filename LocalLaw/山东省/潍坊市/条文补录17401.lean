import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第三十三条（节选）　违反本条例规定，在不可移动红色文化资源保护范围内从事有损环境和氛围的娱乐、健身以及商业活动的，保护责任人应当及时劝阻；
条件或办理时点对应的完整前件与应办分支
-/
def check_0aed0c475d80_33 : Rule :=
  ⟨"违反本条例规定，在不可移动红色文化资源保护范围内从事有损环境和氛围的娱乐、健身以及商业活动的", "保护责任人应当及时劝阻", .duty⟩
theorem rule_0aed0c475d80_33 (e : Evidence) :
    applyRule check_0aed0c475d80_33 e = result check_0aed0c475d80_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0aed0c475d80_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0aed0c475d80_33.response = .yes :=
  triggered_iff check_0aed0c475d80_33 e
example : tests check_0aed0c475d80_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第五十八条（节选）　调解不成或者当事人不同意调解的，由公安机关交通管理部门出具出警证明，分别送达各方当事人，并告知事故当事人可以申请人民调解委员会进行调解或者依法向人民法院提起诉讼。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_3b38080ff161_58 : Rule :=
  ⟨"调解不成或者当事人不同意调解的", "由公安机关交通管理部门出具出警证明，分别送达各方当事人，并告知事故当事人可以申请人民调解委员会进行调解或者依法向人民法院提起诉讼", .assignment⟩
theorem rule_3b38080ff161_58 (e : Evidence) :
    applyRule check_3b38080ff161_58 e = result check_3b38080ff161_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3b38080ff161_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3b38080ff161_58.response = .yes :=
  triggered_iff check_3b38080ff161_58 e
example : tests check_3b38080ff161_58 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
