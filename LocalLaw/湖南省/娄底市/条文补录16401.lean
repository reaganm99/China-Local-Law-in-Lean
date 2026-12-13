import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文节选
第三条（节选）　文明行为促进工作应当坚持引导、鼓励、教育、处罚相结合的原则，构建党委统一领导、政府组织实施、部门各负其责、社会共同参与的工作机制。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b0d5e4261d63_3 : Rule :=
  ⟨"本条适用范围与共同条件", "文明行为促进工作", "", "坚持引导、鼓励、教育、处罚相结合的原则，构建党委统一领导、政府组织实施、部门各负其责、社会共同参与的工作机制", .duty⟩
theorem rule_b0d5e4261d63_3 (e : Evidence) :
    review check_b0d5e4261d63_3 e = outcome check_b0d5e4261d63_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0d5e4261d63_3.context = .yes ∧ e.party check_b0d5e4261d63_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0d5e4261d63_3.action = .yes ∧ qualification check_b0d5e4261d63_3 e = .yes :=
  review_iff check_b0d5e4261d63_3 e
example : tests check_b0d5e4261d63_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
