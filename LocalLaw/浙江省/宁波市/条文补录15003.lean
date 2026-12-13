import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第二十五条（节选）　工业集中区应当发展热电联产和集中供热，统一解决热源。
适用语境与履行义务
-/
def check_32273f68a95a_25 : Rule :=
  ⟨"工业集中区", "工业集中区", "", "发展热电联产和集中供热，统一解决热源", .duty⟩
theorem rule_32273f68a95a_25 (e : Evidence) :
    review check_32273f68a95a_25 e = outcome check_32273f68a95a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_32273f68a95a_25.context = .yes ∧ e.party check_32273f68a95a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32273f68a95a_25.action = .yes ∧ qualification check_32273f68a95a_25 e = .yes :=
  review_iff check_32273f68a95a_25 e
example : tests check_32273f68a95a_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
