import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第二十六条（节选）　单位和个人在农业生产中使用农药的，应当遵守有关法律法规，
首项明确行为的履行义务
-/
def check_6b0da92686d8_26 : Rule :=
  ⟨"单位和个人在农业生产中使用农药的，", "本分句依上下文确定的适用主体", "", "遵守有关法律法规", .duty⟩
theorem rule_6b0da92686d8_26 (e : Evidence) :
    review check_6b0da92686d8_26 e = outcome check_6b0da92686d8_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b0da92686d8_26.context = .yes ∧ e.party check_6b0da92686d8_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b0da92686d8_26.action = .yes ∧ qualification check_6b0da92686d8_26 e = .yes :=
  review_iff check_6b0da92686d8_26 e
example : tests check_6b0da92686d8_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
