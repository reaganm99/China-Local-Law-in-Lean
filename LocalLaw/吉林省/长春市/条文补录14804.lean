import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第三十六条（节选）　乘客不予配合的，出租汽车驾驶员可以终止服务。
完整前件与可选分支
-/
def check_b03e8c085231_36 : Rule :=
  ⟨"乘客不予配合的", "出租汽车驾驶员可以终止服务", .option⟩
theorem rule_b03e8c085231_36 (e : Evidence) :
    applyRule check_b03e8c085231_36 e = result check_b03e8c085231_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b03e8c085231_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b03e8c085231_36.response = .yes :=
  triggered_iff check_b03e8c085231_36 e
example : tests check_b03e8c085231_36 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第四十八条（节选）　市场监管、网信等部门在监督检查活动中发现已取得许可的出租汽车经营者和车辆不再具备本条例所规定的许可条件的，应当及时将相关信息反馈交通运输主管部门。
完整前件与应办分支
-/
def check_b03e8c085231_48 : Rule :=
  ⟨"市场监管、网信等部门在监督检查活动中发现已取得许可的出租汽车经营者和车辆不再具备本条例所规定的许可条件的", "应当及时将相关信息反馈交通运输主管部门", .duty⟩
theorem rule_b03e8c085231_48 (e : Evidence) :
    applyRule check_b03e8c085231_48 e = result check_b03e8c085231_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b03e8c085231_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b03e8c085231_48.response = .yes :=
  triggered_iff check_b03e8c085231_48 e
example : tests check_b03e8c085231_48 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
