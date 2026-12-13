import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第四十八条（节选）　机动车驾驶人违反机动车停放、临时停车规定的，公安机关交通管理部门可以指出违法行为，并予以口头警告，令其立即驶离；
分句明示条件·完整前件与可选分支
-/
def check_70263bde4585_48 : Rule :=
  ⟨"机动车驾驶人违反机动车停放、临时停车规定的", "公安机关交通管理部门可以指出违法行为，并予以口头警告，令其立即驶离", .option⟩
theorem rule_70263bde4585_48 (e : Evidence) :
    applyRule check_70263bde4585_48 e = result check_70263bde4585_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_70263bde4585_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_70263bde4585_48.response = .yes :=
  triggered_iff check_70263bde4585_48 e
example : tests check_70263bde4585_48 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
