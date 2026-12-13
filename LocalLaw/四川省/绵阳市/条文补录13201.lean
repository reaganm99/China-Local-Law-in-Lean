import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第四十二条（节选）　负有历史建筑和历史文化街区保护职责的行政机关及其工作人员不履行法定职责，发现违法行为不依法查处或者有其他滥用职权、玩忽职守、徇私舞弊行为的，由有权机关对直接负责的主管人员和其他直接责任人员依法处理。
完整前件与指定办理分支
-/
def check_08d775fd3901_42 : Rule :=
  ⟨"负有历史建筑和历史文化街区保护职责的行政机关及其工作人员不履行法定职责，发现违法行为不依法查处或者有其他滥用职权、玩忽职守、徇私舞弊行为的", "由有权机关对直接负责的主管人员和其他直接责任人员依法处理", .assignment⟩
theorem rule_08d775fd3901_42 (e : Evidence) :
    applyRule check_08d775fd3901_42 e = result check_08d775fd3901_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_08d775fd3901_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_08d775fd3901_42.response = .yes :=
  triggered_iff check_08d775fd3901_42 e
example : tests check_08d775fd3901_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第十一条（节选）　《中华人民共和国民法典》《物业管理条例》《四川省物业管理条例》对业主的权利和义务、业主大会的设立和召开、业主共同决定事项、业主委员会的选举产生和履职、物业服务人的服务、物业的使用与维护、物业活动的监督管理等有规定的，从其规定。
完整前件与适用依据分支
-/
def check_f64256987074_11 : Rule :=
  ⟨"《中华人民共和国民法典》《物业管理条例》《四川省物业管理条例》对业主的权利和义务、业主大会的设立和召开、业主共同决定事项、业主委员会的选举产生和履职、物业服务人的服务、物业的使用与维护、物业活动的监督管理等有规定的", "从其规定", .referral⟩
theorem rule_f64256987074_11 (e : Evidence) :
    applyRule check_f64256987074_11 e = result check_f64256987074_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f64256987074_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f64256987074_11.response = .yes :=
  triggered_iff check_f64256987074_11 e
example : tests check_f64256987074_11 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
