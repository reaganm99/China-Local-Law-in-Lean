import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第三十七条（节选）　城乡规划主管部门以及其他有关部门有下列情形之一的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评；
按条内指引核对完整前件与指定办理分支
-/
def check_0c9ba6bfcf7f_37 : Rule :=
  ⟨"城乡规划主管部门以及其他有关部门有下列情形之一的", "由本级人民政府或者上级人民政府有关部门责令改正，通报批评", .assignment⟩
theorem rule_0c9ba6bfcf7f_37 (e : Evidence) :
    applyRule check_0c9ba6bfcf7f_37 e = result check_0c9ba6bfcf7f_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0c9ba6bfcf7f_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0c9ba6bfcf7f_37.response = .yes :=
  triggered_iff check_0c9ba6bfcf7f_37 e
example : tests check_0c9ba6bfcf7f_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
