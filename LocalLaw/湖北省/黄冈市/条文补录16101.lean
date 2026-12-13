import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第十八条（节选）　在城市公共场所、乡村等陆域发现畜禽尸体的，由所在地乡（镇）人民政府、街道办事处组织收集处理；
分句明示条件·完整前件与指定办理分支
-/
def check_6d3924ce6023_18 : Rule :=
  ⟨"在城市公共场所、乡村等陆域发现畜禽尸体的", "由所在地乡（镇）人民政府、街道办事处组织收集处理", .assignment⟩
theorem rule_6d3924ce6023_18 (e : Evidence) :
    applyRule check_6d3924ce6023_18 e = result check_6d3924ce6023_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6d3924ce6023_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6d3924ce6023_18.response = .yes :=
  triggered_iff check_6d3924ce6023_18 e
example : tests check_6d3924ce6023_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
