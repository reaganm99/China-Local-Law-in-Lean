import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第三十八条（节选）　有关部门和单位在文明行为促进工作中不履行、不正确履行职责或者有其他玩忽职守、滥用职权、徇私舞弊行为的，由有权机关对直接负责的主管人员和其他直接责任人员依法处理。
完整前件与指定办理分支
-/
def check_96e99a09e514_38 : Rule :=
  ⟨"有关部门和单位在文明行为促进工作中不履行、不正确履行职责或者有其他玩忽职守、滥用职权、徇私舞弊行为的", "由有权机关对直接负责的主管人员和其他直接责任人员依法处理", .assignment⟩
theorem rule_96e99a09e514_38 (e : Evidence) :
    applyRule check_96e99a09e514_38 e = result check_96e99a09e514_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_96e99a09e514_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_96e99a09e514_38.response = .yes :=
  triggered_iff check_96e99a09e514_38 e
example : tests check_96e99a09e514_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《铜陵市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d6ff3095b3b
原文节选
第十九条（节选）　城市管理部门和其他有关部门的工作人员在餐厨垃圾监督管理活动中，玩忽职守、滥用职权、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法处理。
完整前件与指定办理分支
-/
def check_0a50ec50996c_19 : Rule :=
  ⟨"城市管理部门和其他有关部门的工作人员在餐厨垃圾监督管理活动中，玩忽职守、滥用职权、徇私舞弊的", "由有权机关对直接负责的主管人员和其他直接责任人员依法处理", .assignment⟩
theorem rule_0a50ec50996c_19 (e : Evidence) :
    applyRule check_0a50ec50996c_19 e = result check_0a50ec50996c_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0a50ec50996c_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0a50ec50996c_19.response = .yes :=
  triggered_iff check_0a50ec50996c_19 e
example : tests check_0a50ec50996c_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
