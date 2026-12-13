import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第三十八条（节选）　任何单位和个人都有权对文明行为促进工作提出意见和建议，对不文明行为进行劝阻、制止、投诉和举报。
适用语境与行使权利
-/
def check_8449a2a20fc1_38 : Rule :=
  ⟨"任何单位和个人都", "任何单位和个人都", "", "对文明行为促进工作提出意见和建议，对不文明行为进行劝阻、制止、投诉和举报", .right⟩
theorem rule_8449a2a20fc1_38 (e : Evidence) :
    review check_8449a2a20fc1_38 e = outcome check_8449a2a20fc1_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_8449a2a20fc1_38.context = .yes ∧ e.party check_8449a2a20fc1_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8449a2a20fc1_38.action = .yes ∧ qualification check_8449a2a20fc1_38 e = .yes :=
  review_iff check_8449a2a20fc1_38 e
example : tests check_8449a2a20fc1_38 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文节选
第十四条（节选）　任何单位和个人都有保护河涌水环境的义务，有权对污染损害水环境的行为进行举报。
适用语境与行使权利
-/
def check_a0cb29cc9591_14 : Rule :=
  ⟨"任何单位和个人都有保护河涌水环境的义务", "任何单位和个人都有保护河涌水环境的义务", "", "对污染损害水环境的行为进行举报", .right⟩
theorem rule_a0cb29cc9591_14 (e : Evidence) :
    review check_a0cb29cc9591_14 e = outcome check_a0cb29cc9591_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0cb29cc9591_14.context = .yes ∧ e.party check_a0cb29cc9591_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0cb29cc9591_14.action = .yes ∧ qualification check_a0cb29cc9591_14 e = .yes :=
  review_iff check_a0cb29cc9591_14 e
example : tests check_a0cb29cc9591_14 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
