import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第三十四条（节选）　铁路公安机关和铁路沿线地方公安机关应当建立健全铁路治安信息共享、执法联勤联动等机制，按照职责共同维护车站、列车和铁路沿线的治安秩序。
明示主体的整句履行义务
-/
def check_3e5067337c17_34 : Rule :=
  ⟨"铁路公安机关和铁路沿线地方公安机关", "铁路公安机关和铁路沿线地方公安机关", "", "建立健全铁路治安信息共享、执法联勤联动等机制，按照职责共同维护车站、列车和铁路沿线的治安秩序", .duty⟩
theorem rule_3e5067337c17_34 (e : Evidence) :
    review check_3e5067337c17_34 e = outcome check_3e5067337c17_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e5067337c17_34.context = .yes ∧ e.party check_3e5067337c17_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e5067337c17_34.action = .yes ∧ qualification check_3e5067337c17_34 e = .yes :=
  review_iff check_3e5067337c17_34 e
example : tests check_3e5067337c17_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
