import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第六十条（节选）　违反本条例第三十五条第一项至第三项规定的，公安机关交通管理部门可以指出违法行为，并予以口头警告，令其立即驶离；
分句明示条件·完整前件与可选分支
-/
def check_5d7f81370d13_60 : Rule :=
  ⟨"违反本条例第三十五条第一项至第三项规定的", "公安机关交通管理部门可以指出违法行为，并予以口头警告，令其立即驶离", .option⟩
theorem rule_5d7f81370d13_60 (e : Evidence) :
    applyRule check_5d7f81370d13_60 e = result check_5d7f81370d13_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5d7f81370d13_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5d7f81370d13_60.response = .yes :=
  triggered_iff check_5d7f81370d13_60 e
example : tests check_5d7f81370d13_60 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
