import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《忻州市五台山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
原文节选
第五条（节选）　进入景区的任何单位和个人都有保护五台山风景名胜资源、自然生态环境、文化景观遗产和景区公共设施的义务，
明文义务的履行记录
-/
def check_0862ef7bf1b2_5 : Rule :=
  ⟨"本条适用范围与共同条件", "进入景区的任何单位和个人", "", "保护五台山风景名胜资源、自然生态环境、文化景观遗产和景区公共设施", .duty⟩
theorem rule_0862ef7bf1b2_5 (e : Evidence) :
    review check_0862ef7bf1b2_5 e = outcome check_0862ef7bf1b2_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_0862ef7bf1b2_5.context = .yes ∧ e.party check_0862ef7bf1b2_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0862ef7bf1b2_5.action = .yes ∧ qualification check_0862ef7bf1b2_5 e = .yes :=
  review_iff check_0862ef7bf1b2_5 e
example : tests check_0862ef7bf1b2_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
