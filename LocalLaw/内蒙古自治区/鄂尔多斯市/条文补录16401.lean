import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第二十七条（节选）　装卸车时应当进行喷淋降尘。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b092dfed780c_27 : Rule :=
  ⟨"装卸车时", "本分句依上下文确定的适用主体", "", "进行喷淋降尘", .duty⟩
theorem rule_b092dfed780c_27 (e : Evidence) :
    review check_b092dfed780c_27 e = outcome check_b092dfed780c_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_b092dfed780c_27.context = .yes ∧ e.party check_b092dfed780c_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b092dfed780c_27.action = .yes ∧ qualification check_b092dfed780c_27 e = .yes :=
  review_iff check_b092dfed780c_27 e
example : tests check_b092dfed780c_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
