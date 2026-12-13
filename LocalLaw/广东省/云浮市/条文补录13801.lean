import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第四十四条（节选）　因居住分散等原因难以集中收集处理的村庄，应当采用生态化方式处理生活污水。
适用语境与履行义务
-/
def check_598401ebae92_44 : Rule :=
  ⟨"因居住分散等原因难以集中收集处理的村庄", "因居住分散等原因难以集中收集处理的村庄", "", "采用生态化方式处理生活污水", .duty⟩
theorem rule_598401ebae92_44 (e : Evidence) :
    review check_598401ebae92_44 e = outcome check_598401ebae92_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_598401ebae92_44.context = .yes ∧ e.party check_598401ebae92_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_598401ebae92_44.action = .yes ∧ qualification check_598401ebae92_44 e = .yes :=
  review_iff check_598401ebae92_44 e
example : tests check_598401ebae92_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
