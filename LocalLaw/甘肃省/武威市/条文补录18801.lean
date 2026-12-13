import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第五十条（节选）　搁置审议满两年的，或者经主任会议提出的、全体会议同意暂不付表决满两年且没有再次列入会议议程审议的法规案，由主任会议向常务委员会报告，该法规案终止审议。
事项与原文指定办理方
-/
def check_2655412843ea_50 : Rule :=
  ⟨"搁置审议满两年的，或者经主任会议提出的、全体会议同意暂不付表决满两年且没有再次列入会议议程审议的法规案，", "由主任会议向常务委员会报告，该法规案终止审议", .assignment⟩
theorem rule_2655412843ea_50 (e : Evidence) :
    applyRule check_2655412843ea_50 e = result check_2655412843ea_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2655412843ea_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2655412843ea_50.response = .yes :=
  triggered_iff check_2655412843ea_50 e
example : tests check_2655412843ea_50 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
