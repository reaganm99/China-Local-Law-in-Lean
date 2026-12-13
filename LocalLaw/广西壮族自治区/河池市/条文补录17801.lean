import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第二十四条（节选）　常务委员会依照前款规定审议法规案，应当通过多种形式征求市人民代表大会代表的意见，并将有关情况予以反馈。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_905f717b5231_24 : Rule :=
  ⟨"常务委员会依照前款规定审议法规案，", "本分句依上下文确定的适用主体", "", "通过多种形式征求市人民代表大会代表的意见，并将有关情况予以反馈", .duty⟩
theorem rule_905f717b5231_24 (e : Evidence) :
    review check_905f717b5231_24 e = outcome check_905f717b5231_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_905f717b5231_24.context = .yes ∧ e.party check_905f717b5231_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_905f717b5231_24.action = .yes ∧ qualification check_905f717b5231_24 e = .yes :=
  review_iff check_905f717b5231_24 e
example : tests check_905f717b5231_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
