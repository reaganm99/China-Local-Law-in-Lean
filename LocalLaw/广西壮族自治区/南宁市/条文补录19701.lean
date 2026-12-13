import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第三十二条（节选）　禁止携带物品目录由市公安机关和交通运输行政主管部门确定，并由城市轨道交通运营单位在车站内显著位置公示。
分句前提与独立禁止事项核查
-/
def check_809b243de5be_32 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "携带物品目录由市公安机关和交通运输行政主管部门确定", .ban⟩
theorem rule_809b243de5be_32 (e : Evidence) :
    review check_809b243de5be_32 e = outcome check_809b243de5be_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_809b243de5be_32.context = .yes ∧ e.party check_809b243de5be_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_809b243de5be_32.action = .yes ∧ qualification check_809b243de5be_32 e = .yes :=
  review_iff check_809b243de5be_32 e
example : tests check_809b243de5be_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第十条（节选）　各级人民政府应当创造条件，使适龄少数民族儿童依法接受义务教育，民族地区的小学、初中学生的辍学率应当控制在国家和自治区规定的指标以内。
分句前提与独立义务核查
-/
def check_e5cc2164df2d_10 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "创造条件", .duty⟩
theorem rule_e5cc2164df2d_10 (e : Evidence) :
    review check_e5cc2164df2d_10 e = outcome check_e5cc2164df2d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5cc2164df2d_10.context = .yes ∧ e.party check_e5cc2164df2d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5cc2164df2d_10.action = .yes ∧ qualification check_e5cc2164df2d_10 e = .yes :=
  review_iff check_e5cc2164df2d_10 e
example : tests check_e5cc2164df2d_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第二十六条（节选）　任何单位和个人不得将饮用水水源保护区内的土地、建（构）筑物及其他设施，出租或者转让给他人从事本条例禁止的生产经营项目和活动。
分句前提与独立禁止事项核查
-/
def check_0c6ee43ad832_26 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "将饮用水水源保护区内的土地、建（构）筑物及其他设施", .ban⟩
theorem rule_0c6ee43ad832_26 (e : Evidence) :
    review check_0c6ee43ad832_26 e = outcome check_0c6ee43ad832_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c6ee43ad832_26.context = .yes ∧ e.party check_0c6ee43ad832_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c6ee43ad832_26.action = .yes ∧ qualification check_0c6ee43ad832_26 e = .yes :=
  review_iff check_0c6ee43ad832_26 e
example : tests check_0c6ee43ad832_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
