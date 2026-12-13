import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第三十三条（节选）　安福武功山管委会应当与萍乡武功山管委会、宜春明月山管委会逐步建立统一的信息发布平台，
首项明确行为的履行义务
-/
def check_1c5f80e3536d_33 : Rule :=
  ⟨"安福武功山管委会", "本分句依上下文确定的适用主体", "", "与萍乡武功山管委会、宜春明月山管委会逐步建立统一的信息发布平台", .duty⟩
theorem rule_1c5f80e3536d_33 (e : Evidence) :
    review check_1c5f80e3536d_33 e = outcome check_1c5f80e3536d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c5f80e3536d_33.context = .yes ∧ e.party check_1c5f80e3536d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c5f80e3536d_33.action = .yes ∧ qualification check_1c5f80e3536d_33 e = .yes :=
  review_iff check_1c5f80e3536d_33 e
example : tests check_1c5f80e3536d_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
