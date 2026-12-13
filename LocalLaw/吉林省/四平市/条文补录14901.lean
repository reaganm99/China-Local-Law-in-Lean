import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文节选
第二十一条（节选）　城市管理行政执法部门、公安机关交通管理部门应当强化监督检查，及时发现、制止和处理违法停车行为。
明示主体的整句履行义务
-/
def check_c5f4d9d4e108_21 : Rule :=
  ⟨"城市管理行政执法部门、公安机关交通管理部门", "城市管理行政执法部门、公安机关交通管理部门", "", "强化监督检查，及时发现、制止和处理违法停车行为", .duty⟩
theorem rule_c5f4d9d4e108_21 (e : Evidence) :
    review check_c5f4d9d4e108_21 e = outcome check_c5f4d9d4e108_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_c5f4d9d4e108_21.context = .yes ∧ e.party check_c5f4d9d4e108_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c5f4d9d4e108_21.action = .yes ∧ qualification check_c5f4d9d4e108_21 e = .yes :=
  review_iff check_c5f4d9d4e108_21 e
example : tests check_c5f4d9d4e108_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
