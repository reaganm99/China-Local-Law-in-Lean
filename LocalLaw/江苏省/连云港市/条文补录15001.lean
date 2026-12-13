import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第十八条（节选）　在集中式饮用水水源二级保护区内从事旅游等经营活动的，应当采取措施防止污染饮用水水体。
完整前件与应办分支
-/
def check_52b7c05a78a8_18 : Rule :=
  ⟨"在集中式饮用水水源二级保护区内从事旅游等经营活动的", "应当采取措施防止污染饮用水水体", .duty⟩
theorem rule_52b7c05a78a8_18 (e : Evidence) :
    applyRule check_52b7c05a78a8_18 e = result check_52b7c05a78a8_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_52b7c05a78a8_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_52b7c05a78a8_18.response = .yes :=
  triggered_iff check_52b7c05a78a8_18 e
example : tests check_52b7c05a78a8_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
