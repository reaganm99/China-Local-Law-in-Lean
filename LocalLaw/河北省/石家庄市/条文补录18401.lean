import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第三十三条（节选）　专用停车场的权属单位或者管理单位应当履行主体责任，
首项明确行为的履行义务
-/
def check_b966712276a8_33 : Rule :=
  ⟨"本条适用范围与共同条件", "专用停车场的权属单位或者管理单位", "", "履行主体责任", .duty⟩
theorem rule_b966712276a8_33 (e : Evidence) :
    review check_b966712276a8_33 e = outcome check_b966712276a8_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_b966712276a8_33.context = .yes ∧ e.party check_b966712276a8_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b966712276a8_33.action = .yes ∧ qualification check_b966712276a8_33 e = .yes :=
  review_iff check_b966712276a8_33 e
example : tests check_b966712276a8_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第三十二条（节选）　市人大法制委员会根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，
首项明确行为的履行义务
-/
def check_9c707c404940_32 : Rule :=
  ⟨"市人大法制委员会根据各代表团和有关专门委员会的审议意见，对法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿", "对重要的不同意见", "", "在审议结果报告中予以说明", .duty⟩
theorem rule_9c707c404940_32 (e : Evidence) :
    review check_9c707c404940_32 e = outcome check_9c707c404940_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_9c707c404940_32.context = .yes ∧ e.party check_9c707c404940_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9c707c404940_32.action = .yes ∧ qualification check_9c707c404940_32 e = .yes :=
  review_iff check_9c707c404940_32 e
example : tests check_9c707c404940_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第十九条（节选）　公安机关应当安排专门警力配合城市管理综合行政执法部门开展执法活动，
首项明确行为的履行义务
-/
def check_9a37abb5fb9a_19 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关", "", "安排专门警力配合城市管理综合行政执法部门开展执法活动", .duty⟩
theorem rule_9a37abb5fb9a_19 (e : Evidence) :
    review check_9a37abb5fb9a_19 e = outcome check_9a37abb5fb9a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a37abb5fb9a_19.context = .yes ∧ e.party check_9a37abb5fb9a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a37abb5fb9a_19.action = .yes ∧ qualification check_9a37abb5fb9a_19 e = .yes :=
  review_iff check_9a37abb5fb9a_19 e
example : tests check_9a37abb5fb9a_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第五十一条（节选）　石油、化工以及其他生产和使用有机溶剂的单位，应当采取措施对管道、设备进行定期检测及日常维护、维修，
首项明确行为的履行义务
-/
def check_685506ab50f3_51 : Rule :=
  ⟨"石油、化工以及其他生产和使用有机溶剂的单位，", "本分句依上下文确定的适用主体", "", "采取措施对管道、设备进行定期检测及日常维护、维修", .duty⟩
theorem rule_685506ab50f3_51 (e : Evidence) :
    review check_685506ab50f3_51 e = outcome check_685506ab50f3_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_685506ab50f3_51.context = .yes ∧ e.party check_685506ab50f3_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_685506ab50f3_51.action = .yes ∧ qualification check_685506ab50f3_51 e = .yes :=
  review_iff check_685506ab50f3_51 e
example : tests check_685506ab50f3_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第三十四条（节选）　正定县人民政府应当根据古城保护需要和古城特色，
首项明确行为的履行义务
-/
def check_705e708effef_34 : Rule :=
  ⟨"本条适用范围与共同条件", "正定县人民政府", "", "根据古城保护需要和古城特色", .duty⟩
theorem rule_705e708effef_34 (e : Evidence) :
    review check_705e708effef_34 e = outcome check_705e708effef_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_705e708effef_34.context = .yes ∧ e.party check_705e708effef_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_705e708effef_34.action = .yes ∧ qualification check_705e708effef_34 e = .yes :=
  review_iff check_705e708effef_34 e
example : tests check_705e708effef_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第二十条（节选）　滹沱河生态修复与保护应当坚持自然修复与人工修复相结合，
首项明确行为的履行义务
-/
def check_63307f983d56_20 : Rule :=
  ⟨"本条适用范围与共同条件", "滹沱河生态修复与保护", "", "坚持自然修复与人工修复相结合", .duty⟩
theorem rule_63307f983d56_20 (e : Evidence) :
    review check_63307f983d56_20 e = outcome check_63307f983d56_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_63307f983d56_20.context = .yes ∧ e.party check_63307f983d56_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63307f983d56_20.action = .yes ∧ qualification check_63307f983d56_20 e = .yes :=
  review_iff check_63307f983d56_20 e
example : tests check_63307f983d56_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第二十六条（节选）　市、沿河县（市、区）人民政府明确的管理单位应当在滹沱河管理范围内设置规范的标志、标牌，
首项明确行为的履行义务
-/
def check_63307f983d56_26 : Rule :=
  ⟨"本条适用范围与共同条件", "市、沿河县（市、区）人民政府明确的管理单位", "", "在滹沱河管理范围内设置规范的标志、标牌", .duty⟩
theorem rule_63307f983d56_26 (e : Evidence) :
    review check_63307f983d56_26 e = outcome check_63307f983d56_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_63307f983d56_26.context = .yes ∧ e.party check_63307f983d56_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63307f983d56_26.action = .yes ∧ qualification check_63307f983d56_26 e = .yes :=
  review_iff check_63307f983d56_26 e
example : tests check_63307f983d56_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
