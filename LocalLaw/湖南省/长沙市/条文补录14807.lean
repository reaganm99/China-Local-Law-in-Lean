import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第十一条（节选）　城市公共客运发展规划经市人民政府批准后公布实施，任何单位和个人不得擅自变更。
限定方式与禁止行为
-/
def check_186f49e2f736_11 : Rule :=
  ⟨"城市公共客运发展规划经市人民政府批准后公布实施", "任何单位和个人", "擅自", "变更", .ban⟩
theorem rule_186f49e2f736_11 (e : Evidence) :
    review check_186f49e2f736_11 e = outcome check_186f49e2f736_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_186f49e2f736_11.context = .yes ∧ e.party check_186f49e2f736_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_186f49e2f736_11.action = .yes ∧ qualification check_186f49e2f736_11 e = .yes :=
  review_iff check_186f49e2f736_11 e
example : tests check_186f49e2f736_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文节选
第十七条（节选）　城市桥梁、隧道养护作业应当避让交通高峰时段。
适用语境与履行义务
-/
def check_96d06283357f_17 : Rule :=
  ⟨"城市桥梁、隧道养护作业", "城市桥梁、隧道养护作业", "", "避让交通高峰时段", .duty⟩
theorem rule_96d06283357f_17 (e : Evidence) :
    review check_96d06283357f_17 e = outcome check_96d06283357f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_96d06283357f_17.context = .yes ∧ e.party check_96d06283357f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96d06283357f_17.action = .yes ∧ qualification check_96d06283357f_17 e = .yes :=
  review_iff check_96d06283357f_17 e
example : tests check_96d06283357f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
