import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第六十五条（节选）　业主不得违反法律、法规以及管理规约，将住宅改变为经营性用房。
适用语境与禁止行为
-/
def check_e39cb1f0f207_65 : Rule :=
  ⟨"业主", "业主", "", "违反法律、法规以及管理规约，将住宅改变为经营性用房", .ban⟩
theorem rule_e39cb1f0f207_65 (e : Evidence) :
    review check_e39cb1f0f207_65 e = outcome check_e39cb1f0f207_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_e39cb1f0f207_65.context = .yes ∧ e.party check_e39cb1f0f207_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e39cb1f0f207_65.action = .yes ∧ qualification check_e39cb1f0f207_65 e = .yes :=
  review_iff check_e39cb1f0f207_65 e
example : tests check_e39cb1f0f207_65 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
