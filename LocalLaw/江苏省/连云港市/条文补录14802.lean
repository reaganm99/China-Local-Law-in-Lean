import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文节选
第二十六条（节选）　对携犬进入作出限制的，应当设置明显标识或者说明。
完整前件与应办分支
-/
def check_16c8fa65eeb1_26 : Rule :=
  ⟨"对携犬进入作出限制的", "应当设置明显标识或者说明", .duty⟩
theorem rule_16c8fa65eeb1_26 (e : Evidence) :
    applyRule check_16c8fa65eeb1_26 e = result check_16c8fa65eeb1_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16c8fa65eeb1_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16c8fa65eeb1_26.response = .yes :=
  triggered_iff check_16c8fa65eeb1_26 e
example : tests check_16c8fa65eeb1_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
