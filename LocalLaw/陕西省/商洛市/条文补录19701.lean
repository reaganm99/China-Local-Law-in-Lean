import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第六十四条（节选）　其中，未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。
分句前提与独立义务核查
-/
def check_00137d7bc0d4_64 : Rule :=
  ⟨"其中，未获得市人民代表大会通过的法规案，", "本分句依上下文确定的适用主体", "", "提请市人民代表大会审议决定", .duty⟩
theorem rule_00137d7bc0d4_64 (e : Evidence) :
    review check_00137d7bc0d4_64 e = outcome check_00137d7bc0d4_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_00137d7bc0d4_64.context = .yes ∧ e.party check_00137d7bc0d4_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00137d7bc0d4_64.action = .yes ∧ qualification check_00137d7bc0d4_64 e = .yes :=
  review_iff check_00137d7bc0d4_64 e
example : tests check_00137d7bc0d4_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
