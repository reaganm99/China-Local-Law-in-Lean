import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第四十五条（节选）　城乡规划主管部门在对违法建设行为进行查处时，需要停水、停电的，供水、供电单位应当予以配合。
完整前件与应办分支
-/
def check_da8b8b846083_45 : Rule :=
  ⟨"城乡规划主管部门在对违法建设行为进行查处时，需要停水、停电的", "供水、供电单位应当予以配合", .duty⟩
theorem rule_da8b8b846083_45 (e : Evidence) :
    applyRule check_da8b8b846083_45 e = result check_da8b8b846083_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_da8b8b846083_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_da8b8b846083_45.response = .yes :=
  triggered_iff check_da8b8b846083_45 e
example : tests check_da8b8b846083_45 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
