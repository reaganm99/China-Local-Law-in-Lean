import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第二十四条（节选）　犬只经营户应当在合法的犬只交易场所经营。
适用语境与履行义务
-/
def check_989a2c6474d8_24 : Rule :=
  ⟨"犬只经营户", "犬只经营户", "", "在合法的犬只交易场所经营", .duty⟩
theorem rule_989a2c6474d8_24 (e : Evidence) :
    review check_989a2c6474d8_24 e = outcome check_989a2c6474d8_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_989a2c6474d8_24.context = .yes ∧ e.party check_989a2c6474d8_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_989a2c6474d8_24.action = .yes ∧ qualification check_989a2c6474d8_24 e = .yes :=
  review_iff check_989a2c6474d8_24 e
example : tests check_989a2c6474d8_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
