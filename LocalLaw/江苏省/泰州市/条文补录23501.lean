import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文节选
第九条（节选）　（二）保证消防工作所需资金的投入，生产经营单位安全费用应当保证适当比例用于消防工作；
同一事项的主体范围与履行义务
-/
def check_4aaa91f4290a_9 : Rule :=
  ⟨"（二）保证消防工作所需资金的投入", "生产经营单位安全费用", "", "保证适当比例用于消防工作", .duty⟩
theorem rule_4aaa91f4290a_9 (e : Evidence) :
    review check_4aaa91f4290a_9 e = outcome check_4aaa91f4290a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_4aaa91f4290a_9.context = .yes ∧ e.party check_4aaa91f4290a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4aaa91f4290a_9.action = .yes ∧ qualification check_4aaa91f4290a_9 e = .yes :=
  review_iff check_4aaa91f4290a_9 e
example : tests check_4aaa91f4290a_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
