import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第二十六条（节选）　前款规定设施的经营管理者应当加强日常维护管理，保证设施完好可用、整洁有序，并设置显著的文明提示。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bc323a212755_26 : Rule :=
  ⟨"前款规定设施的经营管理者", "本分句依上下文确定的适用主体", "", "加强日常维护管理，保证设施完好可用、整洁有序，并设置显著的文明提示", .duty⟩
theorem rule_bc323a212755_26 (e : Evidence) :
    review check_bc323a212755_26 e = outcome check_bc323a212755_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc323a212755_26.context = .yes ∧ e.party check_bc323a212755_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc323a212755_26.action = .yes ∧ qualification check_bc323a212755_26 e = .yes :=
  review_iff check_bc323a212755_26 e
example : tests check_bc323a212755_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
