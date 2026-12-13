import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第二十条（节选）　景区规划编制应当遵循保护优先、科学利用的原则，突出景区的自然特性、文化内涵和地方特色。
适用语境与履行义务
-/
def check_3511dabcf897_20 : Rule :=
  ⟨"景区规划编制", "景区规划编制", "", "遵循保护优先、科学利用的原则，突出景区的自然特性、文化内涵和地方特色", .duty⟩
theorem rule_3511dabcf897_20 (e : Evidence) :
    review check_3511dabcf897_20 e = outcome check_3511dabcf897_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_3511dabcf897_20.context = .yes ∧ e.party check_3511dabcf897_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3511dabcf897_20.action = .yes ∧ qualification check_3511dabcf897_20 e = .yes :=
  review_iff check_3511dabcf897_20 e
example : tests check_3511dabcf897_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
