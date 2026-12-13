import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第五十九条（节选）　市人民政府规章有《中华人民共和国立法法》第一百零七条所列情形之一的，市人民代表大会常务委员会有权撤销。
适用语境与行使权利
-/
def check_5839faa4836e_59 : Rule :=
  ⟨"市人民政府规章有《中华人民共和国立法法》第一百零七条所列情形之一的", "市人民代表大会常务委员会", "", "撤销", .right⟩
theorem rule_5839faa4836e_59 (e : Evidence) :
    review check_5839faa4836e_59 e = outcome check_5839faa4836e_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_5839faa4836e_59.context = .yes ∧ e.party check_5839faa4836e_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5839faa4836e_59.action = .yes ∧ qualification check_5839faa4836e_59 e = .yes :=
  review_iff check_5839faa4836e_59 e
example : tests check_5839faa4836e_59 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第六条（节选）　市、县（区）人民政府应当对在城市市容和环境卫生工作中成绩显著的单位和个人给予表彰和奖励。
适用语境与履行义务
-/
def check_c9df224107f8_6 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "对在城市市容和环境卫生工作中成绩显著的单位和个人给予表彰和奖励", .duty⟩
theorem rule_c9df224107f8_6 (e : Evidence) :
    review check_c9df224107f8_6 e = outcome check_c9df224107f8_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9df224107f8_6.context = .yes ∧ e.party check_c9df224107f8_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9df224107f8_6.action = .yes ∧ qualification check_c9df224107f8_6 e = .yes :=
  review_iff check_c9df224107f8_6 e
example : tests check_c9df224107f8_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鹤壁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183830e3ee9024a
原文节选
第八条（节选）　电动自行车登记代办点应当协助电动自行车所有权人完成注册登记申请、安装号牌。
适用语境与履行义务
-/
def check_9360361b7127_8 : Rule :=
  ⟨"电动自行车登记代办点", "电动自行车登记代办点", "", "协助电动自行车所有权人完成注册登记申请、安装号牌", .duty⟩
theorem rule_9360361b7127_8 (e : Evidence) :
    review check_9360361b7127_8 e = outcome check_9360361b7127_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_9360361b7127_8.context = .yes ∧ e.party check_9360361b7127_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9360361b7127_8.action = .yes ∧ qualification check_9360361b7127_8 e = .yes :=
  review_iff check_9360361b7127_8 e
example : tests check_9360361b7127_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
