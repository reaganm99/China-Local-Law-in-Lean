import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第十九条（节选）　对热线受理人员态度生硬、作风粗暴、敷衍塞责等不规范的服务行为，来电人有权投诉举报。
适用语境与行使权利
-/
def check_55188a4fd589_19 : Rule :=
  ⟨"对热线受理人员态度生硬、作风粗暴、敷衍塞责等不规范的服务行为", "来电人", "", "投诉举报", .right⟩
theorem rule_55188a4fd589_19 (e : Evidence) :
    review check_55188a4fd589_19 e = outcome check_55188a4fd589_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_55188a4fd589_19.context = .yes ∧ e.party check_55188a4fd589_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_55188a4fd589_19.action = .yes ∧ qualification check_55188a4fd589_19 e = .yes :=
  review_iff check_55188a4fd589_19 e
example : tests check_55188a4fd589_19 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
