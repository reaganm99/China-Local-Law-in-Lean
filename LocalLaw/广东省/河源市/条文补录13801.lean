import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第十四条（节选）　任何单位和个人未经批准，不得擅自引进、释放或者丢弃外来物种。
适用语境与禁止行为
-/
def check_55b6f8f85cc9_14 : Rule :=
  ⟨"任何单位和个人未经批准", "任何单位和个人未经批准", "", "擅自引进、释放或者丢弃外来物种", .ban⟩
theorem rule_55b6f8f85cc9_14 (e : Evidence) :
    review check_55b6f8f85cc9_14 e = outcome check_55b6f8f85cc9_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_55b6f8f85cc9_14.context = .yes ∧ e.party check_55b6f8f85cc9_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_55b6f8f85cc9_14.action = .yes ∧ qualification check_55b6f8f85cc9_14 e = .yes :=
  review_iff check_55b6f8f85cc9_14 e
example : tests check_55b6f8f85cc9_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
