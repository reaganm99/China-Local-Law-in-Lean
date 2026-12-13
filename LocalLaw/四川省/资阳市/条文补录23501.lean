import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第六十八条（节选）　市人民代表大会及其常务委员会制定、修改、废止地方性法规，应当在市人民代表大会或者常务委员会审议表决两个月前，征询省人民代表大会法制委员会和常务委员会法制工作机构的意见。
同一事项的主体范围与履行义务
-/
def check_463c8cd5aa99_68 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定、修改、废止地方性法规", "依原条核实的行为主体或事项", "", "在市人民代表大会或者常务委员会审议表决两个月前，征询省人民代表大会法制委员会和常务委员会法制工作机构的意见", .duty⟩
theorem rule_463c8cd5aa99_68 (e : Evidence) :
    review check_463c8cd5aa99_68 e = outcome check_463c8cd5aa99_68.mode true ↔ e.sameEvent = true ∧
    e.applies check_463c8cd5aa99_68.context = .yes ∧ e.party check_463c8cd5aa99_68.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_463c8cd5aa99_68.action = .yes ∧ qualification check_463c8cd5aa99_68 e = .yes :=
  review_iff check_463c8cd5aa99_68 e
example : tests check_463c8cd5aa99_68 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
