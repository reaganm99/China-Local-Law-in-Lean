import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第二十八条（节选）　设有自动消防设施的建筑物，其所有人或者使用人应当对自动消防设施每年至少进行一次消防安全技术检测，确保设施的完好有效。
同一事项的主体范围与履行义务
-/
def check_f8dcfaf8042b_28 : Rule :=
  ⟨"设有自动消防设施的建筑物", "其所有人或者使用人", "", "对自动消防设施每年至少进行一次消防安全技术检测，确保设施的完好有效", .duty⟩
theorem rule_f8dcfaf8042b_28 (e : Evidence) :
    review check_f8dcfaf8042b_28 e = outcome check_f8dcfaf8042b_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8dcfaf8042b_28.context = .yes ∧ e.party check_f8dcfaf8042b_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8dcfaf8042b_28.action = .yes ∧ qualification check_f8dcfaf8042b_28 e = .yes :=
  review_iff check_f8dcfaf8042b_28 e
example : tests check_f8dcfaf8042b_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文节选
第十条（节选）　在特种海产品禁渔期内，因科研、教学、繁育苗种等特殊需要采捕特种海产品苗种及怀卵亲体的，应当向市海洋渔业行政主管部门申报，经省级渔业行政主管部门批准，并按照批准的海区、时限、品种、数量和采捕方式捕捞。
同一事项的主体范围与履行义务
-/
def check_dd30426d3c99_10 : Rule :=
  ⟨"在特种海产品禁渔期内，因科研、教学、繁育苗种等特殊需要采捕特种海产品苗种及怀卵亲体的", "依原条核实的行为主体或事项", "", "向市海洋渔业行政主管部门申报，经省级渔业行政主管部门批准，并按照批准的海区、时限、品种、数量和采捕方式捕捞", .duty⟩
theorem rule_dd30426d3c99_10 (e : Evidence) :
    review check_dd30426d3c99_10 e = outcome check_dd30426d3c99_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd30426d3c99_10.context = .yes ∧ e.party check_dd30426d3c99_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd30426d3c99_10.action = .yes ∧ qualification check_dd30426d3c99_10 e = .yes :=
  review_iff check_dd30426d3c99_10 e
example : tests check_dd30426d3c99_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第四十二条（节选）　上述作业穿过轨道下方的，安全防护方案还应当经专家审查论证。
同一事项的主体范围与履行义务
-/
def check_146540e08c10_42 : Rule :=
  ⟨"上述作业穿过轨道下方的", "安全防护方案还", "", "经专家审查论证", .duty⟩
theorem rule_146540e08c10_42 (e : Evidence) :
    review check_146540e08c10_42 e = outcome check_146540e08c10_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_146540e08c10_42.context = .yes ∧ e.party check_146540e08c10_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_146540e08c10_42.action = .yes ∧ qualification check_146540e08c10_42 e = .yes :=
  review_iff check_146540e08c10_42 e
example : tests check_146540e08c10_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
