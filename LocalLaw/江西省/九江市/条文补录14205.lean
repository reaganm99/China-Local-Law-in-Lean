import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第三十条（节选）　承担行政执法职能的部门、单位，应当根据本条例和相关法律、法规，完善检查监督、投诉举报、教育指导、奖励惩戒等文明行为实施与保障工作机制，提高公正执法、文明服务水平。
适用语境与履行义务
-/
def check_d3719e2a9378_30 : Rule :=
  ⟨"承担行政执法职能的部门、单位", "承担行政执法职能的部门、单位", "", "根据本条例和相关法律、法规，完善检查监督、投诉举报、教育指导、奖励惩戒等文明行为实施与保障工作机制，提高公正执法、文明服务水平", .duty⟩
theorem rule_d3719e2a9378_30 (e : Evidence) :
    review check_d3719e2a9378_30 e = outcome check_d3719e2a9378_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3719e2a9378_30.context = .yes ∧ e.party check_d3719e2a9378_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3719e2a9378_30.action = .yes ∧ qualification check_d3719e2a9378_30 e = .yes :=
  review_iff check_d3719e2a9378_30 e
example : tests check_d3719e2a9378_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
