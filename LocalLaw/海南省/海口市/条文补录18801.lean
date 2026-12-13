import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第八十三条（节选）　对违反本条例的行为，除本条例已规定处罚的外，由有关行政主管部门依照有关法律、法规予以处罚；
事项与原文指定办理方
-/
def check_e7d249ff2f7c_83 : Rule :=
  ⟨"对违反本条例的行为，除本条例已规定处罚的外，", "由有关行政主管部门依照有关法律、法规予以处罚", .assignment⟩
theorem rule_e7d249ff2f7c_83 (e : Evidence) :
    applyRule check_e7d249ff2f7c_83 e = result check_e7d249ff2f7c_83.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e7d249ff2f7c_83.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e7d249ff2f7c_83.response = .yes :=
  triggered_iff check_e7d249ff2f7c_83 e
example : tests check_e7d249ff2f7c_83 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
