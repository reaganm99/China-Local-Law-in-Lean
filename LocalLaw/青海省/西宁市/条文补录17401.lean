import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第五十二条（节选）　司乘人员从车辆内向外抛掷物品的，由公安交通管理部门依照道路交通安全法律法规予以处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_c36ce0762149_52 : Rule :=
  ⟨"司乘人员从车辆内向外抛掷物品的", "由公安交通管理部门依照道路交通安全法律法规予以处罚", .assignment⟩
theorem rule_c36ce0762149_52 (e : Evidence) :
    applyRule check_c36ce0762149_52 e = result check_c36ce0762149_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c36ce0762149_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c36ce0762149_52.response = .yes :=
  triggered_iff check_c36ce0762149_52 e
example : tests check_c36ce0762149_52 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第五十六条（节选）　在网上散布虚假信息，传播低俗淫秽信息，攻击、谩骂他人，违背公序良俗、损害他人合法权益的，由公安机关依照相关法律法规予以处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_c36ce0762149_56 : Rule :=
  ⟨"在网上散布虚假信息，传播低俗淫秽信息，攻击、谩骂他人，违背公序良俗、损害他人合法权益的", "由公安机关依照相关法律法规予以处罚", .assignment⟩
theorem rule_c36ce0762149_56 (e : Evidence) :
    applyRule check_c36ce0762149_56 e = result check_c36ce0762149_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c36ce0762149_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c36ce0762149_56.response = .yes :=
  triggered_iff check_c36ce0762149_56 e
example : tests check_c36ce0762149_56 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
