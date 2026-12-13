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
第四十六条（节选）　（二）应当保证安全设施的必要投入，为从业人员提供必要的安全生产条件，加强对从业人员的安全生产培训；
同一事项的主体范围与履行义务
-/
def check_186f49e2f736_46 : Rule :=
  ⟨"（二）", "依原条核实的行为主体或事项", "", "保证安全设施的必要投入，为从业人员提供必要的安全生产条件，加强对从业人员的安全生产培训", .duty⟩
theorem rule_186f49e2f736_46 (e : Evidence) :
    review check_186f49e2f736_46 e = outcome check_186f49e2f736_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_186f49e2f736_46.context = .yes ∧ e.party check_186f49e2f736_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_186f49e2f736_46.action = .yes ∧ qualification check_186f49e2f736_46 e = .yes :=
  review_iff check_186f49e2f736_46 e
example : tests check_186f49e2f736_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第二十二条（节选）　（六）人员密集场所的门窗不得设置影响逃生和灭火救援的障碍物；
同一事项的主体范围与禁止行为
-/
def check_a17f0c8551a5_22 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "（六）人员密集场所的门窗", "", "设置影响逃生和灭火救援的障碍物", .ban⟩
theorem rule_a17f0c8551a5_22 (e : Evidence) :
    review check_a17f0c8551a5_22 e = outcome check_a17f0c8551a5_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_a17f0c8551a5_22.context = .yes ∧ e.party check_a17f0c8551a5_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a17f0c8551a5_22.action = .yes ∧ qualification check_a17f0c8551a5_22 e = .yes :=
  review_iff check_a17f0c8551a5_22 e
example : tests check_a17f0c8551a5_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
