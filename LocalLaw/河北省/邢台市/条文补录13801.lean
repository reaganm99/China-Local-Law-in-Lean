import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第二十一条（节选）　对于价值较高的工业遗产，工业和信息化行政主管部门应当与保护责任人签订工业遗产保护协议，明确相关权利与义务。
适用语境与履行义务
-/
def check_fe9b8ebaac3c_21 : Rule :=
  ⟨"对于价值较高的工业遗产", "工业和信息化行政主管部门", "", "与保护责任人签订工业遗产保护协议，明确相关权利与义务", .duty⟩
theorem rule_fe9b8ebaac3c_21 (e : Evidence) :
    review check_fe9b8ebaac3c_21 e = outcome check_fe9b8ebaac3c_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe9b8ebaac3c_21.context = .yes ∧ e.party check_fe9b8ebaac3c_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe9b8ebaac3c_21.action = .yes ∧ qualification check_fe9b8ebaac3c_21 e = .yes :=
  review_iff check_fe9b8ebaac3c_21 e
example : tests check_fe9b8ebaac3c_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第十条（节选）　因实施见义勇为行为，见义勇为行为人及其配偶、直系亲属合法权益受到侵害的，司法行政部门应当提供法律援助。
适用语境与履行义务
-/
def check_21bfd8a7fbb4_10 : Rule :=
  ⟨"因实施见义勇为行为，见义勇为行为人及其配偶、直系亲属合法权益受到侵害的", "司法行政部门", "", "提供法律援助", .duty⟩
theorem rule_21bfd8a7fbb4_10 (e : Evidence) :
    review check_21bfd8a7fbb4_10 e = outcome check_21bfd8a7fbb4_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_21bfd8a7fbb4_10.context = .yes ∧ e.party check_21bfd8a7fbb4_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_21bfd8a7fbb4_10.action = .yes ∧ qualification check_21bfd8a7fbb4_10 e = .yes :=
  review_iff check_21bfd8a7fbb4_10 e
example : tests check_21bfd8a7fbb4_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
