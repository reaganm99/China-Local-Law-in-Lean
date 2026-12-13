import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第十五条（节选）　作出责令接受社区戒毒、社区康复决定的公安机关，应当在二十四小时内将责令社区戒毒决定书或者社区康复决定书（以下简称决定书）送达社区戒毒康复人员本人及其家庭成员，同时通知执行地镇人民政府、街道办事处。
同一事项的主体范围与履行义务
-/
def check_53e35a4c877b_15 : Rule :=
  ⟨"作出责令接受社区戒毒、社区康复决定的公安机关", "依原条核实的行为主体或事项", "", "在二十四小时内将责令社区戒毒决定书或者社区康复决定书（以下简称决定书）送达社区戒毒康复人员本人及其家庭成员，同时通知执行地镇人民政府、街道办事处", .duty⟩
theorem rule_53e35a4c877b_15 (e : Evidence) :
    review check_53e35a4c877b_15 e = outcome check_53e35a4c877b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_53e35a4c877b_15.context = .yes ∧ e.party check_53e35a4c877b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53e35a4c877b_15.action = .yes ∧ qualification check_53e35a4c877b_15 e = .yes :=
  review_iff check_53e35a4c877b_15 e
example : tests check_53e35a4c877b_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
