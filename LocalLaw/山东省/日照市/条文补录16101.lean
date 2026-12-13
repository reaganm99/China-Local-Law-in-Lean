import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第十七条（节选）　直接或者间接向饮用水水源准保护区排放废水、污水的，应当符合国家及省规定的排放标准，禁止超标排放。
分句明示条件·完整前件与应办分支
-/
def check_bf14dc861168_17 : Rule :=
  ⟨"直接或者间接向饮用水水源准保护区排放废水、污水的", "应当符合国家及省规定的排放标准，禁止超标排放", .duty⟩
theorem rule_bf14dc861168_17 (e : Evidence) :
    applyRule check_bf14dc861168_17 e = result check_bf14dc861168_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bf14dc861168_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bf14dc861168_17.response = .yes :=
  triggered_iff check_bf14dc861168_17 e
example : tests check_bf14dc861168_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
