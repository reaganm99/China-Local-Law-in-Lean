import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第四十七条（节选）　因站点设置影响公路以及公路附属设施使用功能的，设置单位应当负责恢复原状或者承担相应的费用。
完整前件与应办分支
-/
def check_a738fb39af4d_47 : Rule :=
  ⟨"因站点设置影响公路以及公路附属设施使用功能的", "设置单位应当负责恢复原状或者承担相应的费用", .duty⟩
theorem rule_a738fb39af4d_47 (e : Evidence) :
    applyRule check_a738fb39af4d_47 e = result check_a738fb39af4d_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a738fb39af4d_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a738fb39af4d_47.response = .yes :=
  triggered_iff check_a738fb39af4d_47 e
example : tests check_a738fb39af4d_47 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
