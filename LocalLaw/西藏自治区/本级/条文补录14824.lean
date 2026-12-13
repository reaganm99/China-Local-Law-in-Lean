import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第三十六条（节选）　对国家规定或者经营者承诺“三包”的商品，在“三包”有效期内，经营者应当根据约定负责修理、换货或者退货。
适用语境与履行义务
-/
def check_eb986fca3ed3_36 : Rule :=
  ⟨"对国家规定或者经营者承诺“三包”的商品，在“三包”有效期内", "经营者", "", "根据约定负责修理、换货或者退货", .duty⟩
theorem rule_eb986fca3ed3_36 (e : Evidence) :
    review check_eb986fca3ed3_36 e = outcome check_eb986fca3ed3_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb986fca3ed3_36.context = .yes ∧ e.party check_eb986fca3ed3_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb986fca3ed3_36.action = .yes ∧ qualification check_eb986fca3ed3_36 e = .yes :=
  review_iff check_eb986fca3ed3_36 e
example : tests check_eb986fca3ed3_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
