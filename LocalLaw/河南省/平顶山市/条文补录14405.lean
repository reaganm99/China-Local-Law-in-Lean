import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第三十三条（节选）　设施管理维护单位应当加强日常检查，保证设施完好和正常使用。
适用语境与履行义务
-/
def check_050614f793e3_33 : Rule :=
  ⟨"设施管理维护单位", "设施管理维护单位", "", "加强日常检查，保证设施完好和正常使用", .duty⟩
theorem rule_050614f793e3_33 (e : Evidence) :
    review check_050614f793e3_33 e = outcome check_050614f793e3_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_050614f793e3_33.context = .yes ∧ e.party check_050614f793e3_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_050614f793e3_33.action = .yes ∧ qualification check_050614f793e3_33 e = .yes :=
  review_iff check_050614f793e3_33 e
example : tests check_050614f793e3_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
