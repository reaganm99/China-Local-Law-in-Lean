import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
原文节选
第十八条（节选）　市、县（区）人民政府应当支持、服务和保障各类研发平台建设，
首项明确行为的履行义务
-/
def check_d14acd4ec34f_18 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（区）人民政府", "", "支持、服务和保障各类研发平台建设", .duty⟩
theorem rule_d14acd4ec34f_18 (e : Evidence) :
    review check_d14acd4ec34f_18 e = outcome check_d14acd4ec34f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_d14acd4ec34f_18.context = .yes ∧ e.party check_d14acd4ec34f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d14acd4ec34f_18.action = .yes ∧ qualification check_d14acd4ec34f_18 e = .yes :=
  review_iff check_d14acd4ec34f_18 e
example : tests check_d14acd4ec34f_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
