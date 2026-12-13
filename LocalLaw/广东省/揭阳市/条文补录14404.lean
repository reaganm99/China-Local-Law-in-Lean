import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第三十八条（节选）　市人民政府、榕城区人民政府应当依据揭阳古城保护规划的要求，并按照有关技术标准和规范，建设和完善古城及周边道路、供水、排水、供电、环卫等基础设施，改善人居生活环境。
适用语境与履行义务
-/
def check_be9b879c95b4_38 : Rule :=
  ⟨"市人民政府、榕城区人民政府", "市人民政府、榕城区人民政府", "", "依据揭阳古城保护规划的要求，并按照有关技术标准和规范，建设和完善古城及周边道路、供水、排水、供电、环卫等基础设施，改善人居生活环境", .duty⟩
theorem rule_be9b879c95b4_38 (e : Evidence) :
    review check_be9b879c95b4_38 e = outcome check_be9b879c95b4_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_be9b879c95b4_38.context = .yes ∧ e.party check_be9b879c95b4_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be9b879c95b4_38.action = .yes ∧ qualification check_be9b879c95b4_38 e = .yes :=
  review_iff check_be9b879c95b4_38 e
example : tests check_be9b879c95b4_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
