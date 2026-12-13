import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《定西市气象灾害防御若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b1ddd1748a0
原文节选
第三条（节选）　定西高新区管委会、各县区经济开发区（工业集中区）管委会应当明确气象灾害防御工作的机构和人员，做好区域内气象灾害防御相关工作。
适用语境与履行义务
-/
def check_4ab5d237a6d7_3 : Rule :=
  ⟨"定西高新区管委会、各县区经济开发区（工业集中区）管委会", "定西高新区管委会、各县区经济开发区（工业集中区）管委会", "", "明确气象灾害防御工作的机构和人员，做好区域内气象灾害防御相关工作", .duty⟩
theorem rule_4ab5d237a6d7_3 (e : Evidence) :
    review check_4ab5d237a6d7_3 e = outcome check_4ab5d237a6d7_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ab5d237a6d7_3.context = .yes ∧ e.party check_4ab5d237a6d7_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ab5d237a6d7_3.action = .yes ∧ qualification check_4ab5d237a6d7_3 e = .yes :=
  review_iff check_4ab5d237a6d7_3 e
example : tests check_4ab5d237a6d7_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
