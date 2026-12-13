import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第三十九条（节选）　师承教育中带徒授业情况可以作为职称评定、评优选先的相关依据。
适用语境与选择办理
-/
def check_76a53ed93c63_39 : Rule :=
  ⟨"师承教育中带徒授业情况", "师承教育中带徒授业情况", "", "作为职称评定、评优选先的相关依据", .choice⟩
theorem rule_76a53ed93c63_39 (e : Evidence) :
    review check_76a53ed93c63_39 e = outcome check_76a53ed93c63_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_76a53ed93c63_39.context = .yes ∧ e.party check_76a53ed93c63_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76a53ed93c63_39.action = .yes ∧ qualification check_76a53ed93c63_39 e = .yes :=
  review_iff check_76a53ed93c63_39 e
example : tests check_76a53ed93c63_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
