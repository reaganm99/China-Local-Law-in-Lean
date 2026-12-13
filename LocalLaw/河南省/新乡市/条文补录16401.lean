import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新乡市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b5cbb0b6413
原文节选
第十四条（节选）　市网格化服务管理主管部门应当建立网格化服务管理事项负面清单，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b000c7a555cc_14 : Rule :=
  ⟨"本条适用范围与共同条件", "市网格化服务管理主管部门", "", "建立网格化服务管理事项负面清单", .duty⟩
theorem rule_b000c7a555cc_14 (e : Evidence) :
    review check_b000c7a555cc_14 e = outcome check_b000c7a555cc_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_b000c7a555cc_14.context = .yes ∧ e.party check_b000c7a555cc_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b000c7a555cc_14.action = .yes ∧ qualification check_b000c7a555cc_14 e = .yes :=
  review_iff check_b000c7a555cc_14 e
example : tests check_b000c7a555cc_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
