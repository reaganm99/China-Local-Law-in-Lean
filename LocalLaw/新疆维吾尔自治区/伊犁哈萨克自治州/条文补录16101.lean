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
第十八条（节选）　向天然水域投放水生动物、植物新物种的，应当向自治州渔业行政主管部门提交科学论证报告，并经过生态安全评估后方可实施。
分句明示条件·完整前件与应办分支
-/
def check_44a28eeead2a_18 : Rule :=
  ⟨"向天然水域投放水生动物、植物新物种的", "应当向自治州渔业行政主管部门提交科学论证报告，并经过生态安全评估后方可实施", .duty⟩
theorem rule_44a28eeead2a_18 (e : Evidence) :
    applyRule check_44a28eeead2a_18 e = result check_44a28eeead2a_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_44a28eeead2a_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_44a28eeead2a_18.response = .yes :=
  triggered_iff check_44a28eeead2a_18 e
example : tests check_44a28eeead2a_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第三十三条（节选）　在禁渔期内垂钓的，由县级以上渔业行政主管部门没收渔具、渔获物，并处渔获物价值十倍以下罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_44a28eeead2a_33 : Rule :=
  ⟨"在禁渔期内垂钓的", "由县级以上渔业行政主管部门没收渔具、渔获物，并处渔获物价值十倍以下罚款", .assignment⟩
theorem rule_44a28eeead2a_33 (e : Evidence) :
    applyRule check_44a28eeead2a_33 e = result check_44a28eeead2a_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_44a28eeead2a_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_44a28eeead2a_33.response = .yes :=
  triggered_iff check_44a28eeead2a_33 e
example : tests check_44a28eeead2a_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
