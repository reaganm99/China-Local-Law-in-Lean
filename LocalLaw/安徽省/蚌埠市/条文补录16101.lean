import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文节选
第三十条（节选）　禁止犬只进入的，应当设置明显的禁入标识。
分句明示条件·完整前件与应办分支
-/
def check_43cdc5e12ee2_30 : Rule :=
  ⟨"禁止犬只进入的", "应当设置明显的禁入标识", .duty⟩
theorem rule_43cdc5e12ee2_30 (e : Evidence) :
    applyRule check_43cdc5e12ee2_30 e = result check_43cdc5e12ee2_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_43cdc5e12ee2_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_43cdc5e12ee2_30.response = .yes :=
  triggered_iff check_43cdc5e12ee2_30 e
example : tests check_43cdc5e12ee2_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《蚌埠市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7
原文节选
第十六条（节选）　违反第九条第一项规定，醉酒驾驶，或者违反第二项至第六项规定情形之一的，由公安机关交通管理部门处警告或者五十元罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_e43c8de0c809_16 : Rule :=
  ⟨"违反第九条第一项规定，醉酒驾驶，或者违反第二项至第六项规定情形之一的", "由公安机关交通管理部门处警告或者五十元罚款", .assignment⟩
theorem rule_e43c8de0c809_16 (e : Evidence) :
    applyRule check_e43c8de0c809_16 e = result check_e43c8de0c809_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e43c8de0c809_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e43c8de0c809_16.response = .yes :=
  triggered_iff check_e43c8de0c809_16 e
example : tests check_e43c8de0c809_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
