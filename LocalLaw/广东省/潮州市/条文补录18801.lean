import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《潮州市生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45
原文节选
第九条（节选）　对生物多样性保护成绩显著的单位和个人，由市、县（区）人民政府按照国家和省有关规定给予奖励和表彰。
事项与原文指定办理方
-/
def check_6de722df97af_9 : Rule :=
  ⟨"对生物多样性保护成绩显著的单位和个人，", "由市、县（区）人民政府按照国家和省有关规定给予奖励和表彰", .assignment⟩
theorem rule_6de722df97af_9 (e : Evidence) :
    applyRule check_6de722df97af_9 e = result check_6de722df97af_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6de722df97af_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6de722df97af_9.response = .yes :=
  triggered_iff check_6de722df97af_9 e
example : tests check_6de722df97af_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
