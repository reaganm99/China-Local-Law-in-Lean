import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第六条（节选）　单位和个人都有享受良好绿化环境的权利，
明文权利的行使记录
-/
def check_b01603cd0151_6 : Rule :=
  ⟨"本条适用范围与共同条件", "单位和个人", "", "享受良好绿化环境", .right⟩
theorem rule_b01603cd0151_6 (e : Evidence) :
    review check_b01603cd0151_6 e = outcome check_b01603cd0151_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_b01603cd0151_6.context = .yes ∧ e.party check_b01603cd0151_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b01603cd0151_6.action = .yes ∧ qualification check_b01603cd0151_6 e = .yes :=
  review_iff check_b01603cd0151_6 e
example : tests check_b01603cd0151_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第七条（节选）　市政设施属社会公共设施，任何单位和个人都有爱护的义务，
明文义务的履行记录
-/
def check_bf2c6b460b4e_7 : Rule :=
  ⟨"市政设施属社会公共设施", "任何单位和个人", "", "爱护", .duty⟩
theorem rule_bf2c6b460b4e_7 (e : Evidence) :
    review check_bf2c6b460b4e_7 e = outcome check_bf2c6b460b4e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf2c6b460b4e_7.context = .yes ∧ e.party check_bf2c6b460b4e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf2c6b460b4e_7.action = .yes ∧ qualification check_bf2c6b460b4e_7 e = .yes :=
  review_iff check_bf2c6b460b4e_7 e
example : tests check_bf2c6b460b4e_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
