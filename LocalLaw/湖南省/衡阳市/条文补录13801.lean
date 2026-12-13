import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《衡阳市城市道路挖掘施工管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019328725d3c7fcf
原文节选
第二条（节选）　每年六月可以对部分计划进行调整。
适用语境与选择办理
-/
def check_29b665f23472_2 : Rule :=
  ⟨"每年六月", "每年六月", "", "对部分计划进行调整", .choice⟩
theorem rule_29b665f23472_2 (e : Evidence) :
    review check_29b665f23472_2 e = outcome check_29b665f23472_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_29b665f23472_2.context = .yes ∧ e.party check_29b665f23472_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29b665f23472_2.action = .yes ∧ qualification check_29b665f23472_2 e = .yes :=
  review_iff check_29b665f23472_2 e
example : tests check_29b665f23472_2 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文节选
第十六条（节选）　开展“衡阳群众”志愿服务活动时，有关部门和单位应当提供必要的便利和保障。
适用语境与履行义务
-/
def check_5c08062ae83b_16 : Rule :=
  ⟨"开展“衡阳群众”志愿服务活动时", "有关部门和单位", "", "提供必要的便利和保障", .duty⟩
theorem rule_5c08062ae83b_16 (e : Evidence) :
    review check_5c08062ae83b_16 e = outcome check_5c08062ae83b_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c08062ae83b_16.context = .yes ∧ e.party check_5c08062ae83b_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c08062ae83b_16.action = .yes ∧ qualification check_5c08062ae83b_16 e = .yes :=
  review_iff check_5c08062ae83b_16 e
example : tests check_5c08062ae83b_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衡阳市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df
原文节选
第九条（节选）　集贸市场的建设者、管理者应当设置符合卫生要求的公共厕所、垃圾站和给排水等公共卫生设施，配备保洁人员，建立健全相关卫生制度，保持良好的卫生环境。
适用语境与履行义务
-/
def check_5f325bef89f7_9 : Rule :=
  ⟨"集贸市场的建设者、管理者", "集贸市场的建设者、管理者", "", "设置符合卫生要求的公共厕所、垃圾站和给排水等公共卫生设施，配备保洁人员，建立健全相关卫生制度，保持良好的卫生环境", .duty⟩
theorem rule_5f325bef89f7_9 (e : Evidence) :
    review check_5f325bef89f7_9 e = outcome check_5f325bef89f7_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f325bef89f7_9.context = .yes ∧ e.party check_5f325bef89f7_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f325bef89f7_9.action = .yes ∧ qualification check_5f325bef89f7_9 e = .yes :=
  review_iff check_5f325bef89f7_9 e
example : tests check_5f325bef89f7_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
