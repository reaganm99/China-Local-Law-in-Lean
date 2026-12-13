import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文节选
第九条（节选）　单位因特殊工作需要饲养大型犬、烈性犬，在邯郸市主城区和邯郸经济开发区内起步区的规划范围的，由市公安部门养犬管理机构批准；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_4695495632b4_9 : Rule :=
  ⟨"单位因特殊工作需要饲养大型犬、烈性犬，在邯郸市主城区和邯郸经济开发区内起步区的规划范围的", "由市公安部门养犬管理机构批准", .assignment⟩
theorem rule_4695495632b4_9 (e : Evidence) :
    applyRule check_4695495632b4_9 e = result check_4695495632b4_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4695495632b4_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4695495632b4_9.response = .yes :=
  triggered_iff check_4695495632b4_9 e
example : tests check_4695495632b4_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
