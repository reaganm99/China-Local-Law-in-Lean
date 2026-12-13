import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第四十二条（节选）　为避免或者减轻水域的污染损害，主管部门有权采取必要的清除污染、打捞或者拖航等强制措施。
适用语境与行使权利
-/
def check_0624062ffdf0_42 : Rule :=
  ⟨"为避免或者减轻水域的污染损害", "主管部门", "", "采取必要的清除污染、打捞或者拖航等强制措施", .right⟩
theorem rule_0624062ffdf0_42 (e : Evidence) :
    review check_0624062ffdf0_42 e = outcome check_0624062ffdf0_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_0624062ffdf0_42.context = .yes ∧ e.party check_0624062ffdf0_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0624062ffdf0_42.action = .yes ∧ qualification check_0624062ffdf0_42 e = .yes :=
  review_iff check_0624062ffdf0_42 e
example : tests check_0624062ffdf0_42 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
