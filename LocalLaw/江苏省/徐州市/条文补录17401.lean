import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文节选
第三十四条（节选）　饲养犬只干扰他人正常生活，以及放任犬只恐吓他人、驱使犬只伤害他人的，由公安部门依照《中华人民共和国治安管理处罚法》的规定进行处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_eec5fca10179_34 : Rule :=
  ⟨"饲养犬只干扰他人正常生活，以及放任犬只恐吓他人、驱使犬只伤害他人的", "由公安部门依照《中华人民共和国治安管理处罚法》的规定进行处罚", .assignment⟩
theorem rule_eec5fca10179_34 (e : Evidence) :
    applyRule check_eec5fca10179_34 e = result check_eec5fca10179_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eec5fca10179_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eec5fca10179_34.response = .yes :=
  triggered_iff check_eec5fca10179_34 e
example : tests check_eec5fca10179_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文节选
第十条（节选）　县（市）范围内的，由建设单位或者产权所有人向县（市）住房和城乡建设部门提出申请，县（市）住房和城乡建设部门征求同级民政部门的意见后批准。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_9d4a8e95732d_10 : Rule :=
  ⟨"县（市）范围内的", "由建设单位或者产权所有人向县（市）住房和城乡建设部门提出申请，县（市）住房和城乡建设部门征求同级民政部门的意见后批准", .assignment⟩
theorem rule_9d4a8e95732d_10 (e : Evidence) :
    applyRule check_9d4a8e95732d_10 e = result check_9d4a8e95732d_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9d4a8e95732d_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9d4a8e95732d_10.response = .yes :=
  triggered_iff check_9d4a8e95732d_10 e
example : tests check_9d4a8e95732d_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
