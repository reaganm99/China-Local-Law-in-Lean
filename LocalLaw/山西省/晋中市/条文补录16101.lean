import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第二十七条（节选）　列入市人民代表大会会议议程的法规案，交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，终止该法规案的审议。
分句明示条件·完整前件与应办分支
-/
def check_f3155e3327e6_27 : Rule :=
  ⟨"列入市人民代表大会会议议程的法规案，交付表决前，提案人要求撤回的", "应当说明理由，经主席团同意，并向大会报告，终止该法规案的审议", .duty⟩
theorem rule_f3155e3327e6_27 (e : Evidence) :
    applyRule check_f3155e3327e6_27 e = result check_f3155e3327e6_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f3155e3327e6_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f3155e3327e6_27.response = .yes :=
  triggered_iff check_f3155e3327e6_27 e
example : tests check_f3155e3327e6_27 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
