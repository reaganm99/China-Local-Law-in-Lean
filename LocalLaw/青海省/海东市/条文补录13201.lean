import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第三十条（节选）　爱卫会在监督检查中发现有关行政执法部门对违反本条例的行为未依法处理的，爱卫会有权督促该部门依法处理。
完整前件与行权分支
-/
def check_872408d1a3ee_30 : Rule :=
  ⟨"爱卫会在监督检查中发现有关行政执法部门对违反本条例的行为未依法处理的", "爱卫会有权督促该部门依法处理", .right⟩
theorem rule_872408d1a3ee_30 (e : Evidence) :
    applyRule check_872408d1a3ee_30 e = result check_872408d1a3ee_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_872408d1a3ee_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_872408d1a3ee_30.response = .yes :=
  triggered_iff check_872408d1a3ee_30 e
example : tests check_872408d1a3ee_30 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
