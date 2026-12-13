import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《焦作市农村公路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b5fbd376455
原文节选
第十条（节选）　交通运输、公安机关交通管理等有关部门、乡镇人民政府、街道办事处应当按照有关技术标准和规范，对农村公路交通安全设施进行管理和维护，及时增设、调换、更新交通安全设施，保持设施完好、运行正常。
同一主体整组行为的履行义务
-/
def check_80e786fd73f1_10 : Rule :=
  ⟨"本条适用范围与共同条件", "交通运输、公安机关交通管理等有关部门、乡镇人民政府、街道办事处", "", "按照有关技术标准和规范，对农村公路交通安全设施进行管理和维护，及时增设、调换、更新交通安全设施，保持设施完好、运行正常", .duty⟩
theorem rule_80e786fd73f1_10 (e : Evidence) :
    review check_80e786fd73f1_10 e = outcome check_80e786fd73f1_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_80e786fd73f1_10.context = .yes ∧ e.party check_80e786fd73f1_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80e786fd73f1_10.action = .yes ∧ qualification check_80e786fd73f1_10 e = .yes :=
  review_iff check_80e786fd73f1_10 e
example : tests check_80e786fd73f1_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
