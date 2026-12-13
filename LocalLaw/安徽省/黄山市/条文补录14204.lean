import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，全面深化“放管服”改革，推进“一网通办”，转变政府职能，为各类市场主体投资兴业营造稳定、公平、透明、可预期的发展环境。
适用语境与履行义务
-/
def check_8c9207a71c16_3 : Rule :=
  ⟨"优化营商环境", "优化营商环境", "", "坚持市场化、法治化、国际化原则，全面深化“放管服”改革，推进“一网通办”，转变政府职能，为各类市场主体投资兴业营造稳定、公平、透明、可预期的发展环境", .duty⟩
theorem rule_8c9207a71c16_3 (e : Evidence) :
    review check_8c9207a71c16_3 e = outcome check_8c9207a71c16_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c9207a71c16_3.context = .yes ∧ e.party check_8c9207a71c16_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c9207a71c16_3.action = .yes ∧ qualification check_8c9207a71c16_3 e = .yes :=
  review_iff check_8c9207a71c16_3 e
example : tests check_8c9207a71c16_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
