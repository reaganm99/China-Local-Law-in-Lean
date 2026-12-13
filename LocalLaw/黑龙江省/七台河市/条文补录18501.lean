import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第四十一条（节选）　对抗拒、阻挠园林行政主管部门工作人员依法执行职务，应当给予治安处罚的，由公安机关依照《中华人民共和国治安管理处罚法》处罚。
按条内指引核对完整前件与指定办理分支
-/
def check_8541475737e4_41 : Rule :=
  ⟨"对抗拒、阻挠园林行政主管部门工作人员依法执行职务，应当给予治安处罚的", "由公安机关依照《中华人民共和国治安管理处罚法》处罚", .assignment⟩
theorem rule_8541475737e4_41 (e : Evidence) :
    applyRule check_8541475737e4_41 e = result check_8541475737e4_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8541475737e4_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8541475737e4_41.response = .yes :=
  triggered_iff check_8541475737e4_41 e
example : tests check_8541475737e4_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
