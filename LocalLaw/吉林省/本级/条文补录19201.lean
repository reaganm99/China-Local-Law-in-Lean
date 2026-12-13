import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
原文节选
第四条（节选）　公民有学习和使用国家通用语言文字的权利。
明文权利的行使记录
-/
def check_df63dd0f45c9_4 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "学习和使用国家通用语言文字", .right⟩
theorem rule_df63dd0f45c9_4 (e : Evidence) :
    review check_df63dd0f45c9_4 e = outcome check_df63dd0f45c9_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_df63dd0f45c9_4.context = .yes ∧ e.party check_df63dd0f45c9_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df63dd0f45c9_4.action = .yes ∧ qualification check_df63dd0f45c9_4 e = .yes :=
  review_iff check_df63dd0f45c9_4 e
example : tests check_df63dd0f45c9_4 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文节选
第二十一条（节选）　任何单位和个人，都有保护广播电视设施安全的义务；
明文义务的履行记录
-/
def check_68763c07e918_21 : Rule :=
  ⟨"任何单位和个人，", "本分句依上下文确定的适用主体", "", "保护广播电视设施安全", .duty⟩
theorem rule_68763c07e918_21 (e : Evidence) :
    review check_68763c07e918_21 e = outcome check_68763c07e918_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_68763c07e918_21.context = .yes ∧ e.party check_68763c07e918_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68763c07e918_21.action = .yes ∧ qualification check_68763c07e918_21 e = .yes :=
  review_iff check_68763c07e918_21 e
example : tests check_68763c07e918_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第八条（节选）　任何单位和个人都有举报、投诉和制止危害公共消防安全行为的权利，
明文权利的行使记录
-/
def check_25a3e998ed82_8 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "举报、投诉和制止危害公共消防安全行为", .right⟩
theorem rule_25a3e998ed82_8 (e : Evidence) :
    review check_25a3e998ed82_8 e = outcome check_25a3e998ed82_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a3e998ed82_8.context = .yes ∧ e.party check_25a3e998ed82_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a3e998ed82_8.action = .yes ∧ qualification check_25a3e998ed82_8 e = .yes :=
  review_iff check_25a3e998ed82_8 e
example : tests check_25a3e998ed82_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第五条（节选）　任何单位和个人都有参加防汛抗洪的义务。
明文义务的履行记录
-/
def check_b7f3355d82a7_5 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "参加防汛抗洪", .duty⟩
theorem rule_b7f3355d82a7_5 (e : Evidence) :
    review check_b7f3355d82a7_5 e = outcome check_b7f3355d82a7_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7f3355d82a7_5.context = .yes ∧ e.party check_b7f3355d82a7_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7f3355d82a7_5.action = .yes ∧ qualification check_b7f3355d82a7_5 e = .yes :=
  review_iff check_b7f3355d82a7_5 e
example : tests check_b7f3355d82a7_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
