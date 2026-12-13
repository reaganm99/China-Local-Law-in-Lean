import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第七条（节选）　任何单位和公民有权对文明行为促进工作提出意见、建议，
首项明确行为的行使权利
-/
def check_b11a3c6d4e53_7 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和公民", "", "对文明行为促进工作提出意见、建议", .right⟩
theorem rule_b11a3c6d4e53_7 (e : Evidence) :
    review check_b11a3c6d4e53_7 e = outcome check_b11a3c6d4e53_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_b11a3c6d4e53_7.context = .yes ∧ e.party check_b11a3c6d4e53_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b11a3c6d4e53_7.action = .yes ∧ qualification check_b11a3c6d4e53_7 e = .yes :=
  review_iff check_b11a3c6d4e53_7 e
example : tests check_b11a3c6d4e53_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
