import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第十四条（节选）　新建、改建、扩建畜禽养殖场、畜禽屠宰场，应当配套建设粪污收集处置设施并正常运转。
同一事项的主体范围与履行义务
-/
def check_1b92b0c33d88_14 : Rule :=
  ⟨"新建、改建、扩建畜禽养殖场、畜禽屠宰场", "依原条核实的行为主体或事项", "", "配套建设粪污收集处置设施并正常运转", .duty⟩
theorem rule_1b92b0c33d88_14 (e : Evidence) :
    review check_1b92b0c33d88_14 e = outcome check_1b92b0c33d88_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b92b0c33d88_14.context = .yes ∧ e.party check_1b92b0c33d88_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b92b0c33d88_14.action = .yes ∧ qualification check_1b92b0c33d88_14 e = .yes :=
  review_iff check_1b92b0c33d88_14 e
example : tests check_1b92b0c33d88_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
