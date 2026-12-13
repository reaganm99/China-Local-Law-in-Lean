import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宜宾市茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95
原文节选
第十条（节选）　所有权人、管理人或者使用人应当妥善保护列入名录的茶文化资源。
适用语境与履行义务
-/
def check_e092c89d0bea_10 : Rule :=
  ⟨"所有权人、管理人或者使用人", "所有权人、管理人或者使用人", "", "妥善保护列入名录的茶文化资源", .duty⟩
theorem rule_e092c89d0bea_10 (e : Evidence) :
    review check_e092c89d0bea_10 e = outcome check_e092c89d0bea_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_e092c89d0bea_10.context = .yes ∧ e.party check_e092c89d0bea_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e092c89d0bea_10.action = .yes ∧ qualification check_e092c89d0bea_10 e = .yes :=
  review_iff check_e092c89d0bea_10 e
example : tests check_e092c89d0bea_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文节选
第十六条（节选）　任何单位和个人都有权对违法建设进行投诉和举报。
适用语境与行使权利
-/
def check_dbf9364c4ded_16 : Rule :=
  ⟨"任何单位和个人都", "任何单位和个人都", "", "对违法建设进行投诉和举报", .right⟩
theorem rule_dbf9364c4ded_16 (e : Evidence) :
    review check_dbf9364c4ded_16 e = outcome check_dbf9364c4ded_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbf9364c4ded_16.context = .yes ∧ e.party check_dbf9364c4ded_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbf9364c4ded_16.action = .yes ∧ qualification check_dbf9364c4ded_16 e = .yes :=
  review_iff check_dbf9364c4ded_16 e
example : tests check_dbf9364c4ded_16 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
