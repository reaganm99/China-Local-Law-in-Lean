import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第十六条（节选）　机动车停车泊位和非机动车停放点应当科学规划、合理布局，规范设置，并根据城市发展、功能区划、人口分布和道路交通情况，科学划定禁停路段。
适用语境与履行义务
-/
def check_97d3876da6a5_16 : Rule :=
  ⟨"机动车停车泊位和非机动车停放点", "机动车停车泊位和非机动车停放点", "", "科学规划、合理布局，规范设置，并根据城市发展、功能区划、人口分布和道路交通情况，科学划定禁停路段", .duty⟩
theorem rule_97d3876da6a5_16 (e : Evidence) :
    review check_97d3876da6a5_16 e = outcome check_97d3876da6a5_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_97d3876da6a5_16.context = .yes ∧ e.party check_97d3876da6a5_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97d3876da6a5_16.action = .yes ∧ qualification check_97d3876da6a5_16 e = .yes :=
  review_iff check_97d3876da6a5_16 e
example : tests check_97d3876da6a5_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
