import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文节选
第五条（节选）　工会、共青团、妇女联合会、工商联、残疾人联合会、红十字会等应当协助做好见义勇为人员的奖励和保障工作。
适用语境与履行义务
-/
def check_9905b1f4c055_5 : Rule :=
  ⟨"工会、共青团、妇女联合会、工商联、残疾人联合会、红十字会等", "工会、共青团、妇女联合会、工商联、残疾人联合会、红十字会等", "", "协助做好见义勇为人员的奖励和保障工作", .duty⟩
theorem rule_9905b1f4c055_5 (e : Evidence) :
    review check_9905b1f4c055_5 e = outcome check_9905b1f4c055_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_9905b1f4c055_5.context = .yes ∧ e.party check_9905b1f4c055_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9905b1f4c055_5.action = .yes ∧ qualification check_9905b1f4c055_5 e = .yes :=
  review_iff check_9905b1f4c055_5 e
example : tests check_9905b1f4c055_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
