import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第四十三条（节选）　市政设施养护、维修、检查专用车辆应当使用统一标志。
适用语境与履行义务
-/
def check_bf4c1a855f11_43 : Rule :=
  ⟨"市政设施养护、维修、检查专用车辆", "市政设施养护、维修、检查专用车辆", "", "使用统一标志", .duty⟩
theorem rule_bf4c1a855f11_43 (e : Evidence) :
    review check_bf4c1a855f11_43 e = outcome check_bf4c1a855f11_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf4c1a855f11_43.context = .yes ∧ e.party check_bf4c1a855f11_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf4c1a855f11_43.action = .yes ∧ qualification check_bf4c1a855f11_43 e = .yes :=
  review_iff check_bf4c1a855f11_43 e
example : tests check_bf4c1a855f11_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
