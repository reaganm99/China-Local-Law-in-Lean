import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第二十一条（节选）　机关、团体、企业事业单位应当将气象灾害防御纳入本单位突发事件应急预案，配合所在地人民政府开展气象灾害应急演练和培训。
明示主体的整句履行义务
-/
def check_3672cad15814_21 : Rule :=
  ⟨"机关、团体、企业事业单位", "机关、团体、企业事业单位", "", "将气象灾害防御纳入本单位突发事件应急预案，配合所在地人民政府开展气象灾害应急演练和培训", .duty⟩
theorem rule_3672cad15814_21 (e : Evidence) :
    review check_3672cad15814_21 e = outcome check_3672cad15814_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_3672cad15814_21.context = .yes ∧ e.party check_3672cad15814_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3672cad15814_21.action = .yes ∧ qualification check_3672cad15814_21 e = .yes :=
  review_iff check_3672cad15814_21 e
example : tests check_3672cad15814_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
