import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《温州市泰顺廊桥保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f7a622b94331
原文节选
第十条（节选）　属于文物保护单位泰顺廊桥的，根据国家、省的有关规定审批；
分句明示条件·完整前件与适用依据分支
-/
def check_b8aa228f2dde_10 : Rule :=
  ⟨"属于文物保护单位泰顺廊桥的", "根据国家、省的有关规定审批", .referral⟩
theorem rule_b8aa228f2dde_10 (e : Evidence) :
    applyRule check_b8aa228f2dde_10 e = result check_b8aa228f2dde_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b8aa228f2dde_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b8aa228f2dde_10.response = .yes :=
  triggered_iff check_b8aa228f2dde_10 e
example : tests check_b8aa228f2dde_10 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
