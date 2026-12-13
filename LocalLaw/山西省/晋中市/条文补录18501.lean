import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第三十条（节选）　教育、规划和自然资源、住房和城乡建设、行政审批等部门及其工作人员有下列情形之一的，由有关行政部门责令限期改正，通报批评；
按条内指引核对完整前件与指定办理分支
-/
def check_0515e26b9ec8_30 : Rule :=
  ⟨"教育、规划和自然资源、住房和城乡建设、行政审批等部门及其工作人员有下列情形之一的", "由有关行政部门责令限期改正，通报批评", .assignment⟩
theorem rule_0515e26b9ec8_30 (e : Evidence) :
    applyRule check_0515e26b9ec8_30 e = result check_0515e26b9ec8_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0515e26b9ec8_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0515e26b9ec8_30.response = .yes :=
  triggered_iff check_0515e26b9ec8_30 e
example : tests check_0515e26b9ec8_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
