import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第五十三条（节选）　对能够通过非现场监管方式实现监管效果的，不再进行现场检查。
完整前件与排除分支
-/
def check_2def7840c361_53 : Rule :=
  ⟨"对能够通过非现场监管方式实现监管效果的", "不再进行现场检查", .exclusion⟩
theorem rule_2def7840c361_53 (e : Evidence) :
    applyRule check_2def7840c361_53 e = result check_2def7840c361_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2def7840c361_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2def7840c361_53.response = .yes :=
  triggered_iff check_2def7840c361_53 e
example : tests check_2def7840c361_53 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
