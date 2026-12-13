import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第四十六条（节选）　海事机构应当根据对海上交通事故的调查，在规定的时间内作出海上交通事故调查报告书。
明示主体的整句履行义务
-/
def check_476dde04e2fc_46 : Rule :=
  ⟨"海事机构", "海事机构", "", "根据对海上交通事故的调查，在规定的时间内作出海上交通事故调查报告书", .duty⟩
theorem rule_476dde04e2fc_46 (e : Evidence) :
    review check_476dde04e2fc_46 e = outcome check_476dde04e2fc_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_476dde04e2fc_46.context = .yes ∧ e.party check_476dde04e2fc_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_476dde04e2fc_46.action = .yes ∧ qualification check_476dde04e2fc_46 e = .yes :=
  review_iff check_476dde04e2fc_46 e
example : tests check_476dde04e2fc_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
