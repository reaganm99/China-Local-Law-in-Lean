import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鹰潭市大上清宫遗址保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f4054b84036b9
原文节选
第十二条（节选）　任何单位和个人都有依法保护大上清宫遗址的义务，有权对破坏大上清宫遗址的行为进行劝阻和举报。
适用语境与行使权利
-/
def check_af2cd6381c2d_12 : Rule :=
  ⟨"任何单位和个人都有依法保护大上清宫遗址的义务", "任何单位和个人都有依法保护大上清宫遗址的义务", "", "对破坏大上清宫遗址的行为进行劝阻和举报", .right⟩
theorem rule_af2cd6381c2d_12 (e : Evidence) :
    review check_af2cd6381c2d_12 e = outcome check_af2cd6381c2d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_af2cd6381c2d_12.context = .yes ∧ e.party check_af2cd6381c2d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af2cd6381c2d_12.action = .yes ∧ qualification check_af2cd6381c2d_12 e = .yes :=
  review_iff check_af2cd6381c2d_12 e
example : tests check_af2cd6381c2d_12 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《鹰潭市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e
原文节选
第十七条（节选）　任何组织和个人都有权对污染耕地的行为进行举报、投诉。
适用语境与行使权利
-/
def check_b9c1d544fdb0_17 : Rule :=
  ⟨"任何组织和个人都", "任何组织和个人都", "", "对污染耕地的行为进行举报、投诉", .right⟩
theorem rule_b9c1d544fdb0_17 (e : Evidence) :
    review check_b9c1d544fdb0_17 e = outcome check_b9c1d544fdb0_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9c1d544fdb0_17.context = .yes ∧ e.party check_b9c1d544fdb0_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9c1d544fdb0_17.action = .yes ∧ qualification check_b9c1d544fdb0_17 e = .yes :=
  review_iff check_b9c1d544fdb0_17 e
example : tests check_b9c1d544fdb0_17 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
