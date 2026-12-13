import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文节选
第十八条（节选）　前款规定设施的经营管理单位应当加强日常检查，保证设施完好、整洁有序。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2555d66fe92e_18 : Rule :=
  ⟨"本条适用范围与共同条件", "前款规定设施的经营管理单位", "", "加强日常检查，保证设施完好、整洁有序", .duty⟩
theorem rule_2555d66fe92e_18 (e : Evidence) :
    review check_2555d66fe92e_18 e = outcome check_2555d66fe92e_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_2555d66fe92e_18.context = .yes ∧ e.party check_2555d66fe92e_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2555d66fe92e_18.action = .yes ∧ qualification check_2555d66fe92e_18 e = .yes :=
  review_iff check_2555d66fe92e_18 e
example : tests check_2555d66fe92e_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
