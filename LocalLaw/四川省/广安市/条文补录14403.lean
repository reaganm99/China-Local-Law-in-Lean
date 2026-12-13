import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文节选
第三十五条（节选）　公民有权对不文明行为进行劝阻，并向有关行政主管部门投诉、举报。
适用语境与行使权利
-/
def check_f7999c9f8478_35 : Rule :=
  ⟨"公民", "公民", "", "对不文明行为进行劝阻，并向有关行政主管部门投诉、举报", .right⟩
theorem rule_f7999c9f8478_35 (e : Evidence) :
    review check_f7999c9f8478_35 e = outcome check_f7999c9f8478_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7999c9f8478_35.context = .yes ∧ e.party check_f7999c9f8478_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7999c9f8478_35.action = .yes ∧ qualification check_f7999c9f8478_35 e = .yes :=
  review_iff check_f7999c9f8478_35 e
example : tests check_f7999c9f8478_35 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
