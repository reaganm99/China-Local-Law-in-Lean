import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第七十条（节选）　市、县级市（区）有关部门应当依法履行职责，
首项明确行为的履行义务
-/
def check_d7f796a17a9e_70 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县级市（区）有关部门", "依法", "履行职责", .duty⟩
theorem rule_d7f796a17a9e_70 (e : Evidence) :
    review check_d7f796a17a9e_70 e = outcome check_d7f796a17a9e_70.mode true ↔ e.sameEvent = true ∧
    e.applies check_d7f796a17a9e_70.context = .yes ∧ e.party check_d7f796a17a9e_70.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d7f796a17a9e_70.action = .yes ∧ qualification check_d7f796a17a9e_70 e = .yes :=
  review_iff check_d7f796a17a9e_70 e
example : tests check_d7f796a17a9e_70 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
