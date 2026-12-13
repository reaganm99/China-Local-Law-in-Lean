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
第二十七条（节选）　采取划拨方式供地设立的中小学校、幼儿园终止办学（园）的，经教育行政部门确认不再用于教育时，由规划和自然资源部门依法收回国有土地使用权。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_0515e26b9ec8_27 : Rule :=
  ⟨"采取划拨方式供地设立的中小学校、幼儿园终止办学（园）的，经教育行政部门确认不再用于教育时", "由规划和自然资源部门依法收回国有土地使用权", .assignment⟩
theorem rule_0515e26b9ec8_27 (e : Evidence) :
    applyRule check_0515e26b9ec8_27 e = result check_0515e26b9ec8_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0515e26b9ec8_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0515e26b9ec8_27.response = .yes :=
  triggered_iff check_0515e26b9ec8_27 e
example : tests check_0515e26b9ec8_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
