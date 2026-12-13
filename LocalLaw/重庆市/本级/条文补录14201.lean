import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第五十五条（节选）　《重庆市市政设施管理条例》有关停车管理的规定与本条例不一致的，适用本条例。
完整前件与适用依据分支
-/
def check_6771ebc2688f_55 : Rule :=
  ⟨"《重庆市市政设施管理条例》有关停车管理的规定与本条例不一致的", "适用本条例", .referral⟩
theorem rule_6771ebc2688f_55 (e : Evidence) :
    applyRule check_6771ebc2688f_55 e = result check_6771ebc2688f_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6771ebc2688f_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6771ebc2688f_55.response = .yes :=
  triggered_iff check_6771ebc2688f_55 e
example : tests check_6771ebc2688f_55 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
