import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淄博市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1011b30c7
原文节选
第四条（节选）　市及各区（县）卫生行政管理部门是本行政区内公共场所禁止吸烟的主管机关，负责公共场所禁止吸烟的监督和管理。
分句前提与独立禁止事项核查
-/
def check_42b3b55a88c7_4 : Rule :=
  ⟨"本条适用范围与共同条件", "市及各区（县）卫生行政管理部门是本行政区内公共场所", "", "吸烟的主管机关", .ban⟩
theorem rule_42b3b55a88c7_4 (e : Evidence) :
    review check_42b3b55a88c7_4 e = outcome check_42b3b55a88c7_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_42b3b55a88c7_4.context = .yes ∧ e.party check_42b3b55a88c7_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42b3b55a88c7_4.action = .yes ∧ qualification check_42b3b55a88c7_4 e = .yes :=
  review_iff check_42b3b55a88c7_4 e
example : tests check_42b3b55a88c7_4 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第八条（节选）　任何单位和个人都应当爱护绿化成果和绿化设施，对损害绿化成果和绿化设施的行为有权进行制止、检举和控告。
分句前提与独立义务核查
-/
def check_367c357a3d58_8 : Rule :=
  ⟨"任何单位和个人都", "本分句依上下文确定的适用主体", "", "爱护绿化成果和绿化设施", .duty⟩
theorem rule_367c357a3d58_8 (e : Evidence) :
    review check_367c357a3d58_8 e = outcome check_367c357a3d58_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_367c357a3d58_8.context = .yes ∧ e.party check_367c357a3d58_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_367c357a3d58_8.action = .yes ∧ qualification check_367c357a3d58_8 e = .yes :=
  review_iff check_367c357a3d58_8 e
example : tests check_367c357a3d58_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
