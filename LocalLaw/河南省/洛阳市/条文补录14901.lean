import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当依据保护规划的要求，组织建设和完善有关道路、供水、排水、供电、环卫、消防等基础设施。
明示主体的整句履行义务
-/
def check_1729a8f7a203_34 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "依据保护规划的要求，组织建设和完善有关道路、供水、排水、供电、环卫、消防等基础设施", .duty⟩
theorem rule_1729a8f7a203_34 (e : Evidence) :
    review check_1729a8f7a203_34 e = outcome check_1729a8f7a203_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_1729a8f7a203_34.context = .yes ∧ e.party check_1729a8f7a203_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1729a8f7a203_34.action = .yes ∧ qualification check_1729a8f7a203_34 e = .yes :=
  review_iff check_1729a8f7a203_34 e
example : tests check_1729a8f7a203_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
