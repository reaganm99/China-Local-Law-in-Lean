import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文节选
第八条（节选）　业主不得以放弃业主权利为由拒不履行业主义务。
适用语境与禁止行为
-/
def check_a9ee6ca36ba4_8 : Rule :=
  ⟨"业主", "业主", "", "以放弃业主权利为由拒不履行业主义务", .ban⟩
theorem rule_a9ee6ca36ba4_8 (e : Evidence) :
    review check_a9ee6ca36ba4_8 e = outcome check_a9ee6ca36ba4_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9ee6ca36ba4_8.context = .yes ∧ e.party check_a9ee6ca36ba4_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9ee6ca36ba4_8.action = .yes ∧ qualification check_a9ee6ca36ba4_8 e = .yes :=
  review_iff check_a9ee6ca36ba4_8 e
example : tests check_a9ee6ca36ba4_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
