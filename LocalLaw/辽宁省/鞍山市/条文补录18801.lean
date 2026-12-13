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
第五条（节选）　集体所有的房屋，由集体组织依法行使经营和管理的权利并承担相应的义务。
事项与原文指定办理方
-/
def check_0b7d940cc60a_5 : Rule :=
  ⟨"集体所有的房屋，", "由集体组织依法行使经营和管理的权利并承担相应的义务", .assignment⟩
theorem rule_0b7d940cc60a_5 (e : Evidence) :
    applyRule check_0b7d940cc60a_5 e = result check_0b7d940cc60a_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0b7d940cc60a_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0b7d940cc60a_5.response = .yes :=
  triggered_iff check_0b7d940cc60a_5 e
example : tests check_0b7d940cc60a_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
