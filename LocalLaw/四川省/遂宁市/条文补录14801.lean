import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第二十三条（节选）　机动车、非机动车应当在农贸市场指定区域停放。
适用语境与履行义务
-/
def check_e89975e9bbcb_23 : Rule :=
  ⟨"机动车、非机动车", "机动车、非机动车", "", "在农贸市场指定区域停放", .duty⟩
theorem rule_e89975e9bbcb_23 (e : Evidence) :
    review check_e89975e9bbcb_23 e = outcome check_e89975e9bbcb_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e89975e9bbcb_23.context = .yes ∧ e.party check_e89975e9bbcb_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e89975e9bbcb_23.action = .yes ∧ qualification check_e89975e9bbcb_23 e = .yes :=
  review_iff check_e89975e9bbcb_23 e
example : tests check_e89975e9bbcb_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
