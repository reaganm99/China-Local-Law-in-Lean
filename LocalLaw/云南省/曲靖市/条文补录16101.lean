import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第十五条（节选）　立法规划和年度立法计划需要调整的，由法制工作委员会研究提出，经主任会议决定，向社会重新公布。
分句明示条件·完整前件与指定办理分支
-/
def check_79d7e9ae22cb_15 : Rule :=
  ⟨"立法规划和年度立法计划需要调整的", "由法制工作委员会研究提出，经主任会议决定，向社会重新公布", .assignment⟩
theorem rule_79d7e9ae22cb_15 (e : Evidence) :
    applyRule check_79d7e9ae22cb_15 e = result check_79d7e9ae22cb_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_79d7e9ae22cb_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_79d7e9ae22cb_15.response = .yes :=
  triggered_iff check_79d7e9ae22cb_15 e
example : tests check_79d7e9ae22cb_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
