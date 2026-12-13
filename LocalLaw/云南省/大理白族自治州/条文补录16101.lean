import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第十八条（节选）　确因保护需要，无法按照标准和规范设置的，由消防救援机构会同相关主管部门制订相应的防火安全保障方案。
分句明示条件·完整前件与指定办理分支
-/
def check_5fc6dee5a2ec_18 : Rule :=
  ⟨"确因保护需要，无法按照标准和规范设置的", "由消防救援机构会同相关主管部门制订相应的防火安全保障方案", .assignment⟩
theorem rule_5fc6dee5a2ec_18 (e : Evidence) :
    applyRule check_5fc6dee5a2ec_18 e = result check_5fc6dee5a2ec_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5fc6dee5a2ec_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5fc6dee5a2ec_18.response = .yes :=
  triggered_iff check_5fc6dee5a2ec_18 e
example : tests check_5fc6dee5a2ec_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
