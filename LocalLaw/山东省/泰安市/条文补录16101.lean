import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文节选
第二十八条（节选）　旅游者有不文明行为对泰山景区生态造成不良影响的，由泰山景区管委会、市旅游部门将其纳入游客不文明行为记录，并通报旅游者本人，督促其采取补救措施，挽回不良影响。
分句明示条件·完整前件与指定办理分支
-/
def check_5d28ef99fd9b_28 : Rule :=
  ⟨"旅游者有不文明行为对泰山景区生态造成不良影响的", "由泰山景区管委会、市旅游部门将其纳入游客不文明行为记录，并通报旅游者本人，督促其采取补救措施，挽回不良影响", .assignment⟩
theorem rule_5d28ef99fd9b_28 (e : Evidence) :
    applyRule check_5d28ef99fd9b_28 e = result check_5d28ef99fd9b_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5d28ef99fd9b_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5d28ef99fd9b_28.response = .yes :=
  triggered_iff check_5d28ef99fd9b_28 e
example : tests check_5d28ef99fd9b_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
