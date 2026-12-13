import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第二十三条（节选）　在传统村落建设控制地带内新建、扩建、重建、改建、外装修、外装饰和修缮建筑物、构筑物，应当符合传统村落保护发展规划要求，保证色彩、体量、高度、建筑形式与传统村落整体风貌相协调，且不影响传统村落核心保护范围轮廓线和主要视线走廊。
适用语境与履行义务
-/
def check_caf39de3900f_23 : Rule :=
  ⟨"在传统村落建设控制地带内新建、扩建、重建、改建、外装修、外装饰和修缮建筑物、构筑物", "在传统村落建设控制地带内新建、扩建、重建、改建、外装修、外装饰和修缮建筑物、构筑物", "", "符合传统村落保护发展规划要求，保证色彩、体量、高度、建筑形式与传统村落整体风貌相协调，且不影响传统村落核心保护范围轮廓线和主要视线走廊", .duty⟩
theorem rule_caf39de3900f_23 (e : Evidence) :
    review check_caf39de3900f_23 e = outcome check_caf39de3900f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_caf39de3900f_23.context = .yes ∧ e.party check_caf39de3900f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_caf39de3900f_23.action = .yes ∧ qualification check_caf39de3900f_23 e = .yes :=
  review_iff check_caf39de3900f_23 e
example : tests check_caf39de3900f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文节选
第八条（节选）　市交通运输主管部门等相关部门和轨道交通运营单位，应当经常性开展轨道交通运营安全知识的宣传和教育，提高社会公众的安全意识。
适用语境与履行义务
-/
def check_f0df844969d1_8 : Rule :=
  ⟨"市交通运输主管部门等相关部门和轨道交通运营单位", "市交通运输主管部门等相关部门和轨道交通运营单位", "", "经常性开展轨道交通运营安全知识的宣传和教育，提高社会公众的安全意识", .duty⟩
theorem rule_f0df844969d1_8 (e : Evidence) :
    review check_f0df844969d1_8 e = outcome check_f0df844969d1_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0df844969d1_8.context = .yes ∧ e.party check_f0df844969d1_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0df844969d1_8.action = .yes ∧ qualification check_f0df844969d1_8 e = .yes :=
  review_iff check_f0df844969d1_8 e
example : tests check_f0df844969d1_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
