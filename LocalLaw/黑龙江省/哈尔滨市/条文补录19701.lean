import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第七十五条（节选）　其中，未获得市人民代表大会通过的地方性法规案，应当提请市人民代表大会审议决定。
分句前提与独立义务核查
-/
def check_bfd4409ecff7_75 : Rule :=
  ⟨"其中，未获得市人民代表大会通过的地方性法规案，", "本分句依上下文确定的适用主体", "", "提请市人民代表大会审议决定", .duty⟩
theorem rule_bfd4409ecff7_75 (e : Evidence) :
    review check_bfd4409ecff7_75 e = outcome check_bfd4409ecff7_75.mode true ↔ e.sameEvent = true ∧
    e.applies check_bfd4409ecff7_75.context = .yes ∧ e.party check_bfd4409ecff7_75.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bfd4409ecff7_75.action = .yes ∧ qualification check_bfd4409ecff7_75 e = .yes :=
  review_iff check_bfd4409ecff7_75 e
example : tests check_bfd4409ecff7_75 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第三十一条（节选）　禁止携带物品目录，由市公安机关会同市交通运输主管部门依法制定并公告。
分句前提与独立禁止事项核查
-/
def check_8bb90a4ad258_31 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "携带物品目录", .ban⟩
theorem rule_8bb90a4ad258_31 (e : Evidence) :
    review check_8bb90a4ad258_31 e = outcome check_8bb90a4ad258_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_8bb90a4ad258_31.context = .yes ∧ e.party check_8bb90a4ad258_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8bb90a4ad258_31.action = .yes ∧ qualification check_8bb90a4ad258_31 e = .yes :=
  review_iff check_8bb90a4ad258_31 e
example : tests check_8bb90a4ad258_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第三十七条（节选）　学校应当畅通家校沟通渠道，密切与家长联系，及时向家长告知应当主动配合的事项以及学生在校期间学习生活情况，指导家长进行家庭教育。
分句前提与独立义务核查
-/
def check_a8eb9c3d8121_37 : Rule :=
  ⟨"本条适用范围与共同条件", "学校", "", "畅通家校沟通渠道", .duty⟩
theorem rule_a8eb9c3d8121_37 (e : Evidence) :
    review check_a8eb9c3d8121_37 e = outcome check_a8eb9c3d8121_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8eb9c3d8121_37.context = .yes ∧ e.party check_a8eb9c3d8121_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8eb9c3d8121_37.action = .yes ∧ qualification check_a8eb9c3d8121_37 e = .yes :=
  review_iff check_a8eb9c3d8121_37 e
example : tests check_a8eb9c3d8121_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第二十一条（节选）　房地产经纪机构与委托人签订的房地产经纪服务合同，应当加盖机构印章，并由从事该宗房地产经纪业务的一名房地产经纪人或者两名房地产经纪人协理签名。
分句前提与独立义务核查
-/
def check_149080b38a14_21 : Rule :=
  ⟨"房地产经纪机构与委托人签订的房地产经纪服务合同，", "本分句依上下文确定的适用主体", "", "加盖机构印章", .duty⟩
theorem rule_149080b38a14_21 (e : Evidence) :
    review check_149080b38a14_21 e = outcome check_149080b38a14_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_149080b38a14_21.context = .yes ∧ e.party check_149080b38a14_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_149080b38a14_21.action = .yes ∧ qualification check_149080b38a14_21 e = .yes :=
  review_iff check_149080b38a14_21 e
example : tests check_149080b38a14_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文节选
第十三条（节选）　公安机关应当在水源保护区划定禁止通行区域，设置禁行标志。
分句前提与独立义务核查
-/
def check_56d712278cb2_13 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关", "", "在水源保护区划定禁止通行区域", .duty⟩
theorem rule_56d712278cb2_13 (e : Evidence) :
    review check_56d712278cb2_13 e = outcome check_56d712278cb2_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_56d712278cb2_13.context = .yes ∧ e.party check_56d712278cb2_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56d712278cb2_13.action = .yes ∧ qualification check_56d712278cb2_13 e = .yes :=
  review_iff check_56d712278cb2_13 e
example : tests check_56d712278cb2_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
原文节选
第二十三条（节选）　禁止侵占、毁坏或者擅自移动、使用水生态监测设施设备。
分句前提与独立禁止事项核查
-/
def check_06f057ae29d9_23 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "侵占、毁坏或者擅自移动、使用水生态监测设施设备", .ban⟩
theorem rule_06f057ae29d9_23 (e : Evidence) :
    review check_06f057ae29d9_23 e = outcome check_06f057ae29d9_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_06f057ae29d9_23.context = .yes ∧ e.party check_06f057ae29d9_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06f057ae29d9_23.action = .yes ∧ qualification check_06f057ae29d9_23 e = .yes :=
  review_iff check_06f057ae29d9_23 e
example : tests check_06f057ae29d9_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
