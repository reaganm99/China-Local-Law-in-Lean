import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第二十九条（节选）　前款规定设施的经营管理者应当加强日常维护管理，保证设施完好可用、整洁有序，并设置显著的文明提示。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ca88c5c4a100_29 : Rule :=
  ⟨"前款规定设施的经营管理者", "本分句依上下文确定的适用主体", "", "加强日常维护管理，保证设施完好可用、整洁有序，并设置显著的文明提示", .duty⟩
theorem rule_ca88c5c4a100_29 (e : Evidence) :
    review check_ca88c5c4a100_29 e = outcome check_ca88c5c4a100_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca88c5c4a100_29.context = .yes ∧ e.party check_ca88c5c4a100_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca88c5c4a100_29.action = .yes ∧ qualification check_ca88c5c4a100_29 e = .yes :=
  review_iff check_ca88c5c4a100_29 e
example : tests check_ca88c5c4a100_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
