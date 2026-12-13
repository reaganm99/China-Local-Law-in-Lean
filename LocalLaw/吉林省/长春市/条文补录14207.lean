import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第四条（节选）　档案安全保护应当遵循“以防为主，防治结合”的原则。
适用语境与履行义务
-/
def check_9ee2f44c6a15_4 : Rule :=
  ⟨"档案安全保护", "档案安全保护", "", "遵循“以防为主，防治结合”的原则", .duty⟩
theorem rule_9ee2f44c6a15_4 (e : Evidence) :
    review check_9ee2f44c6a15_4 e = outcome check_9ee2f44c6a15_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ee2f44c6a15_4.context = .yes ∧ e.party check_9ee2f44c6a15_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ee2f44c6a15_4.action = .yes ∧ qualification check_9ee2f44c6a15_4 e = .yes :=
  review_iff check_9ee2f44c6a15_4 e
example : tests check_9ee2f44c6a15_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第二十五条（节选）　库房的电器设备应当确定专人负责，定期检查电器线路和电器安全保护状况。
适用语境与履行义务
-/
def check_9ee2f44c6a15_25 : Rule :=
  ⟨"库房的电器设备", "库房的电器设备", "", "确定专人负责，定期检查电器线路和电器安全保护状况", .duty⟩
theorem rule_9ee2f44c6a15_25 (e : Evidence) :
    review check_9ee2f44c6a15_25 e = outcome check_9ee2f44c6a15_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ee2f44c6a15_25.context = .yes ∧ e.party check_9ee2f44c6a15_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ee2f44c6a15_25.action = .yes ∧ qualification check_9ee2f44c6a15_25 e = .yes :=
  review_iff check_9ee2f44c6a15_25 e
example : tests check_9ee2f44c6a15_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
