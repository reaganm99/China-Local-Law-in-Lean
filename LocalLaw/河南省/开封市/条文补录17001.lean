import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第五条（节选）　市、县（区）人民政府应当将文物保护事业纳入本级国民经济和社会发展规划，将文物保护所需经费列入本级财政预算，根据文物抢救、修缮、征集、收购、陈列展览和安全设施建设等特殊需要核拨专项经费。
同一主体整组行为的履行义务
-/
def check_fa2ed1f8c149_5 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（区）人民政府", "", "将文物保护事业纳入本级国民经济和社会发展规划，将文物保护所需经费列入本级财政预算，根据文物抢救、修缮、征集、收购、陈列展览和安全设施建设等特殊需要核拨专项经费", .duty⟩
theorem rule_fa2ed1f8c149_5 (e : Evidence) :
    review check_fa2ed1f8c149_5 e = outcome check_fa2ed1f8c149_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa2ed1f8c149_5.context = .yes ∧ e.party check_fa2ed1f8c149_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa2ed1f8c149_5.action = .yes ∧ qualification check_fa2ed1f8c149_5 e = .yes :=
  review_iff check_fa2ed1f8c149_5 e
example : tests check_fa2ed1f8c149_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第二十二条（节选）　文物收藏单位应当按照国家有关规定确认风险等级，配备防火、防盗、防自然损坏的设施，达到安全防护级别要求；
同一主体整组行为的履行义务
-/
def check_fa2ed1f8c149_22 : Rule :=
  ⟨"本条适用范围与共同条件", "文物收藏单位", "", "按照国家有关规定确认风险等级，配备防火、防盗、防自然损坏的设施，达到安全防护级别要求", .duty⟩
theorem rule_fa2ed1f8c149_22 (e : Evidence) :
    review check_fa2ed1f8c149_22 e = outcome check_fa2ed1f8c149_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa2ed1f8c149_22.context = .yes ∧ e.party check_fa2ed1f8c149_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa2ed1f8c149_22.action = .yes ∧ qualification check_fa2ed1f8c149_22 e = .yes :=
  review_iff check_fa2ed1f8c149_22 e
example : tests check_fa2ed1f8c149_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
