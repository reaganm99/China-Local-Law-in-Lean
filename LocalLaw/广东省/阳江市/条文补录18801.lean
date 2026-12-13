import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第十四条（节选）　立法规划和立法计划由市人民代表大会常务委员会主任会议（以下简称主任会议）通过并向社会公布。
事项与原文指定办理方
-/
def check_39c4f781ddd1_14 : Rule :=
  ⟨"立法规划和立法计划", "由市人民代表大会常务委员会主任会议（以下简称主任会议）通过并向社会公布", .assignment⟩
theorem rule_39c4f781ddd1_14 (e : Evidence) :
    applyRule check_39c4f781ddd1_14 e = result check_39c4f781ddd1_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_39c4f781ddd1_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_39c4f781ddd1_14.response = .yes :=
  triggered_iff check_39c4f781ddd1_14 e
example : tests check_39c4f781ddd1_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
