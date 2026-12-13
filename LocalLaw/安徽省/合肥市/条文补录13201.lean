import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《合肥市控制义务教育阶段学生非正常辍学的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd21cb412ac
原文节选
第二十条（节选）　义务教育阶段学生的父母或者其他监护人违反本规定第十三条的，由当地人民政府进行批评教育，并采取必要措施使其子女或者其他被监护人返校就读。
完整前件与指定办理分支
-/
def check_0ae5cfdd4786_20 : Rule :=
  ⟨"义务教育阶段学生的父母或者其他监护人违反本规定第十三条的", "由当地人民政府进行批评教育，并采取必要措施使其子女或者其他被监护人返校就读", .assignment⟩
theorem rule_0ae5cfdd4786_20 (e : Evidence) :
    applyRule check_0ae5cfdd4786_20 e = result check_0ae5cfdd4786_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0ae5cfdd4786_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0ae5cfdd4786_20.response = .yes :=
  triggered_iff check_0ae5cfdd4786_20 e
example : tests check_0ae5cfdd4786_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
