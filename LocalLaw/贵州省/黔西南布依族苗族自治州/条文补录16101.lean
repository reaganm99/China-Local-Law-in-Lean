import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第十四条（节选）　列入自治州人民代表大会会议议程的单行条例、地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该单行条例、地方性法规案的审议即行终止。
分句明示条件·完整前件与应办分支
-/
def check_236d998a8ac7_14 : Rule :=
  ⟨"列入自治州人民代表大会会议议程的单行条例、地方性法规案，在交付表决前，提案人要求撤回的", "应当说明理由，经主席团同意，并向大会报告，对该单行条例、地方性法规案的审议即行终止", .duty⟩
theorem rule_236d998a8ac7_14 (e : Evidence) :
    applyRule check_236d998a8ac7_14 e = result check_236d998a8ac7_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_236d998a8ac7_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_236d998a8ac7_14.response = .yes :=
  triggered_iff check_236d998a8ac7_14 e
example : tests check_236d998a8ac7_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
