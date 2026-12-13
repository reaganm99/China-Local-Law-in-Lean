import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第三十五条（节选）　机动车停放者违反本条例第二十一条第一项、第二项规定的，由公安机关交通管理部门视情节轻重予以警告或者处以一百元罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_9fa9361329b2_35 : Rule :=
  ⟨"机动车停放者违反本条例第二十一条第一项、第二项规定的", "由公安机关交通管理部门视情节轻重予以警告或者处以一百元罚款", .assignment⟩
theorem rule_9fa9361329b2_35 (e : Evidence) :
    applyRule check_9fa9361329b2_35 e = result check_9fa9361329b2_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9fa9361329b2_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9fa9361329b2_35.response = .yes :=
  triggered_iff check_9fa9361329b2_35 e
example : tests check_9fa9361329b2_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
