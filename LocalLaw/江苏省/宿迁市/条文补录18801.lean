import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第十七条（节选）　业主委员会由业主大会依法选举产生，履行业主大会赋予的职责，执行业主大会决定的事项，接受业主的监督。
事项与原文指定办理方
-/
def check_9df7081475d8_17 : Rule :=
  ⟨"业主委员会", "由业主大会依法选举产生，履行业主大会赋予的职责，执行业主大会决定的事项，接受业主的监督", .assignment⟩
theorem rule_9df7081475d8_17 (e : Evidence) :
    applyRule check_9df7081475d8_17 e = result check_9df7081475d8_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9df7081475d8_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9df7081475d8_17.response = .yes :=
  triggered_iff check_9df7081475d8_17 e
example : tests check_9df7081475d8_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第五十七条（节选）　本条例规定的城市园林绿化损坏赔偿费标准，由市物价、财政部门会同市绿化行政主管部门制定。
事项与原文指定办理方
-/
def check_bd5ad874cf01_57 : Rule :=
  ⟨"本条例规定的城市园林绿化损坏赔偿费标准，", "由市物价、财政部门会同市绿化行政主管部门制定", .assignment⟩
theorem rule_bd5ad874cf01_57 (e : Evidence) :
    applyRule check_bd5ad874cf01_57 e = result check_bd5ad874cf01_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bd5ad874cf01_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bd5ad874cf01_57.response = .yes :=
  triggered_iff check_bd5ad874cf01_57 e
example : tests check_bd5ad874cf01_57 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
