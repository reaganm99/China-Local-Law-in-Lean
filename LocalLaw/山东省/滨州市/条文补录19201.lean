import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第三十七条（节选）　因海岸带生态保护与利用需要，合法权益受到损害的单位和个人，有依法要求补偿与赔偿的权利。
明文权利的行使记录
-/
def check_f21cdff5701b_37 : Rule :=
  ⟨"因海岸带生态保护与利用需要，合法权益受到损害的单位和个人，", "本分句依上下文确定的适用主体", "", "依法要求补偿与赔偿", .right⟩
theorem rule_f21cdff5701b_37 (e : Evidence) :
    review check_f21cdff5701b_37 e = outcome check_f21cdff5701b_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_f21cdff5701b_37.context = .yes ∧ e.party check_f21cdff5701b_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f21cdff5701b_37.action = .yes ∧ qualification check_f21cdff5701b_37 e = .yes :=
  review_iff check_f21cdff5701b_37 e
example : tests check_f21cdff5701b_37 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
