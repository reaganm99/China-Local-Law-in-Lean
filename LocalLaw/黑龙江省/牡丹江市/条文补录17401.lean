import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第十四条（节选）　主席团第一次会议由市人民代表大会常务委员会主任召集并主持，会议推选主席团常务主席后，由主席团常务主席主持。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_4644d65bf309_14 : Rule :=
  ⟨"主席团第一次会议由市人民代表大会常务委员会主任召集并主持，会议推选主席团常务主席后", "由主席团常务主席主持", .assignment⟩
theorem rule_4644d65bf309_14 (e : Evidence) :
    applyRule check_4644d65bf309_14 e = result check_4644d65bf309_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4644d65bf309_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4644d65bf309_14.response = .yes :=
  triggered_iff check_4644d65bf309_14 e
example : tests check_4644d65bf309_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
