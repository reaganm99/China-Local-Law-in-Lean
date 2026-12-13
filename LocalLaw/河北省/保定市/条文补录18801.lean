import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第八条（节选）　城市公共汽车客运线网规划是城市公共交通规划的重要组成部分，由市、县级人民政府交通运输主管部门会同发展改革、公安、住房和城乡建设、城市管理综合行政执法、自然资源和规划等部门组织编制，报市、县级人民政府批准后实施。
事项与原文指定办理方
-/
def check_5d78b5f33c4b_8 : Rule :=
  ⟨"城市公共汽车客运线网规划是城市公共交通规划的重要组成部分，", "由市、县级人民政府交通运输主管部门会同发展改革、公安、住房和城乡建设、城市管理综合行政执法、自然资源和规划等部门组织编制，报市、县级人民政府批准后实施", .assignment⟩
theorem rule_5d78b5f33c4b_8 (e : Evidence) :
    applyRule check_5d78b5f33c4b_8 e = result check_5d78b5f33c4b_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5d78b5f33c4b_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5d78b5f33c4b_8.response = .yes :=
  triggered_iff check_5d78b5f33c4b_8 e
example : tests check_5d78b5f33c4b_8 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
