import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第六条（节选）　市、县（区）人民政府、有关部门应当采取多种形式，向社会宣传普及气象灾害防御知识，提高公众防灾减灾意识和应急避险能力。
明示主体的整句履行义务
-/
def check_5f91d40d7d95_6 : Rule :=
  ⟨"市、县（区）人民政府、有关部门", "市、县（区）人民政府、有关部门", "", "采取多种形式，向社会宣传普及气象灾害防御知识，提高公众防灾减灾意识和应急避险能力", .duty⟩
theorem rule_5f91d40d7d95_6 (e : Evidence) :
    review check_5f91d40d7d95_6 e = outcome check_5f91d40d7d95_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f91d40d7d95_6.context = .yes ∧ e.party check_5f91d40d7d95_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f91d40d7d95_6.action = .yes ∧ qualification check_5f91d40d7d95_6 e = .yes :=
  review_iff check_5f91d40d7d95_6 e
example : tests check_5f91d40d7d95_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
