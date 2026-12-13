import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第四十一条（节选）　因应急处置措施损坏毗邻建筑物、构筑物和有关设施的，由县（市）、区人民政府组织修复或者补偿，房屋使用安全责任人应当依法承担相应的责任。
同一主体整组行为的履行义务
-/
def check_63d14417e4a3_41 : Rule :=
  ⟨"因应急处置措施损坏毗邻建筑物、构筑物和有关设施的，由县（市）、区人民政府组织修复或者补偿", "房屋使用安全责任人", "", "依法承担相应的责任", .duty⟩
theorem rule_63d14417e4a3_41 (e : Evidence) :
    review check_63d14417e4a3_41 e = outcome check_63d14417e4a3_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_63d14417e4a3_41.context = .yes ∧ e.party check_63d14417e4a3_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63d14417e4a3_41.action = .yes ∧ qualification check_63d14417e4a3_41 e = .yes :=
  review_iff check_63d14417e4a3_41 e
example : tests check_63d14417e4a3_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
