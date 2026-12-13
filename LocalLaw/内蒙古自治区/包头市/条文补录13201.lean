import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第二十一条（节选）　用人单位合并或者分立时，未能清偿拖欠劳动者工资的，由变更后的单位清偿原单位所拖欠的劳动者工资。
完整前件与指定办理分支
-/
def check_14d503fd401a_21 : Rule :=
  ⟨"用人单位合并或者分立时，未能清偿拖欠劳动者工资的", "由变更后的单位清偿原单位所拖欠的劳动者工资", .assignment⟩
theorem rule_14d503fd401a_21 (e : Evidence) :
    applyRule check_14d503fd401a_21 e = result check_14d503fd401a_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_14d503fd401a_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_14d503fd401a_21.response = .yes :=
  triggered_iff check_14d503fd401a_21 e
example : tests check_14d503fd401a_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第四十条（节选）　离婚后，女方发现男方有隐藏、转移、变卖、毁损夫妻共同财产，或者伪造债务侵占夫妻共同财产中女方应得份额和女方个人财产行为的，有权向人民法院提起诉讼，请求再次分割夫妻共同财产。
完整前件与行权分支
-/
def check_a0e9d924ed5c_40 : Rule :=
  ⟨"离婚后，女方发现男方有隐藏、转移、变卖、毁损夫妻共同财产，或者伪造债务侵占夫妻共同财产中女方应得份额和女方个人财产行为的", "有权向人民法院提起诉讼，请求再次分割夫妻共同财产", .right⟩
theorem rule_a0e9d924ed5c_40 (e : Evidence) :
    applyRule check_a0e9d924ed5c_40 e = result check_a0e9d924ed5c_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a0e9d924ed5c_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a0e9d924ed5c_40.response = .yes :=
  triggered_iff check_a0e9d924ed5c_40 e
example : tests check_a0e9d924ed5c_40 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第四十六条（节选）　老年人合法权益受到侵害的，被侵害人或者其代理人有权要求有关部门处理，或者依法向人民法院提起诉讼。
完整前件与行权分支
-/
def check_a54a85d9a01c_46 : Rule :=
  ⟨"老年人合法权益受到侵害的", "被侵害人或者其代理人有权要求有关部门处理，或者依法向人民法院提起诉讼", .right⟩
theorem rule_a54a85d9a01c_46 (e : Evidence) :
    applyRule check_a54a85d9a01c_46 e = result check_a54a85d9a01c_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a54a85d9a01c_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a54a85d9a01c_46.response = .yes :=
  triggered_iff check_a54a85d9a01c_46 e
example : tests check_a54a85d9a01c_46 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
