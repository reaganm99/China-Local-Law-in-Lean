import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《山西省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761
原文节选
第三十四条（节选）　任何单位和个人发现慈善组织、慈善信托有违法行为的，可以向民政部门、其他有关部门或者慈善行业组织投诉、举报。
完整前件与可选分支
-/
def check_62dfd32adbe0_34 : Rule :=
  ⟨"任何单位和个人发现慈善组织、慈善信托有违法行为的", "可以向民政部门、其他有关部门或者慈善行业组织投诉、举报", .option⟩
theorem rule_62dfd32adbe0_34 (e : Evidence) :
    applyRule check_62dfd32adbe0_34 e = result check_62dfd32adbe0_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_62dfd32adbe0_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_62dfd32adbe0_34.response = .yes :=
  triggered_iff check_62dfd32adbe0_34 e
example : tests check_62dfd32adbe0_34 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
