import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文节选
第二十五条（节选）　直接为顾客服务的人员应当持有效健康证明。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ab519164291f_25 : Rule :=
  ⟨"本条适用范围与共同条件", "直接为顾客服务的人员", "", "持有效健康证明", .duty⟩
theorem rule_ab519164291f_25 (e : Evidence) :
    review check_ab519164291f_25 e = outcome check_ab519164291f_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab519164291f_25.context = .yes ∧ e.party check_ab519164291f_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab519164291f_25.action = .yes ∧ qualification check_ab519164291f_25 e = .yes :=
  review_iff check_ab519164291f_25 e
example : tests check_ab519164291f_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
