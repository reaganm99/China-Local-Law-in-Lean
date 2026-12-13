import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第七条（节选）　对在保护渔业资源做出显著成绩的单位和个人，由自治州、地区、县（市）人民政府或者渔业行政主管部门给予表彰。
事项与原文指定办理方
-/
def check_44a28eeead2a_7 : Rule :=
  ⟨"对在保护渔业资源做出显著成绩的单位和个人，", "由自治州、地区、县（市）人民政府或者渔业行政主管部门给予表彰", .assignment⟩
theorem rule_44a28eeead2a_7 (e : Evidence) :
    applyRule check_44a28eeead2a_7 e = result check_44a28eeead2a_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_44a28eeead2a_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_44a28eeead2a_7.response = .yes :=
  triggered_iff check_44a28eeead2a_7 e
example : tests check_44a28eeead2a_7 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
