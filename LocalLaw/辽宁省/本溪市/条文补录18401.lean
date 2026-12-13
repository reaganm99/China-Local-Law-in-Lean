import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第三十六条（节选）　自身没有能力开展职工培训，以及未开展高技能人才培训的企业，市、自治县、区人民政府可以依法对其职工教育经费实行统筹，
首项明确行为的选择办理
-/
def check_95bc22e31300_36 : Rule :=
  ⟨"自身没有能力开展职工培训，以及未开展高技能人才培训的企业", "市、自治县、区人民政府", "依法", "对其职工教育经费实行统筹", .choice⟩
theorem rule_95bc22e31300_36 (e : Evidence) :
    review check_95bc22e31300_36 e = outcome check_95bc22e31300_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_95bc22e31300_36.context = .yes ∧ e.party check_95bc22e31300_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95bc22e31300_36.action = .yes ∧ qualification check_95bc22e31300_36 e = .yes :=
  review_iff check_95bc22e31300_36 e
example : tests check_95bc22e31300_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

end LocalLaw.Supplement
