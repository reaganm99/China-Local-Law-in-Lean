import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文节选
第二十二条（节选）　地方铁路沿线市、县（市）区人民政府应当启动应急协调机制，向地方铁路产权单位或者使用单位通报相关信息，组织有关单位共同做好应急处置工作。
明示主体的整句履行义务
-/
def check_cb0a7a86f671_22 : Rule :=
  ⟨"地方铁路沿线市、县（市）区人民政府", "地方铁路沿线市、县（市）区人民政府", "", "启动应急协调机制，向地方铁路产权单位或者使用单位通报相关信息，组织有关单位共同做好应急处置工作", .duty⟩
theorem rule_cb0a7a86f671_22 (e : Evidence) :
    review check_cb0a7a86f671_22 e = outcome check_cb0a7a86f671_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb0a7a86f671_22.context = .yes ∧ e.party check_cb0a7a86f671_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb0a7a86f671_22.action = .yes ∧ qualification check_cb0a7a86f671_22 e = .yes :=
  review_iff check_cb0a7a86f671_22 e
example : tests check_cb0a7a86f671_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
