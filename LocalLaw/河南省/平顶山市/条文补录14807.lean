import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第四条（节选）　汝瓷文化保护发展应当坚持政府主导、保护为主、传承创新、合理利用的原则。
适用语境与履行义务
-/
def check_501c16c9925d_4 : Rule :=
  ⟨"汝瓷文化保护发展", "汝瓷文化保护发展", "", "坚持政府主导、保护为主、传承创新、合理利用的原则", .duty⟩
theorem rule_501c16c9925d_4 (e : Evidence) :
    review check_501c16c9925d_4 e = outcome check_501c16c9925d_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_501c16c9925d_4.context = .yes ∧ e.party check_501c16c9925d_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_501c16c9925d_4.action = .yes ∧ qualification check_501c16c9925d_4 e = .yes :=
  review_iff check_501c16c9925d_4 e
example : tests check_501c16c9925d_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
