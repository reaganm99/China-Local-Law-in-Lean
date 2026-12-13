import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第十五条（节选）　不可移动红色文化资源自公布之日起一年内，由所在地县（市、区）人民政府合理划定保护范围并向社会公布。
事项与原文指定办理方
-/
def check_1215724c5a0a_15 : Rule :=
  ⟨"不可移动红色文化资源自公布之日起一年内，", "由所在地县（市、区）人民政府合理划定保护范围并向社会公布", .assignment⟩
theorem rule_1215724c5a0a_15 (e : Evidence) :
    applyRule check_1215724c5a0a_15 e = result check_1215724c5a0a_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1215724c5a0a_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1215724c5a0a_15.response = .yes :=
  triggered_iff check_1215724c5a0a_15 e
example : tests check_1215724c5a0a_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
