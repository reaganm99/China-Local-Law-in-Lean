import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《绥化市规模以下畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014
原文节选
第二十三条（节选）　其他畜禽养殖规模由市人民政府划定标准。
事项与原文指定办理方
-/
def check_7b4c070c6a9b_23 : Rule :=
  ⟨"其他畜禽养殖规模", "由市人民政府划定标准", .assignment⟩
theorem rule_7b4c070c6a9b_23 (e : Evidence) :
    applyRule check_7b4c070c6a9b_23 e = result check_7b4c070c6a9b_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7b4c070c6a9b_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7b4c070c6a9b_23.response = .yes :=
  triggered_iff check_7b4c070c6a9b_23 e
example : tests check_7b4c070c6a9b_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
