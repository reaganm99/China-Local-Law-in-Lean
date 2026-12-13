import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第十七条（节选）　在饮用水水源二级保护区内从事旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
完整前件与应办分支
-/
def check_c4070f56d359_17 : Rule :=
  ⟨"在饮用水水源二级保护区内从事旅游等活动的", "应当按照规定采取措施，防止污染饮用水水体", .duty⟩
theorem rule_c4070f56d359_17 (e : Evidence) :
    applyRule check_c4070f56d359_17 e = result check_c4070f56d359_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c4070f56d359_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c4070f56d359_17.response = .yes :=
  triggered_iff check_c4070f56d359_17 e
example : tests check_c4070f56d359_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
