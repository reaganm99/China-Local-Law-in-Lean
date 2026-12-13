import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百零四条（节选）　公安机关交通管理部门应当会同安全生产监督管理、环境保护、交通运输、消防、卫生计生、气象等部门和高速公路经营企业、医疗急救、抢险救援等单位采取措施，排除险情，恢复交通。
明示主体的整句履行义务
-/
def check_d3f68cd1e21b_104 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "会同安全生产监督管理、环境保护、交通运输、消防、卫生计生、气象等部门和高速公路经营企业、医疗急救、抢险救援等单位采取措施，排除险情，恢复交通", .duty⟩
theorem rule_d3f68cd1e21b_104 (e : Evidence) :
    review check_d3f68cd1e21b_104 e = outcome check_d3f68cd1e21b_104.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3f68cd1e21b_104.context = .yes ∧ e.party check_d3f68cd1e21b_104.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3f68cd1e21b_104.action = .yes ∧ qualification check_d3f68cd1e21b_104 e = .yes :=
  review_iff check_d3f68cd1e21b_104 e
example : tests check_d3f68cd1e21b_104 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
