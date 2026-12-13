import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第四十三条（节选）　其中未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。
分句前提与独立义务核查
-/
def check_de56739a2c3a_43 : Rule :=
  ⟨"其中未获得市人民代表大会通过的法规案，", "本分句依上下文确定的适用主体", "", "提请市人民代表大会审议决定", .duty⟩
theorem rule_de56739a2c3a_43 (e : Evidence) :
    review check_de56739a2c3a_43 e = outcome check_de56739a2c3a_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_de56739a2c3a_43.context = .yes ∧ e.party check_de56739a2c3a_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de56739a2c3a_43.action = .yes ∧ qualification check_de56739a2c3a_43 e = .yes :=
  review_iff check_de56739a2c3a_43 e
example : tests check_de56739a2c3a_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
