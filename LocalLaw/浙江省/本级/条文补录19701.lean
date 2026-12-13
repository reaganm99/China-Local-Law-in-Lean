import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第六十九条（节选）　收集、交换、使用和保管国土空间数据应当依法采取安全处理措施，并执行保密规定，不得泄露国土空间数据，不得将国土空间数据用于履行法定职责之外的用途。
分句前提与独立义务核查
-/
def check_60cad60d0f0b_69 : Rule :=
  ⟨"收集、交换、使用和保管国土空间数据", "本分句依上下文确定的适用主体", "依法", "采取安全处理措施", .duty⟩
theorem rule_60cad60d0f0b_69 (e : Evidence) :
    review check_60cad60d0f0b_69 e = outcome check_60cad60d0f0b_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_60cad60d0f0b_69.context = .yes ∧ e.party check_60cad60d0f0b_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60cad60d0f0b_69.action = .yes ∧ qualification check_60cad60d0f0b_69 e = .yes :=
  review_iff check_60cad60d0f0b_69 e
example : tests check_60cad60d0f0b_69 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第五十二条（节选）　其中，未获得省人民代表大会通过的地方性法规案，应当提请省人民代表大会审议决定。
分句前提与独立义务核查
-/
def check_c36d7bfedabb_52 : Rule :=
  ⟨"其中，未获得省人民代表大会通过的地方性法规案，", "本分句依上下文确定的适用主体", "", "提请省人民代表大会审议决定", .duty⟩
theorem rule_c36d7bfedabb_52 (e : Evidence) :
    review check_c36d7bfedabb_52 e = outcome check_c36d7bfedabb_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_c36d7bfedabb_52.context = .yes ∧ e.party check_c36d7bfedabb_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c36d7bfedabb_52.action = .yes ∧ qualification check_c36d7bfedabb_52 e = .yes :=
  review_iff check_c36d7bfedabb_52 e
example : tests check_c36d7bfedabb_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第三十七条（节选）　市、县人民政府根据本行政区域大气污染防治的需要，可以规定限制、禁止机动车通行的类型、区域、时间和禁止高排放非道路移动机械使用的区域，并向社会公告。
分句前提与独立选择许可核查
-/
def check_54f0da2e9810_37 : Rule :=
  ⟨"市、县人民政府根据本行政区域大气污染防治的需要，", "本分句依上下文确定的适用主体", "", "规定限制、禁止机动车通行的类型、区域、时间和禁止高排放非道路移动机械使用的区域", .choice⟩
theorem rule_54f0da2e9810_37 (e : Evidence) :
    review check_54f0da2e9810_37 e = outcome check_54f0da2e9810_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_54f0da2e9810_37.context = .yes ∧ e.party check_54f0da2e9810_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54f0da2e9810_37.action = .yes ∧ qualification check_54f0da2e9810_37 e = .yes :=
  review_iff check_54f0da2e9810_37 e
example : tests check_54f0da2e9810_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183e4b755cb2a5d
原文节选
第十四条（节选）　参加基本医疗保险的长三角区域社会保障卡持卡人，按照国家有关规定，可以持社会保障卡在本省以外的异地联网医药机构就医购药，发生的医药费用可以直接结算。
分句前提与独立选择许可核查
-/
def check_5b730631ccdc_14 : Rule :=
  ⟨"参加基本医疗保险的长三角区域社会保障卡持卡人，按照国家有关规定，", "本分句依上下文确定的适用主体", "", "持社会保障卡在本省以外的异地联网医药机构就医购药", .choice⟩
theorem rule_5b730631ccdc_14 (e : Evidence) :
    review check_5b730631ccdc_14 e = outcome check_5b730631ccdc_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b730631ccdc_14.context = .yes ∧ e.party check_5b730631ccdc_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b730631ccdc_14.action = .yes ∧ qualification check_5b730631ccdc_14 e = .yes :=
  review_iff check_5b730631ccdc_14 e
example : tests check_5b730631ccdc_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第十九条（节选）　不可移动文物、历史建筑的管理人或者使用人，应当按照消防技术标准或者防火安全保障方案，建立健全消防安全管理制度，设置禁止烟火的标志，严格用火管理，落实电气防火措施，消除火灾隐患。
分句前提与独立义务核查
-/
def check_3c86310b273e_19 : Rule :=
  ⟨"不可移动文物、历史建筑的管理人或者使用人，", "本分句依上下文确定的适用主体", "", "按照消防技术标准或者防火安全保障方案", .duty⟩
theorem rule_3c86310b273e_19 (e : Evidence) :
    review check_3c86310b273e_19 e = outcome check_3c86310b273e_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c86310b273e_19.context = .yes ∧ e.party check_3c86310b273e_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c86310b273e_19.action = .yes ∧ qualification check_3c86310b273e_19 e = .yes :=
  review_iff check_3c86310b273e_19 e
example : tests check_3c86310b273e_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第二十八条（节选）　公众聚集场所应当确定消防安全管理人和消防安全疏散引导员，开展防火巡查，确保安全出口和疏散通道畅通；
分句前提与独立义务核查
-/
def check_3c86310b273e_28 : Rule :=
  ⟨"本条适用范围与共同条件", "公众聚集场所", "", "确定消防安全管理人和消防安全疏散引导员", .duty⟩
theorem rule_3c86310b273e_28 (e : Evidence) :
    review check_3c86310b273e_28 e = outcome check_3c86310b273e_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c86310b273e_28.context = .yes ∧ e.party check_3c86310b273e_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c86310b273e_28.action = .yes ∧ qualification check_3c86310b273e_28 e = .yes :=
  review_iff check_3c86310b273e_28 e
example : tests check_3c86310b273e_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第六条（节选）　物业管理区域内业主人数较少且经全体业主一致同意，可以不成立业主大会，由业主共同履行业主大会、业主委员会职责。
分句前提与独立选择许可核查
-/
def check_5c9164b4ade8_6 : Rule :=
  ⟨"物业管理区域内业主人数较少且经全体业主一致同意，", "本分句依上下文确定的适用主体", "", "不成立业主大会", .choice⟩
theorem rule_5c9164b4ade8_6 (e : Evidence) :
    review check_5c9164b4ade8_6 e = outcome check_5c9164b4ade8_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c9164b4ade8_6.context = .yes ∧ e.party check_5c9164b4ade8_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c9164b4ade8_6.action = .yes ∧ qualification check_5c9164b4ade8_6 e = .yes :=
  review_iff check_5c9164b4ade8_6 e
example : tests check_5c9164b4ade8_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第三十六条（节选）　对被责令接受社区戒毒或者社区康复的人员，公安机关应当出具责令社区戒毒或者社区康复决定书，送达本人及其家属，并通知社区戒毒或者社区康复执行地乡镇人民政府、街道办事处。
分句前提与独立义务核查
-/
def check_45cded9256a2_36 : Rule :=
  ⟨"对被责令接受社区戒毒或者社区康复的人员", "公安机关", "", "出具责令社区戒毒或者社区康复决定书", .duty⟩
theorem rule_45cded9256a2_36 (e : Evidence) :
    review check_45cded9256a2_36 e = outcome check_45cded9256a2_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_45cded9256a2_36.context = .yes ∧ e.party check_45cded9256a2_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45cded9256a2_36.action = .yes ∧ qualification check_45cded9256a2_36 e = .yes :=
  review_iff check_45cded9256a2_36 e
example : tests check_45cded9256a2_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
