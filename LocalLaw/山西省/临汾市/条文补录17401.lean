import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第十六条（节选）　对拒不改正的，应当及时报告所在地县（市、区）人民政府环境卫生主管部门；
条件或办理时点对应的完整前件与应办分支
-/
def check_fd6de7a768f1_16 : Rule :=
  ⟨"对拒不改正的", "应当及时报告所在地县（市、区）人民政府环境卫生主管部门", .duty⟩
theorem rule_fd6de7a768f1_16 (e : Evidence) :
    applyRule check_fd6de7a768f1_16 e = result check_fd6de7a768f1_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fd6de7a768f1_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fd6de7a768f1_16.response = .yes :=
  triggered_iff check_fd6de7a768f1_16 e
example : tests check_fd6de7a768f1_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第二十七条（节选）　煤矿企业解散或者关闭、破产的，由煤矿企业出资人或者其上级主管部门负责；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_d442be7e0010_27 : Rule :=
  ⟨"煤矿企业解散或者关闭、破产的", "由煤矿企业出资人或者其上级主管部门负责", .assignment⟩
theorem rule_d442be7e0010_27 (e : Evidence) :
    applyRule check_d442be7e0010_27 e = result check_d442be7e0010_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d442be7e0010_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d442be7e0010_27.response = .yes :=
  triggered_iff check_d442be7e0010_27 e
example : tests check_d442be7e0010_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
