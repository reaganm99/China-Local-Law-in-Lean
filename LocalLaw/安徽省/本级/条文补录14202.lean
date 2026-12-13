import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《安徽省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dde477d5b
原文节选
第二十二条（节选）　过去我省发布的有关规定与本条例相抵触的，按本条例执行。
完整前件与适用依据分支
-/
def check_79391f39f5c7_22 : Rule :=
  ⟨"过去我省发布的有关规定与本条例相抵触的", "按本条例执行", .referral⟩
theorem rule_79391f39f5c7_22 (e : Evidence) :
    applyRule check_79391f39f5c7_22 e = result check_79391f39f5c7_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_79391f39f5c7_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_79391f39f5c7_22.response = .yes :=
  triggered_iff check_79391f39f5c7_22 e
example : tests check_79391f39f5c7_22 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
