import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第三十条（节选）　在共用供热设施保护范围内，任何单位和个人不得从事建设建筑物、构筑物或者堆放物料，
首项明确行为的禁止行为
-/
def check_61d3247671f5_30 : Rule :=
  ⟨"在共用供热设施保护范围内", "任何单位和个人", "", "从事建设建筑物、构筑物或者堆放物料", .ban⟩
theorem rule_61d3247671f5_30 (e : Evidence) :
    review check_61d3247671f5_30 e = outcome check_61d3247671f5_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_61d3247671f5_30.context = .yes ∧ e.party check_61d3247671f5_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61d3247671f5_30.action = .yes ∧ qualification check_61d3247671f5_30 e = .yes :=
  review_iff check_61d3247671f5_30 e
example : tests check_61d3247671f5_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
