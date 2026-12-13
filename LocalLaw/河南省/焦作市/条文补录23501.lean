import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《焦作市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623
原文节选
第十一条（节选）　（三）携犬出户束绳牵引，即时清除犬只粪便，乘坐电梯或者在人员密集场所，应当为犬只佩戴嘴套，怀抱或者将犬只装入犬袋、犬笼；
同一事项的主体范围与履行义务
-/
def check_9d349b93e0eb_11 : Rule :=
  ⟨"（三）携犬出户束绳牵引，即时清除犬只粪便，乘坐电梯或者在人员密集场所", "依原条核实的行为主体或事项", "", "为犬只佩戴嘴套，怀抱或者将犬只装入犬袋、犬笼", .duty⟩
theorem rule_9d349b93e0eb_11 (e : Evidence) :
    review check_9d349b93e0eb_11 e = outcome check_9d349b93e0eb_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d349b93e0eb_11.context = .yes ∧ e.party check_9d349b93e0eb_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d349b93e0eb_11.action = .yes ∧ qualification check_9d349b93e0eb_11 e = .yes :=
  review_iff check_9d349b93e0eb_11 e
example : tests check_9d349b93e0eb_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
