import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第十三条（节选）　二级保护区建（构）筑物应当与周边人文景观、自然生态、湖岸风貌相协调。
适用语境与履行义务
-/
def check_9205a9b4e796_13 : Rule :=
  ⟨"二级保护区建（构）筑物", "二级保护区建（构）筑物", "", "与周边人文景观、自然生态、湖岸风貌相协调", .duty⟩
theorem rule_9205a9b4e796_13 (e : Evidence) :
    review check_9205a9b4e796_13 e = outcome check_9205a9b4e796_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_9205a9b4e796_13.context = .yes ∧ e.party check_9205a9b4e796_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9205a9b4e796_13.action = .yes ∧ qualification check_9205a9b4e796_13 e = .yes :=
  review_iff check_9205a9b4e796_13 e
example : tests check_9205a9b4e796_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
