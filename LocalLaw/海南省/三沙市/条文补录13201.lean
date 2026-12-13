import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第三十五条（节选）　违反本规定，污染海洋环境、破坏海洋生态，造成他人损害的，依照《中华人民共和国民法典》等法律的规定承担民事责任。
完整前件与适用依据分支
-/
def check_461eca087b79_35 : Rule :=
  ⟨"违反本规定，污染海洋环境、破坏海洋生态，造成他人损害的", "依照《中华人民共和国民法典》等法律的规定承担民事责任", .referral⟩
theorem rule_461eca087b79_35 (e : Evidence) :
    applyRule check_461eca087b79_35 e = result check_461eca087b79_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_461eca087b79_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_461eca087b79_35.response = .yes :=
  triggered_iff check_461eca087b79_35 e
example : tests check_461eca087b79_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
