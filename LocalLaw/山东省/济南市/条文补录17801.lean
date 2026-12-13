import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文节选
第十三条（节选）　经营者应当按照合同约定提供商品或者服务，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d69e5555fb81_13 : Rule :=
  ⟨"本条适用范围与共同条件", "经营者", "", "按照合同约定提供商品或者服务", .duty⟩
theorem rule_d69e5555fb81_13 (e : Evidence) :
    review check_d69e5555fb81_13 e = outcome check_d69e5555fb81_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d69e5555fb81_13.context = .yes ∧ e.party check_d69e5555fb81_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d69e5555fb81_13.action = .yes ∧ qualification check_d69e5555fb81_13 e = .yes :=
  review_iff check_d69e5555fb81_13 e
example : tests check_d69e5555fb81_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第五十九条（节选）　禁止向城市排水设施排放、倾倒垃圾渗滤液、泔水、粪便，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1d68ba7b3e30_59 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "向城市排水设施排放、倾倒垃圾渗滤液、泔水、粪便", .ban⟩
theorem rule_1d68ba7b3e30_59 (e : Evidence) :
    review check_1d68ba7b3e30_59 e = outcome check_1d68ba7b3e30_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d68ba7b3e30_59.context = .yes ∧ e.party check_1d68ba7b3e30_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d68ba7b3e30_59.action = .yes ∧ qualification check_1d68ba7b3e30_59 e = .yes :=
  review_iff check_1d68ba7b3e30_59 e
example : tests check_1d68ba7b3e30_59 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第三十六条（节选）　支持和鼓励合法登记的养犬协会、动物保护组织等社会团体和组织依法设立犬只收容场所，组织犬只收容、领养等活动，但不得从事犬只经营活动。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d8558067ceb3_36 : Rule :=
  ⟨"支持和鼓励合法登记的养犬协会、动物保护组织等社会团体和组织依法设立犬只收容场所，组织犬只收容、领养等活动，但", "本分句依上下文确定的适用主体", "", "从事犬只经营活动", .ban⟩
theorem rule_d8558067ceb3_36 (e : Evidence) :
    review check_d8558067ceb3_36 e = outcome check_d8558067ceb3_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8558067ceb3_36.context = .yes ∧ e.party check_d8558067ceb3_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8558067ceb3_36.action = .yes ∧ qualification check_d8558067ceb3_36 e = .yes :=
  review_iff check_d8558067ceb3_36 e
example : tests check_d8558067ceb3_36 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第二十三条（节选）　依照前款规定发现的文物属于国家所有，任何单位或者个人不得哄抢、私分、藏匿。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6c4074b13540_23 : Rule :=
  ⟨"依照前款规定发现的文物属于国家所有", "任何单位或者个人", "", "哄抢、私分、藏匿", .ban⟩
theorem rule_6c4074b13540_23 (e : Evidence) :
    review check_6c4074b13540_23 e = outcome check_6c4074b13540_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c4074b13540_23.context = .yes ∧ e.party check_6c4074b13540_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c4074b13540_23.action = .yes ∧ qualification check_6c4074b13540_23 e = .yes :=
  review_iff check_6c4074b13540_23 e
example : tests check_6c4074b13540_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第十八条（节选）　主要生产工具和设备，单位价值虽然低于上述规定的标准，但使用年限在一年以上的，也可以列为固定资产。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d3bbc6e4d1fc_18 : Rule :=
  ⟨"主要生产工具和设备，单位价值虽然低于上述规定的标准，但使用年限在一年以上的，也", "本分句依上下文确定的适用主体", "", "列为固定资产", .choice⟩
theorem rule_d3bbc6e4d1fc_18 (e : Evidence) :
    review check_d3bbc6e4d1fc_18 e = outcome check_d3bbc6e4d1fc_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3bbc6e4d1fc_18.context = .yes ∧ e.party check_d3bbc6e4d1fc_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3bbc6e4d1fc_18.action = .yes ∧ qualification check_d3bbc6e4d1fc_18 e = .yes :=
  review_iff check_d3bbc6e4d1fc_18 e
example : tests check_d3bbc6e4d1fc_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《济南市行政村档案管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d500e11405
原文节选
第十七条（节选）　行政村和村民个人所有的对国家和社会具有保存价值或者应当保密的档案，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3e43724c290b_17 : Rule :=
  ⟨"行政村和村民个人所有的对国家和社会具有保存价值或者", "本分句依上下文确定的适用主体", "", "保密的档案", .duty⟩
theorem rule_3e43724c290b_17 (e : Evidence) :
    review check_3e43724c290b_17 e = outcome check_3e43724c290b_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e43724c290b_17.context = .yes ∧ e.party check_3e43724c290b_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e43724c290b_17.action = .yes ∧ qualification check_3e43724c290b_17 e = .yes :=
  review_iff check_3e43724c290b_17 e
example : tests check_3e43724c290b_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第十二条（节选）　经认定的高新区的高新技术企业，享受国家、省和本市规定的各项优惠政策，并可以根据本企业的实际情况选择对自己最优惠的政策。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_83f3af86cb9d_12 : Rule :=
  ⟨"经认定的高新区的高新技术企业，享受国家、省和本市规定的各项优惠政策，并", "本分句依上下文确定的适用主体", "", "根据本企业的实际情况选择对自己最优惠的政策", .choice⟩
theorem rule_83f3af86cb9d_12 (e : Evidence) :
    review check_83f3af86cb9d_12 e = outcome check_83f3af86cb9d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_83f3af86cb9d_12.context = .yes ∧ e.party check_83f3af86cb9d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83f3af86cb9d_12.action = .yes ∧ qualification check_83f3af86cb9d_12 e = .yes :=
  review_iff check_83f3af86cb9d_12 e
example : tests check_83f3af86cb9d_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
