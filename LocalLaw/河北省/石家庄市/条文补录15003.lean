import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第十六条（节选）　市、县级人民政府及其农业农村、林业、园林等部门应当鼓励和支持植物新品种培育和种质资源研发以及育种材料创新。
明示主体的整句履行义务
-/
def check_5e48f562cb68_16 : Rule :=
  ⟨"市、县级人民政府及其农业农村、林业、园林等部门", "市、县级人民政府及其农业农村、林业、园林等部门", "", "鼓励和支持植物新品种培育和种质资源研发以及育种材料创新", .duty⟩
theorem rule_5e48f562cb68_16 (e : Evidence) :
    review check_5e48f562cb68_16 e = outcome check_5e48f562cb68_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_5e48f562cb68_16.context = .yes ∧ e.party check_5e48f562cb68_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5e48f562cb68_16.action = .yes ∧ qualification check_5e48f562cb68_16 e = .yes :=
  review_iff check_5e48f562cb68_16 e
example : tests check_5e48f562cb68_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
