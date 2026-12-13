import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第三十七条（节选）　具备条件的，生活垃圾应当安排在夜间运输。
适用语境与履行义务
-/
def check_49cfae28f287_37 : Rule :=
  ⟨"具备条件的", "生活垃圾", "", "安排在夜间运输", .duty⟩
theorem rule_49cfae28f287_37 (e : Evidence) :
    review check_49cfae28f287_37 e = outcome check_49cfae28f287_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_49cfae28f287_37.context = .yes ∧ e.party check_49cfae28f287_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49cfae28f287_37.action = .yes ∧ qualification check_49cfae28f287_37 e = .yes :=
  review_iff check_49cfae28f287_37 e
example : tests check_49cfae28f287_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第二十条（节选）　本条例施行前购置的不符合国家标准的电动车，实行过渡期管理，过渡期为三年，自本条例施行之日起算，过渡期届满不得上道路行驶。
适用语境与禁止行为
-/
def check_f3ddab4cf500_20 : Rule :=
  ⟨"本条例施行前购置的不符合国家标准的电动车，实行过渡期管理，过渡期为三年，自本条例施行之日起算", "过渡期届满", "", "上道路行驶", .ban⟩
theorem rule_f3ddab4cf500_20 (e : Evidence) :
    review check_f3ddab4cf500_20 e = outcome check_f3ddab4cf500_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3ddab4cf500_20.context = .yes ∧ e.party check_f3ddab4cf500_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3ddab4cf500_20.action = .yes ∧ qualification check_f3ddab4cf500_20 e = .yes :=
  review_iff check_f3ddab4cf500_20 e
example : tests check_f3ddab4cf500_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第十七条（节选）　学龄前儿童等需要陪护的人员应当在具有陪护能力的成年人的陪护下乘用电梯。
适用语境与履行义务
-/
def check_c8d1b7493e21_17 : Rule :=
  ⟨"学龄前儿童等需要陪护的人员", "学龄前儿童等需要陪护的人员", "", "在具有陪护能力的成年人的陪护下乘用电梯", .duty⟩
theorem rule_c8d1b7493e21_17 (e : Evidence) :
    review check_c8d1b7493e21_17 e = outcome check_c8d1b7493e21_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8d1b7493e21_17.context = .yes ∧ e.party check_c8d1b7493e21_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8d1b7493e21_17.action = .yes ∧ qualification check_c8d1b7493e21_17 e = .yes :=
  review_iff check_c8d1b7493e21_17 e
example : tests check_c8d1b7493e21_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长治市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345d1359a1752
原文节选
第六条（节选）　公告应当载明燃放的具体时间、地点和品种。
适用语境与履行义务
-/
def check_59d2ef7b74be_6 : Rule :=
  ⟨"公告", "公告", "", "载明燃放的具体时间、地点和品种", .duty⟩
theorem rule_59d2ef7b74be_6 (e : Evidence) :
    review check_59d2ef7b74be_6 e = outcome check_59d2ef7b74be_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_59d2ef7b74be_6.context = .yes ∧ e.party check_59d2ef7b74be_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59d2ef7b74be_6.action = .yes ∧ qualification check_59d2ef7b74be_6 e = .yes :=
  review_iff check_59d2ef7b74be_6 e
example : tests check_59d2ef7b74be_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第九条（节选）　市、县（区）见义勇为主管机构应当牵头成立见义勇为评定委员会，负责本辖区内见义勇为人员的确认工作。
适用语境与履行义务
-/
def check_510a1c28f8af_9 : Rule :=
  ⟨"市、县（区）见义勇为主管机构", "市、县（区）见义勇为主管机构", "", "牵头成立见义勇为评定委员会，负责本辖区内见义勇为人员的确认工作", .duty⟩
theorem rule_510a1c28f8af_9 (e : Evidence) :
    review check_510a1c28f8af_9 e = outcome check_510a1c28f8af_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_510a1c28f8af_9.context = .yes ∧ e.party check_510a1c28f8af_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_510a1c28f8af_9.action = .yes ∧ qualification check_510a1c28f8af_9 e = .yes :=
  review_iff check_510a1c28f8af_9 e
example : tests check_510a1c28f8af_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文节选
第十一条（节选）　任何单位和个人都有保护辛安泉饮用水水源地的义务，有权对损害水源地水环境的行为进行监督、检举。
适用语境与行使权利
-/
def check_2d76088cec0c_11 : Rule :=
  ⟨"任何单位和个人都有保护辛安泉饮用水水源地的义务", "任何单位和个人都有保护辛安泉饮用水水源地的义务", "", "对损害水源地水环境的行为进行监督、检举", .right⟩
theorem rule_2d76088cec0c_11 (e : Evidence) :
    review check_2d76088cec0c_11 e = outcome check_2d76088cec0c_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d76088cec0c_11.context = .yes ∧ e.party check_2d76088cec0c_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d76088cec0c_11.action = .yes ∧ qualification check_2d76088cec0c_11 e = .yes :=
  review_iff check_2d76088cec0c_11 e
example : tests check_2d76088cec0c_11 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文节选
第十九条（节选）　报废矿井、钻井以及取水井应当实施封井回填。
适用语境与履行义务
-/
def check_2d76088cec0c_19 : Rule :=
  ⟨"报废矿井、钻井以及取水井", "报废矿井、钻井以及取水井", "", "实施封井回填", .duty⟩
theorem rule_2d76088cec0c_19 (e : Evidence) :
    review check_2d76088cec0c_19 e = outcome check_2d76088cec0c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d76088cec0c_19.context = .yes ∧ e.party check_2d76088cec0c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d76088cec0c_19.action = .yes ∧ qualification check_2d76088cec0c_19 e = .yes :=
  review_iff check_2d76088cec0c_19 e
example : tests check_2d76088cec0c_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
