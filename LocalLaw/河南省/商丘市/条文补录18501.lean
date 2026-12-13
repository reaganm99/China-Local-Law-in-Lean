import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第二十三条（节选）　因中小学校、幼儿园布局专项规划变更确需拆迁或者占用中小学校、幼儿园校舍和场地的，应当经教育部门同意，报本级人民政府批准，并按照先建设后拆迁原则，在不降低规划标准的前提下就近建设，不具备就近建设条件的，可以适当调整位置异地建设。
按条内指引核对完整前件与可选分支
-/
def check_66a9bb86ca12_23 : Rule :=
  ⟨"因中小学校、幼儿园布局专项规划变更确需拆迁或者占用中小学校、幼儿园校舍和场地的，应当经教育部门同意，报本级人民政府批准，并按照先建设后拆迁原则，在不降低规划标准的前提下就近建设，不具备就近建设条件的", "可以适当调整位置异地建设", .option⟩
theorem rule_66a9bb86ca12_23 (e : Evidence) :
    applyRule check_66a9bb86ca12_23 e = result check_66a9bb86ca12_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_66a9bb86ca12_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_66a9bb86ca12_23.response = .yes :=
  triggered_iff check_66a9bb86ca12_23 e
example : tests check_66a9bb86ca12_23 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第二十三条（节选）　违法行为情节轻微或者社会危害较小的，可以不实施行政强制措施或者不予责令停产停业的行政处罚，确需实施行政强制措施或者责令停产停业的行政处罚的，应当尽可能减少对市场主体正常生产经营活动的影响。
按条内指引核对完整前件与应办分支
-/
def check_fb1d9cc573bc_23 : Rule :=
  ⟨"违法行为情节轻微或者社会危害较小的，可以不实施行政强制措施或者不予责令停产停业的行政处罚，确需实施行政强制措施或者责令停产停业的行政处罚的", "应当尽可能减少对市场主体正常生产经营活动的影响", .duty⟩
theorem rule_fb1d9cc573bc_23 (e : Evidence) :
    applyRule check_fb1d9cc573bc_23 e = result check_fb1d9cc573bc_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fb1d9cc573bc_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fb1d9cc573bc_23.response = .yes :=
  triggered_iff check_fb1d9cc573bc_23 e
example : tests check_fb1d9cc573bc_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
