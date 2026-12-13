import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第八条（节选）　任何单位和个人都有保护陆水流域的义务，有权对破坏陆水流域的行为依法进行制止和举报。
适用语境与行使权利
-/
def check_4f9ed77475b2_8 : Rule :=
  ⟨"任何单位和个人都有保护陆水流域的义务", "任何单位和个人都有保护陆水流域的义务", "", "对破坏陆水流域的行为依法进行制止和举报", .right⟩
theorem rule_4f9ed77475b2_8 (e : Evidence) :
    review check_4f9ed77475b2_8 e = outcome check_4f9ed77475b2_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f9ed77475b2_8.context = .yes ∧ e.party check_4f9ed77475b2_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f9ed77475b2_8.action = .yes ∧ qualification check_4f9ed77475b2_8 e = .yes :=
  review_iff check_4f9ed77475b2_8 e
example : tests check_4f9ed77475b2_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
