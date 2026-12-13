import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第二十二条（节选）　瓯柑生产者逾期未清除的，乡镇人民政府、街道办事处应当采取应急处置措施清除病株。
同一主体整组行为的履行义务
-/
def check_0c1985eb45d7_22 : Rule :=
  ⟨"瓯柑生产者逾期未清除的", "乡镇人民政府、街道办事处", "", "采取应急处置措施清除病株", .duty⟩
theorem rule_0c1985eb45d7_22 (e : Evidence) :
    review check_0c1985eb45d7_22 e = outcome check_0c1985eb45d7_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c1985eb45d7_22.context = .yes ∧ e.party check_0c1985eb45d7_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c1985eb45d7_22.action = .yes ∧ qualification check_0c1985eb45d7_22 e = .yes :=
  review_iff check_0c1985eb45d7_22 e
example : tests check_0c1985eb45d7_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
