import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第四十九条（节选）　燃气安全事故的调查处理，应当根据事故的具体情况，由有关人民政府组织应急管理、燃气行政主管部门、公安以及其他负有安全生产监督管理责任的有关部门和单位，按照各自职责，进行事故现场勘察、调查取证，查清事故经过、事故原因和事故损失，查明事故性质，认定事故责任，并对事故责任者依法追究责任。
同一事项的主体范围与履行义务
-/
def check_d2e797ab5d2c_49 : Rule :=
  ⟨"燃气安全事故的调查处理", "依原条核实的行为主体或事项", "", "根据事故的具体情况，由有关人民政府组织应急管理、燃气行政主管部门、公安以及其他负有安全生产监督管理责任的有关部门和单位，按照各自职责，进行事故现场勘察、调查取证，查清事故经过、事故原因和事故损失，查明事故性质，认定事故责任，并对事故责任者依法追究责任", .duty⟩
theorem rule_d2e797ab5d2c_49 (e : Evidence) :
    review check_d2e797ab5d2c_49 e = outcome check_d2e797ab5d2c_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2e797ab5d2c_49.context = .yes ∧ e.party check_d2e797ab5d2c_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2e797ab5d2c_49.action = .yes ∧ qualification check_d2e797ab5d2c_49 e = .yes :=
  review_iff check_d2e797ab5d2c_49 e
example : tests check_d2e797ab5d2c_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
