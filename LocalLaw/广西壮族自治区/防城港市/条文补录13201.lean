import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第四十条（节选）　有居民海岛的保护、利用与管理，有关海岛保护的法律、法规没有规定的，参照本条例的规定执行。
完整前件与适用依据分支
-/
def check_dde4cba85065_40 : Rule :=
  ⟨"有居民海岛的保护、利用与管理，有关海岛保护的法律、法规没有规定的", "参照本条例的规定执行", .referral⟩
theorem rule_dde4cba85065_40 (e : Evidence) :
    applyRule check_dde4cba85065_40 e = result check_dde4cba85065_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dde4cba85065_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dde4cba85065_40.response = .yes :=
  triggered_iff check_dde4cba85065_40 e
example : tests check_dde4cba85065_40 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
