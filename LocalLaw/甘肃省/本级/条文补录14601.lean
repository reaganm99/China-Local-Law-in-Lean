import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第四十九条（节选）　其他任何单位和个人不得设置、撤除道路停车泊位，或者设置停车障碍。
适用语境与禁止行为
-/
def check_00d78b626194_49 : Rule :=
  ⟨"其他任何单位和个人", "其他任何单位和个人", "", "设置、撤除道路停车泊位，或者设置停车障碍", .ban⟩
theorem rule_00d78b626194_49 (e : Evidence) :
    review check_00d78b626194_49 e = outcome check_00d78b626194_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d78b626194_49.context = .yes ∧ e.party check_00d78b626194_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d78b626194_49.action = .yes ∧ qualification check_00d78b626194_49 e = .yes :=
  review_iff check_00d78b626194_49 e
example : tests check_00d78b626194_49 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
