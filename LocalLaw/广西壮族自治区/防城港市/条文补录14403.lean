import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第二十八条（节选）　修复治理应当按照尊重自然、维护生态的原则，与周围自然环境相协调。
适用语境与履行义务
-/
def check_dde4cba85065_28 : Rule :=
  ⟨"修复治理", "修复治理", "", "按照尊重自然、维护生态的原则，与周围自然环境相协调", .duty⟩
theorem rule_dde4cba85065_28 (e : Evidence) :
    review check_dde4cba85065_28 e = outcome check_dde4cba85065_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_dde4cba85065_28.context = .yes ∧ e.party check_dde4cba85065_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dde4cba85065_28.action = .yes ∧ qualification check_dde4cba85065_28 e = .yes :=
  review_iff check_dde4cba85065_28 e
example : tests check_dde4cba85065_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
