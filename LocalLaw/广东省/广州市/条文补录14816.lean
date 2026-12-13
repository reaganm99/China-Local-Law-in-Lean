import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第五十一条（节选）　市、区人民政府每年在向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时，应当报告排水、污泥处理处置等工作情况。
适用语境与履行义务
-/
def check_a15888d3b283_51 : Rule :=
  ⟨"市、区人民政府每年在向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时", "市、区人民政府每年在向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时", "", "报告排水、污泥处理处置等工作情况", .duty⟩
theorem rule_a15888d3b283_51 (e : Evidence) :
    review check_a15888d3b283_51 e = outcome check_a15888d3b283_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_a15888d3b283_51.context = .yes ∧ e.party check_a15888d3b283_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a15888d3b283_51.action = .yes ∧ qualification check_a15888d3b283_51 e = .yes :=
  review_iff check_a15888d3b283_51 e
example : tests check_a15888d3b283_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
