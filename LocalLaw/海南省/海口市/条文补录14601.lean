import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海口市农村人居环境整治规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9b11816b49ca
原文节选
第十条（节选）　市、区人民政府应当建立健全政府主导、多方参与、市场运作的农村人居环境整治基础设施管护机制，有关部门按照职责分工对基础设施建设、运行、管护进行技术指导和监督检查。
适用语境与履行义务
-/
def check_11d69a996a9d_10 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "建立健全政府主导、多方参与、市场运作的农村人居环境整治基础设施管护机制，有关部门按照职责分工对基础设施建设、运行、管护进行技术指导和监督检查", .duty⟩
theorem rule_11d69a996a9d_10 (e : Evidence) :
    review check_11d69a996a9d_10 e = outcome check_11d69a996a9d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_11d69a996a9d_10.context = .yes ∧ e.party check_11d69a996a9d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11d69a996a9d_10.action = .yes ∧ qualification check_11d69a996a9d_10 e = .yes :=
  review_iff check_11d69a996a9d_10 e
example : tests check_11d69a996a9d_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
