import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第二十条（节选）　公民应当文明使用网络，
首项明确行为的履行义务
-/
def check_c6ed0a405891_20 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "文明使用网络", .duty⟩
theorem rule_c6ed0a405891_20 (e : Evidence) :
    review check_c6ed0a405891_20 e = outcome check_c6ed0a405891_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6ed0a405891_20.context = .yes ∧ e.party check_c6ed0a405891_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6ed0a405891_20.action = .yes ∧ qualification check_c6ed0a405891_20 e = .yes :=
  review_iff check_c6ed0a405891_20 e
example : tests check_c6ed0a405891_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
