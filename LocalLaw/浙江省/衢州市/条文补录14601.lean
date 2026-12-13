import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第十七条（节选）　市发展改革、经济和信息化、生态环境等部门应当依托单位碳账户加强高污染高耗能重点行业的监测和管控，依法淘汰能效基准水平以下产能，有序推进产能达到能效标杆水平。
适用语境与履行义务
-/
def check_4d16a80d1738_17 : Rule :=
  ⟨"市发展改革、经济和信息化、生态环境等部门", "市发展改革、经济和信息化、生态环境等部门", "", "依托单位碳账户加强高污染高耗能重点行业的监测和管控，依法淘汰能效基准水平以下产能，有序推进产能达到能效标杆水平", .duty⟩
theorem rule_4d16a80d1738_17 (e : Evidence) :
    review check_4d16a80d1738_17 e = outcome check_4d16a80d1738_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d16a80d1738_17.context = .yes ∧ e.party check_4d16a80d1738_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d16a80d1738_17.action = .yes ∧ qualification check_4d16a80d1738_17 e = .yes :=
  review_iff check_4d16a80d1738_17 e
example : tests check_4d16a80d1738_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
