import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第八条（节选）　凡采用建筑节能新技术、新工艺、新材料、新设备，节能效果优于国家标准和地方规定的，可以申报市级民用建筑节能示范工程。
完整前件与可选分支
-/
def check_f571ba7bf12b_8 : Rule :=
  ⟨"凡采用建筑节能新技术、新工艺、新材料、新设备，节能效果优于国家标准和地方规定的", "可以申报市级民用建筑节能示范工程", .option⟩
theorem rule_f571ba7bf12b_8 (e : Evidence) :
    applyRule check_f571ba7bf12b_8 e = result check_f571ba7bf12b_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f571ba7bf12b_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f571ba7bf12b_8.response = .yes :=
  triggered_iff check_f571ba7bf12b_8 e
example : tests check_f571ba7bf12b_8 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
