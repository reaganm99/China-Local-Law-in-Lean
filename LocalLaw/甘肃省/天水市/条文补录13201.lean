import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《天水市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a
原文节选
第二十三条（节选）　法律、行政法规和甘肃省地方性法规对古树名木保护另有规定的，依照其规定。
完整前件与适用依据分支
-/
def check_218e73942c8d_23 : Rule :=
  ⟨"法律、行政法规和甘肃省地方性法规对古树名木保护另有规定的", "依照其规定", .referral⟩
theorem rule_218e73942c8d_23 (e : Evidence) :
    applyRule check_218e73942c8d_23 e = result check_218e73942c8d_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_218e73942c8d_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_218e73942c8d_23.response = .yes :=
  triggered_iff check_218e73942c8d_23 e
example : tests check_218e73942c8d_23 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天水市城区引洮供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d64578492e83
原文节选
第十六条（节选）　法律、行政法规和甘肃省地方性法规对供水工程设施保护管理另有规定的，依照其规定。
完整前件与适用依据分支
-/
def check_404384988d46_16 : Rule :=
  ⟨"法律、行政法规和甘肃省地方性法规对供水工程设施保护管理另有规定的", "依照其规定", .referral⟩
theorem rule_404384988d46_16 (e : Evidence) :
    applyRule check_404384988d46_16 e = result check_404384988d46_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_404384988d46_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_404384988d46_16.response = .yes :=
  triggered_iff check_404384988d46_16 e
example : tests check_404384988d46_16 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
