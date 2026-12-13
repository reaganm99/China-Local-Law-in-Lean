import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《白城市大安嫩江湾旅游区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a887c4a1c1b
原文节选
第七条（节选）　旅游区内的游客和其他人员都有保护旅游区资源和设施的义务，
明文义务的履行记录
-/
def check_84e558ed9ea2_7 : Rule :=
  ⟨"本条适用范围与共同条件", "旅游区内的游客和其他人员", "", "保护旅游区资源和设施", .duty⟩
theorem rule_84e558ed9ea2_7 (e : Evidence) :
    review check_84e558ed9ea2_7 e = outcome check_84e558ed9ea2_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_84e558ed9ea2_7.context = .yes ∧ e.party check_84e558ed9ea2_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84e558ed9ea2_7.action = .yes ∧ qualification check_84e558ed9ea2_7 e = .yes :=
  review_iff check_84e558ed9ea2_7 e
example : tests check_84e558ed9ea2_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
