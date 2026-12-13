import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第五条（节选）　城市管理综合执法、公安、农业农村、市场监管、卫生健康等部门应当将履行职责过程中形成的与犬只管理有关的信息及时录入养犬管理服务电子信息系统，实现管理系统统一，管理信息共享，服务渠道畅通。
明示主体的整句履行义务
-/
def check_c6cc90aee13c_5 : Rule :=
  ⟨"城市管理综合执法、公安、农业农村、市场监管、卫生健康等部门", "城市管理综合执法、公安、农业农村、市场监管、卫生健康等部门", "", "将履行职责过程中形成的与犬只管理有关的信息及时录入养犬管理服务电子信息系统，实现管理系统统一，管理信息共享，服务渠道畅通", .duty⟩
theorem rule_c6cc90aee13c_5 (e : Evidence) :
    review check_c6cc90aee13c_5 e = outcome check_c6cc90aee13c_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6cc90aee13c_5.context = .yes ∧ e.party check_c6cc90aee13c_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6cc90aee13c_5.action = .yes ∧ qualification check_c6cc90aee13c_5 e = .yes :=
  review_iff check_c6cc90aee13c_5 e
example : tests check_c6cc90aee13c_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
