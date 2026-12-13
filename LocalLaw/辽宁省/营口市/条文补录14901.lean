import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《营口市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963
原文节选
第十条（节选）　乡（镇）人民政府、街道办事处和村（居）民委员会应当根据气象灾害应急预案，制定防灾避险方案。
明示主体的整句履行义务
-/
def check_ecbdbed0905e_10 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处和村（居）民委员会", "乡（镇）人民政府、街道办事处和村（居）民委员会", "", "根据气象灾害应急预案，制定防灾避险方案", .duty⟩
theorem rule_ecbdbed0905e_10 (e : Evidence) :
    review check_ecbdbed0905e_10 e = outcome check_ecbdbed0905e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_ecbdbed0905e_10.context = .yes ∧ e.party check_ecbdbed0905e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ecbdbed0905e_10.action = .yes ∧ qualification check_ecbdbed0905e_10 e = .yes :=
  review_iff check_ecbdbed0905e_10 e
example : tests check_ecbdbed0905e_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
