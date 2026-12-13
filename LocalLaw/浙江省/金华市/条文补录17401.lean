import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文节选
第四十五条（节选）　构成违反治安管理行为的，由公安机关依法处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_f0df844969d1_45 : Rule :=
  ⟨"构成违反治安管理行为的", "由公安机关依法处理", .assignment⟩
theorem rule_f0df844969d1_45 (e : Evidence) :
    applyRule check_f0df844969d1_45 e = result check_f0df844969d1_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f0df844969d1_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f0df844969d1_45.response = .yes :=
  triggered_iff check_f0df844969d1_45 e
example : tests check_f0df844969d1_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
