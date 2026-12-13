import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第十九条（节选）　市、县（市、区）人民政府应当发展“互联网+照护服务”，积极发展家庭养老床位和护理型养老床位，方便失能老年人照护。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9cdedb8abc3d_19 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）人民政府", "", "发展“互联网+照护服务”，积极发展家庭养老床位和护理型养老床位，方便失能老年人照护", .duty⟩
theorem rule_9cdedb8abc3d_19 (e : Evidence) :
    review check_9cdedb8abc3d_19 e = outcome check_9cdedb8abc3d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_9cdedb8abc3d_19.context = .yes ∧ e.party check_9cdedb8abc3d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9cdedb8abc3d_19.action = .yes ∧ qualification check_9cdedb8abc3d_19 e = .yes :=
  review_iff check_9cdedb8abc3d_19 e
example : tests check_9cdedb8abc3d_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
