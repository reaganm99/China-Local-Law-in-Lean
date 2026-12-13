import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文节选
第二十二条（节选）　城市管理主管部门、公安机关交通管理部门应当按照管理职责，根据非机动车停车需求，在不影响道路通行和市容环境的条件下，合理设置非机动车停放点。
明示主体的整句履行义务
-/
def check_cf3157517ad5_22 : Rule :=
  ⟨"城市管理主管部门、公安机关交通管理部门", "城市管理主管部门、公安机关交通管理部门", "", "按照管理职责，根据非机动车停车需求，在不影响道路通行和市容环境的条件下，合理设置非机动车停放点", .duty⟩
theorem rule_cf3157517ad5_22 (e : Evidence) :
    review check_cf3157517ad5_22 e = outcome check_cf3157517ad5_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf3157517ad5_22.context = .yes ∧ e.party check_cf3157517ad5_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf3157517ad5_22.action = .yes ∧ qualification check_cf3157517ad5_22 e = .yes :=
  review_iff check_cf3157517ad5_22 e
example : tests check_cf3157517ad5_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
