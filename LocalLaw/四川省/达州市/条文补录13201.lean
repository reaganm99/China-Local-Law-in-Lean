import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第三十七条（节选）　国家机关及其工作人员在文明行为促进工作中不履行法定职责或者玩忽职守、滥用职权、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处理。
完整前件与指定办理分支
-/
def check_18b744163704_37 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中不履行法定职责或者玩忽职守、滥用职权、徇私舞弊的", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处理", .assignment⟩
theorem rule_18b744163704_37 (e : Evidence) :
    applyRule check_18b744163704_37 e = result check_18b744163704_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_18b744163704_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_18b744163704_37.response = .yes :=
  triggered_iff check_18b744163704_37 e
example : tests check_18b744163704_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第三条（节选）　《中华人民共和国民法典》、国务院《物业管理条例》、《四川省物业管理条例》等法律法规对物业服务区域及设施、业主的权利和义务、业主大会的设立和召开、业主共同决定事项、业主委员会的选举产生和履职、物业服务人的服务、物业的使用与维护以及物业活动的监督管理、法律责任等已有规定的，从其规定。
完整前件与适用依据分支
-/
def check_098003c0081d_3 : Rule :=
  ⟨"《中华人民共和国民法典》、国务院《物业管理条例》、《四川省物业管理条例》等法律法规对物业服务区域及设施、业主的权利和义务、业主大会的设立和召开、业主共同决定事项、业主委员会的选举产生和履职、物业服务人的服务、物业的使用与维护以及物业活动的监督管理、法律责任等已有规定的", "从其规定", .referral⟩
theorem rule_098003c0081d_3 (e : Evidence) :
    applyRule check_098003c0081d_3 e = result check_098003c0081d_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_098003c0081d_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_098003c0081d_3.response = .yes :=
  triggered_iff check_098003c0081d_3 e
example : tests check_098003c0081d_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
