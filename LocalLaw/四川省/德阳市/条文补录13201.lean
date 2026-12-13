import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《德阳市孝文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d
原文节选
第二十三条（节选）　在孝文化资源保护传承工作中负有管理职责的政府及其部门有玩忽职守、滥用职权、徇私舞弊行为的，由有权机关对负有责任的领导人员和直接责任人员依法给予处分。
完整前件与指定办理分支
-/
def check_14dd5fec70dc_23 : Rule :=
  ⟨"在孝文化资源保护传承工作中负有管理职责的政府及其部门有玩忽职守、滥用职权、徇私舞弊行为的", "由有权机关对负有责任的领导人员和直接责任人员依法给予处分", .assignment⟩
theorem rule_14dd5fec70dc_23 (e : Evidence) :
    applyRule check_14dd5fec70dc_23 e = result check_14dd5fec70dc_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_14dd5fec70dc_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_14dd5fec70dc_23.response = .yes :=
  triggered_iff check_14dd5fec70dc_23 e
example : tests check_14dd5fec70dc_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文节选
第三条（节选）　《中华人民共和国民法典》、国务院《物业管理条例》、《四川省物业管理条例》等法律法规对物业服务区域及设施、业主的权利和义务、业主大会的设立和召开、业主共同决定事项、业主委员会的选举产生和履职、物业服务人的服务、物业的使用与维护以及物业活动的监督管理、法律责任等有规定的，从其规定。
完整前件与适用依据分支
-/
def check_aaa98b92eee5_3 : Rule :=
  ⟨"《中华人民共和国民法典》、国务院《物业管理条例》、《四川省物业管理条例》等法律法规对物业服务区域及设施、业主的权利和义务、业主大会的设立和召开、业主共同决定事项、业主委员会的选举产生和履职、物业服务人的服务、物业的使用与维护以及物业活动的监督管理、法律责任等有规定的", "从其规定", .referral⟩
theorem rule_aaa98b92eee5_3 (e : Evidence) :
    applyRule check_aaa98b92eee5_3 e = result check_aaa98b92eee5_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aaa98b92eee5_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aaa98b92eee5_3.response = .yes :=
  triggered_iff check_aaa98b92eee5_3 e
example : tests check_aaa98b92eee5_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
