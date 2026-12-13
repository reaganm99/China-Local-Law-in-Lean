import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文节选
第二十七条（节选）　对危害海绵城市设施和监测设施的行为，任何单位和个人有权劝阻、制止，或者向有关部门举报。
事项及完整规范内容核对·行使权利
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_4d56495935c9_27 : Rule :=
  ⟨"对危害海绵城市设施和监测设施的行为", "任何单位和个人", "", "劝阻、制止，或者向有关部门举报", .right⟩
theorem rule_4d56495935c9_27 (e : Evidence) :
    review check_4d56495935c9_27 e = outcome check_4d56495935c9_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d56495935c9_27.context = .yes ∧ e.party check_4d56495935c9_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d56495935c9_27.action = .yes ∧ qualification check_4d56495935c9_27 e = .yes :=
  review_iff check_4d56495935c9_27 e
example : tests check_4d56495935c9_27 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
