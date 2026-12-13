import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文节选
第二十六条（节选）　机动车、非机动车应当在规定地点停放。
适用语境与履行义务
-/
def check_bdbdb847ecdf_26 : Rule :=
  ⟨"机动车、非机动车", "机动车、非机动车", "", "在规定地点停放", .duty⟩
theorem rule_bdbdb847ecdf_26 (e : Evidence) :
    review check_bdbdb847ecdf_26 e = outcome check_bdbdb847ecdf_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdbdb847ecdf_26.context = .yes ∧ e.party check_bdbdb847ecdf_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdbdb847ecdf_26.action = .yes ∧ qualification check_bdbdb847ecdf_26 e = .yes :=
  review_iff check_bdbdb847ecdf_26 e
example : tests check_bdbdb847ecdf_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
