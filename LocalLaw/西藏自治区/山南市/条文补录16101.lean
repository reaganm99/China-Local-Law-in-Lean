import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第三十四条（节选）　举办焰火晚会以及其他大型焰火燃放活动的，主办单位应当按照分级管理的规定，向有关人民政府公安部门提出申请，在取得公安部门许可后方可燃放。
分句明示条件·完整前件与应办分支
-/
def check_45e070625b82_34 : Rule :=
  ⟨"举办焰火晚会以及其他大型焰火燃放活动的", "主办单位应当按照分级管理的规定，向有关人民政府公安部门提出申请，在取得公安部门许可后方可燃放", .duty⟩
theorem rule_45e070625b82_34 (e : Evidence) :
    applyRule check_45e070625b82_34 e = result check_45e070625b82_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_45e070625b82_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_45e070625b82_34.response = .yes :=
  triggered_iff check_45e070625b82_34 e
example : tests check_45e070625b82_34 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
