import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《“漳州110”发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a060495179f4
原文节选
第十一条（节选）　市、县（区）公安机关应当会同有关部门推动数字技术与群防群治工作结合，支持社会救援队伍建设，协同开展安全防范、应急救援等活动，提升应对突发事件的处置能力。
同一主体整组行为的履行义务
-/
def check_9710be20c4a0_11 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（区）公安机关", "", "会同有关部门推动数字技术与群防群治工作结合，支持社会救援队伍建设，协同开展安全防范、应急救援等活动，提升应对突发事件的处置能力", .duty⟩
theorem rule_9710be20c4a0_11 (e : Evidence) :
    review check_9710be20c4a0_11 e = outcome check_9710be20c4a0_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_9710be20c4a0_11.context = .yes ∧ e.party check_9710be20c4a0_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9710be20c4a0_11.action = .yes ∧ qualification check_9710be20c4a0_11 e = .yes :=
  review_iff check_9710be20c4a0_11 e
example : tests check_9710be20c4a0_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
