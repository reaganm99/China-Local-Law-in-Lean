import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《邵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
原文节选
第十一条（节选）　未成年人父母或者其他监护人，因外出务工或者其他原因委托其他成年人照看的，应当经常看望或者问候，以健康的思想、良好的品行和适当的方法教育和影响未成年人；
条件或办理时点对应的完整前件与应办分支
-/
def check_e495f8387536_11 : Rule :=
  ⟨"未成年人父母或者其他监护人，因外出务工或者其他原因委托其他成年人照看的", "应当经常看望或者问候，以健康的思想、良好的品行和适当的方法教育和影响未成年人", .duty⟩
theorem rule_e495f8387536_11 (e : Evidence) :
    applyRule check_e495f8387536_11 e = result check_e495f8387536_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e495f8387536_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e495f8387536_11.response = .yes :=
  triggered_iff check_e495f8387536_11 e
example : tests check_e495f8387536_11 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
