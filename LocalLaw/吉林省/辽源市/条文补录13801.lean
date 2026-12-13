import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第二十五条（节选）　市、县(区)人民政府应当建立由各相关行政主管部门共同参与、协同配合的执法合作工作机制。
适用语境与履行义务
-/
def check_4bd7faafca9d_25 : Rule :=
  ⟨"市、县(区)人民政府", "市、县(区)人民政府", "", "建立由各相关行政主管部门共同参与、协同配合的执法合作工作机制", .duty⟩
theorem rule_4bd7faafca9d_25 (e : Evidence) :
    review check_4bd7faafca9d_25 e = outcome check_4bd7faafca9d_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bd7faafca9d_25.context = .yes ∧ e.party check_4bd7faafca9d_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bd7faafca9d_25.action = .yes ∧ qualification check_4bd7faafca9d_25 e = .yes :=
  review_iff check_4bd7faafca9d_25 e
example : tests check_4bd7faafca9d_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
