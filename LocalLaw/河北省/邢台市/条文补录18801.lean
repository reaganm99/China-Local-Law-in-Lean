import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第十条（节选）　其他拟保护对象，由相关行业主管部门会同住房和城乡建设、文物等主管部门，征求利害关系人和社会公众意见，并经专家论证、社会公示等程序，报同级人民政府批准后列入保护名录。
事项与原文指定办理方
-/
def check_30d470be526d_10 : Rule :=
  ⟨"其他拟保护对象，", "由相关行业主管部门会同住房和城乡建设、文物等主管部门，征求利害关系人和社会公众意见，并经专家论证、社会公示等程序，报同级人民政府批准后列入保护名录", .assignment⟩
theorem rule_30d470be526d_10 (e : Evidence) :
    applyRule check_30d470be526d_10 e = result check_30d470be526d_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_30d470be526d_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_30d470be526d_10.response = .yes :=
  triggered_iff check_30d470be526d_10 e
example : tests check_30d470be526d_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
