import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第三条（节选）　地方立法应当遵循《中华人民共和国立法法》规定的立法原则。
适用语境与履行义务
-/
def check_f5c889cb55a4_3 : Rule :=
  ⟨"地方立法", "地方立法", "", "遵循《中华人民共和国立法法》规定的立法原则", .duty⟩
theorem rule_f5c889cb55a4_3 (e : Evidence) :
    review check_f5c889cb55a4_3 e = outcome check_f5c889cb55a4_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5c889cb55a4_3.context = .yes ∧ e.party check_f5c889cb55a4_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5c889cb55a4_3.action = .yes ∧ qualification check_f5c889cb55a4_3 e = .yes :=
  review_iff check_f5c889cb55a4_3 e
example : tests check_f5c889cb55a4_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
