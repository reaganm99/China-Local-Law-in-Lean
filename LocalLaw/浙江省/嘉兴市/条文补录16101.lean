import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《嘉兴市智能网联车辆道路测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83
原文节选
第二十一条（节选）　智能网联车辆发生道路交通安全违法行为，属于驾驶人或者安全员操作责任的，由公安机关交通管理部门依法对驾驶人或者安全员进行处理；
分句明示条件·完整前件与指定办理分支
-/
def check_2a059e1b9798_21 : Rule :=
  ⟨"智能网联车辆发生道路交通安全违法行为，属于驾驶人或者安全员操作责任的", "由公安机关交通管理部门依法对驾驶人或者安全员进行处理", .assignment⟩
theorem rule_2a059e1b9798_21 (e : Evidence) :
    applyRule check_2a059e1b9798_21 e = result check_2a059e1b9798_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2a059e1b9798_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2a059e1b9798_21.response = .yes :=
  triggered_iff check_2a059e1b9798_21 e
example : tests check_2a059e1b9798_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《嘉兴市智能网联车辆道路测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83
原文节选
第二十二条（节选）　智能网联车辆发生交通事故的，由公安机关交通管理部门根据事故各方的行为对事故发生所起的作用以及过错严重程度，确定各方的事故责任。
分句明示条件·完整前件与指定办理分支
-/
def check_2a059e1b9798_22 : Rule :=
  ⟨"智能网联车辆发生交通事故的", "由公安机关交通管理部门根据事故各方的行为对事故发生所起的作用以及过错严重程度，确定各方的事故责任", .assignment⟩
theorem rule_2a059e1b9798_22 (e : Evidence) :
    applyRule check_2a059e1b9798_22 e = result check_2a059e1b9798_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2a059e1b9798_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2a059e1b9798_22.response = .yes :=
  triggered_iff check_2a059e1b9798_22 e
example : tests check_2a059e1b9798_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
