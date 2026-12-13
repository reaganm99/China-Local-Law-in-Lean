import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a
原文节选
第十五条（节选）　（四）不得通过发帖、跟帖、评论等方式侮辱、诽谤他人，损害他人合法权益；
同一事项的主体范围与禁止行为
-/
def check_8f3d0a0a6e65_15 : Rule :=
  ⟨"（四）", "依原条核实的行为主体或事项", "", "通过发帖、跟帖、评论等方式侮辱、诽谤他人，损害他人合法权益", .ban⟩
theorem rule_8f3d0a0a6e65_15 (e : Evidence) :
    review check_8f3d0a0a6e65_15 e = outcome check_8f3d0a0a6e65_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f3d0a0a6e65_15.context = .yes ∧ e.party check_8f3d0a0a6e65_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f3d0a0a6e65_15.action = .yes ∧ qualification check_8f3d0a0a6e65_15 e = .yes :=
  review_iff check_8f3d0a0a6e65_15 e
example : tests check_8f3d0a0a6e65_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
