import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文节选
第十三条（节选）　（二）电动自行车停放、充电场所确需毗邻其他建筑、疏散通道、安全出口或者设置在建筑内的，应当符合相关消防安全要求；
同一事项的主体范围与履行义务
-/
def check_fd4f3347fa18_13 : Rule :=
  ⟨"（二）电动自行车停放、充电场所确需毗邻其他建筑、疏散通道、安全出口或者设置在建筑内的", "依原条核实的行为主体或事项", "", "符合相关消防安全要求", .duty⟩
theorem rule_fd4f3347fa18_13 (e : Evidence) :
    review check_fd4f3347fa18_13 e = outcome check_fd4f3347fa18_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd4f3347fa18_13.context = .yes ∧ e.party check_fd4f3347fa18_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd4f3347fa18_13.action = .yes ∧ qualification check_fd4f3347fa18_13 e = .yes :=
  review_iff check_fd4f3347fa18_13 e
example : tests check_fd4f3347fa18_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
