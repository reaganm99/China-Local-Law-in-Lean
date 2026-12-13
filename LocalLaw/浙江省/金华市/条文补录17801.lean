import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第三十三条（节选）　居家养老服务机构及其从业人员应当尊重和关爱老年人，维护老年人尊严，保护老年人隐私，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1c4d12b4644d_33 : Rule :=
  ⟨"本条适用范围与共同条件", "居家养老服务机构及其从业人员", "", "尊重和关爱老年人，维护老年人尊严，保护老年人隐私", .duty⟩
theorem rule_1c4d12b4644d_33 (e : Evidence) :
    review check_1c4d12b4644d_33 e = outcome check_1c4d12b4644d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c4d12b4644d_33.context = .yes ∧ e.party check_1c4d12b4644d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c4d12b4644d_33.action = .yes ∧ qualification check_1c4d12b4644d_33 e = .yes :=
  review_iff check_1c4d12b4644d_33 e
example : tests check_1c4d12b4644d_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
