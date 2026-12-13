import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《阳江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
原文节选
第十八条（节选）　（五）网络运营者应当依法经营，采取有效措施配合相关部门维护安全健康的网络环境；
同一事项的主体范围与履行义务
-/
def check_f9df0532b0de_18 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "（五）网络运营者", "依法", "经营，采取有效措施配合相关部门维护安全健康的网络环境", .duty⟩
theorem rule_f9df0532b0de_18 (e : Evidence) :
    review check_f9df0532b0de_18 e = outcome check_f9df0532b0de_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9df0532b0de_18.context = .yes ∧ e.party check_f9df0532b0de_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9df0532b0de_18.action = .yes ∧ qualification check_f9df0532b0de_18 e = .yes :=
  review_iff check_f9df0532b0de_18 e
example : tests check_f9df0532b0de_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
