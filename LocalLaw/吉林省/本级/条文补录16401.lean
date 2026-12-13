import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第四十五条（节选）　公证协会可以受司法行政部门的委托，对公证机构和公证员的违法行为进行调查、核实，并向司法行政部门提出是否给予行政处罚的建议。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_250f28f7f8c9_45 : Rule :=
  ⟨"本条适用范围与共同条件", "公证协会", "", "受司法行政部门的委托，对公证机构和公证员的违法行为进行调查、核实，并向司法行政部门提出是否给予行政处罚的建议", .choice⟩
theorem rule_250f28f7f8c9_45 (e : Evidence) :
    review check_250f28f7f8c9_45 e = outcome check_250f28f7f8c9_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_250f28f7f8c9_45.context = .yes ∧ e.party check_250f28f7f8c9_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_250f28f7f8c9_45.action = .yes ∧ qualification check_250f28f7f8c9_45 e = .yes :=
  review_iff check_250f28f7f8c9_45 e
example : tests check_250f28f7f8c9_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第十三条（节选）　在生态保护红线区域、永久基本农田集中区域和其他需要特别保护的区域内，禁止建设危险废物贮存、利用、处置的设施、场所。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d09ea93f6dae_13 : Rule :=
  ⟨"在生态保护红线区域、永久基本农田集中区域和其他需要特别保护的区域内，", "本分句依上下文确定的适用主体", "", "建设危险废物贮存、利用、处置的设施、场所", .ban⟩
theorem rule_d09ea93f6dae_13 (e : Evidence) :
    review check_d09ea93f6dae_13 e = outcome check_d09ea93f6dae_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d09ea93f6dae_13.context = .yes ∧ e.party check_d09ea93f6dae_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d09ea93f6dae_13.action = .yes ∧ qualification check_d09ea93f6dae_13 e = .yes :=
  review_iff check_d09ea93f6dae_13 e
example : tests check_d09ea93f6dae_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第二十条（节选）　禁止省外不可再生利用的危险废物转入本省行政区域内焚烧、填埋处置。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d09ea93f6dae_20 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "省外不可再生利用的危险废物转入本省行政区域内焚烧、填埋处置", .ban⟩
theorem rule_d09ea93f6dae_20 (e : Evidence) :
    review check_d09ea93f6dae_20 e = outcome check_d09ea93f6dae_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d09ea93f6dae_20.context = .yes ∧ e.party check_d09ea93f6dae_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d09ea93f6dae_20.action = .yes ∧ qualification check_d09ea93f6dae_20 e = .yes :=
  review_iff check_d09ea93f6dae_20 e
example : tests check_d09ea93f6dae_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第十二条（节选）　未划定为历史文化街区，但能够真实体现某一特定历史时期传统风貌和民族、地方特色，具有重要历史文化价值，具备一定规模物质载体的老街巷、老社区、老广场、老厂（场）区、老校园、老公园、老车站、历史景观、历史河（驿）道、铁路廊道等区域，可以按照国家和省有关规定划定为历史地段。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cb72b751a051_12 : Rule :=
  ⟨"未划定为历史文化街区，但能够真实体现某一特定历史时期传统风貌和民族、地方特色，具有重要历史文化价值，具备一定规模物质载体的老街巷、老社区、老广场、老厂（场）区、老校园、老公园、老车站、历史景观、历史河（驿）道、铁路廊道等区域，", "本分句依上下文确定的适用主体", "", "按照国家和省有关规定划定为历史地段", .choice⟩
theorem rule_cb72b751a051_12 (e : Evidence) :
    review check_cb72b751a051_12 e = outcome check_cb72b751a051_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb72b751a051_12.context = .yes ∧ e.party check_cb72b751a051_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb72b751a051_12.action = .yes ∧ qualification check_cb72b751a051_12 e = .yes :=
  review_iff check_cb72b751a051_12 e
example : tests check_cb72b751a051_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第四十一条（节选）　历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑所在地城市、县人民政府在符合保护要求前提下，可以依托历史文化资源发展特色产业，培育地方特色文旅标识和文化品牌，打造沉浸式冰雪、非遗体验等新型消费业态，推广吉林老字号品牌消费，发展文旅融合项目，实现历史文化传承与经济社会发展的良性互动。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cb72b751a051_41 : Rule :=
  ⟨"历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑所在地城市、县人民政府在符合保护要求前提下，", "本分句依上下文确定的适用主体", "", "依托历史文化资源发展特色产业，培育地方特色文旅标识和文化品牌，打造沉浸式冰雪、非遗体验等新型消费业态，推广吉林老字号品牌消费，发展文旅融合项目，实现历史文化传承与经济社会发展的良性互动", .choice⟩
theorem rule_cb72b751a051_41 (e : Evidence) :
    review check_cb72b751a051_41 e = outcome check_cb72b751a051_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb72b751a051_41.context = .yes ∧ e.party check_cb72b751a051_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb72b751a051_41.action = .yes ∧ qualification check_cb72b751a051_41 e = .yes :=
  review_iff check_cb72b751a051_41 e
example : tests check_cb72b751a051_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第四条（节选）　土地监察工作应当坚持依法、公正、公开和处罚与教育相结合的原则。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f912aa76fab2_4 : Rule :=
  ⟨"本条适用范围与共同条件", "土地监察工作", "", "坚持依法、公正、公开和处罚与教育相结合的原则", .duty⟩
theorem rule_f912aa76fab2_4 (e : Evidence) :
    review check_f912aa76fab2_4 e = outcome check_f912aa76fab2_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_f912aa76fab2_4.context = .yes ∧ e.party check_f912aa76fab2_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f912aa76fab2_4.action = .yes ∧ qualification check_f912aa76fab2_4 e = .yes :=
  review_iff check_f912aa76fab2_4 e
example : tests check_f912aa76fab2_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第五十二条（节选）　未取得出租汽车运营许可的车辆不得安装、使用出租汽车标志顶灯等出租汽车标志、标识。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4f7b9d5e80c3_52 : Rule :=
  ⟨"未取得出租汽车运营许可的车辆", "本分句依上下文确定的适用主体", "", "安装、使用出租汽车标志顶灯等出租汽车标志、标识", .ban⟩
theorem rule_4f7b9d5e80c3_52 (e : Evidence) :
    review check_4f7b9d5e80c3_52 e = outcome check_4f7b9d5e80c3_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f7b9d5e80c3_52.context = .yes ∧ e.party check_4f7b9d5e80c3_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f7b9d5e80c3_52.action = .yes ∧ qualification check_4f7b9d5e80c3_52 e = .yes :=
  review_iff check_4f7b9d5e80c3_52 e
example : tests check_4f7b9d5e80c3_52 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第三十三条（节选）　法律服务机构、资产评估机构等中立第三方可以根据当事人的委托，在不动产纠纷、土地纠纷、商事纠纷、侵权纠纷、知识产权纠纷等领域，依法为当事人提供专业的咨询服务。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7e9aa5386f95_33 : Rule :=
  ⟨"法律服务机构、资产评估机构等中立第三方", "本分句依上下文确定的适用主体", "", "根据当事人的委托，在不动产纠纷、土地纠纷、商事纠纷、侵权纠纷、知识产权纠纷等领域，依法为当事人提供专业的咨询服务", .choice⟩
theorem rule_7e9aa5386f95_33 (e : Evidence) :
    review check_7e9aa5386f95_33 e = outcome check_7e9aa5386f95_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e9aa5386f95_33.context = .yes ∧ e.party check_7e9aa5386f95_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e9aa5386f95_33.action = .yes ∧ qualification check_7e9aa5386f95_33 e = .yes :=
  review_iff check_7e9aa5386f95_33 e
example : tests check_7e9aa5386f95_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第四十一条（节选）　上级人民政府认为有必要时，可以对下级人民政府已调查或者处理的矿山事故直接组织调查，并做出事故处理决定。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6661b50fcd3a_41 : Rule :=
  ⟨"上级人民政府认为有必要时，", "本分句依上下文确定的适用主体", "", "对下级人民政府已调查或者处理的矿山事故直接组织调查，并做出事故处理决定", .choice⟩
theorem rule_6661b50fcd3a_41 (e : Evidence) :
    review check_6661b50fcd3a_41 e = outcome check_6661b50fcd3a_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_6661b50fcd3a_41.context = .yes ∧ e.party check_6661b50fcd3a_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6661b50fcd3a_41.action = .yes ∧ qualification check_6661b50fcd3a_41 e = .yes :=
  review_iff check_6661b50fcd3a_41 e
example : tests check_6661b50fcd3a_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第二十二条（节选）　任何组织和个人不得假借慈善的名义推销产品，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5fa4f7e55716_22 : Rule :=
  ⟨"本条适用范围与共同条件", "任何组织和个人", "", "假借慈善的名义推销产品", .ban⟩
theorem rule_5fa4f7e55716_22 (e : Evidence) :
    review check_5fa4f7e55716_22 e = outcome check_5fa4f7e55716_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fa4f7e55716_22.context = .yes ∧ e.party check_5fa4f7e55716_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fa4f7e55716_22.action = .yes ∧ qualification check_5fa4f7e55716_22 e = .yes :=
  review_iff check_5fa4f7e55716_22 e
example : tests check_5fa4f7e55716_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第三十一条（节选）　在管制区域内使用无线电发射设备和辐射无线电波设备的单位和个人，应当遵守管制规定，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f7d5f7ad694b_31 : Rule :=
  ⟨"在管制区域内使用无线电发射设备和辐射无线电波设备的单位和个人，", "本分句依上下文确定的适用主体", "", "遵守管制规定", .duty⟩
theorem rule_f7d5f7ad694b_31 (e : Evidence) :
    review check_f7d5f7ad694b_31 e = outcome check_f7d5f7ad694b_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7d5f7ad694b_31.context = .yes ∧ e.party check_f7d5f7ad694b_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7d5f7ad694b_31.action = .yes ∧ qualification check_f7d5f7ad694b_31 e = .yes :=
  review_iff check_f7d5f7ad694b_31 e
example : tests check_f7d5f7ad694b_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第十二条（节选）　未成年人的父母或者其他监护人应当依法履行对未成年人的监护职责和抚养义务，学习家庭教育知识，接受家庭教育指导，创造良好、和睦、文明的家庭环境。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b606c4ec4455_12 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "依法履行对未成年人的监护职责和抚养义务，学习家庭教育知识，接受家庭教育指导，创造良好、和睦、文明的家庭环境", .duty⟩
theorem rule_b606c4ec4455_12 (e : Evidence) :
    review check_b606c4ec4455_12 e = outcome check_b606c4ec4455_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_b606c4ec4455_12.context = .yes ∧ e.party check_b606c4ec4455_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b606c4ec4455_12.action = .yes ∧ qualification check_b606c4ec4455_12 e = .yes :=
  review_iff check_b606c4ec4455_12 e
example : tests check_b606c4ec4455_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第二十一条（节选）　禁止擅自开拆产品包装调换林业植物及其产品，或者擅自改变林业植物及其产品规定的用途。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_49e360636412_21 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "擅自开拆产品包装调换林业植物及其产品，或者擅自改变林业植物及其产品规定的用途", .ban⟩
theorem rule_49e360636412_21 (e : Evidence) :
    review check_49e360636412_21 e = outcome check_49e360636412_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_49e360636412_21.context = .yes ∧ e.party check_49e360636412_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49e360636412_21.action = .yes ∧ qualification check_49e360636412_21 e = .yes :=
  review_iff check_49e360636412_21 e
example : tests check_49e360636412_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第五十七条（节选）　尚不构成犯罪的，除依照本条例规定追究法律责任外，县级以上人民政府林业主管部门应当责令责任单位或者责任人恢复火烧迹地森林植被。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_016e878c4211_57 : Rule :=
  ⟨"尚不构成犯罪的，除依照本条例规定追究法律责任外", "县级以上人民政府林业主管部门", "", "责令责任单位或者责任人恢复火烧迹地森林植被", .duty⟩
theorem rule_016e878c4211_57 (e : Evidence) :
    review check_016e878c4211_57 e = outcome check_016e878c4211_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_016e878c4211_57.context = .yes ∧ e.party check_016e878c4211_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_016e878c4211_57.action = .yes ∧ qualification check_016e878c4211_57 e = .yes :=
  review_iff check_016e878c4211_57 e
example : tests check_016e878c4211_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第十九条（节选）　禁止任何单位和个人在医疗保健机构中，进行母乳代用品的宣传和推销活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ef929c25537b_19 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人在医疗保健机构中，进行母乳代用品的宣传和推销活动", .ban⟩
theorem rule_ef929c25537b_19 (e : Evidence) :
    review check_ef929c25537b_19 e = outcome check_ef929c25537b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef929c25537b_19.context = .yes ∧ e.party check_ef929c25537b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef929c25537b_19.action = .yes ∧ qualification check_ef929c25537b_19 e = .yes :=
  review_iff check_ef929c25537b_19 e
example : tests check_ef929c25537b_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文节选
第十八条（节选）　禁止任何组织和个人向社会传播虚假气象信息，或者在传播时对气象主管机构所属气象台站提供的气象信息进行取舍、更改。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9f629c603d43_18 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何组织和个人向社会传播虚假气象信息，或者在传播时对气象主管机构所属气象台站提供的气象信息进行取舍、更改", .ban⟩
theorem rule_9f629c603d43_18 (e : Evidence) :
    review check_9f629c603d43_18 e = outcome check_9f629c603d43_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f629c603d43_18.context = .yes ∧ e.party check_9f629c603d43_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f629c603d43_18.action = .yes ∧ qualification check_9f629c603d43_18 e = .yes :=
  review_iff check_9f629c603d43_18 e
example : tests check_9f629c603d43_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第十四条（节选）　在刑事诉讼中，因经济困难没有委托辩护人、代理人的公民，本人及其法定代理人或者近亲属可以向法律援助机构申请法律援助。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b04da6b8ebff_14 : Rule :=
  ⟨"在刑事诉讼中，因经济困难没有委托辩护人、代理人的公民，本人及其法定代理人或者近亲属", "本分句依上下文确定的适用主体", "", "向法律援助机构申请法律援助", .choice⟩
theorem rule_b04da6b8ebff_14 (e : Evidence) :
    review check_b04da6b8ebff_14 e = outcome check_b04da6b8ebff_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_b04da6b8ebff_14.context = .yes ∧ e.party check_b04da6b8ebff_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b04da6b8ebff_14.action = .yes ∧ qualification check_b04da6b8ebff_14 e = .yes :=
  review_iff check_b04da6b8ebff_14 e
example : tests check_b04da6b8ebff_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第二十九条（节选）　经营者以消费者购买商品为条件，以奖励、赠与等促销形式向消费者提供商品的，不免除经营者对该奖品、赠品应当承担的修理、更换、重作、退货、补足商品数量、赔偿损失以及其他责任。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e9cd50e8c94a_29 : Rule :=
  ⟨"经营者以消费者购买商品为条件，以奖励、赠与等促销形式向消费者提供商品的，不免除经营者对该奖品、赠品", "本分句依上下文确定的适用主体", "", "承担的修理、更换、重作、退货、补足商品数量、赔偿损失以及其他责任", .duty⟩
theorem rule_e9cd50e8c94a_29 (e : Evidence) :
    review check_e9cd50e8c94a_29 e = outcome check_e9cd50e8c94a_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9cd50e8c94a_29.context = .yes ∧ e.party check_e9cd50e8c94a_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9cd50e8c94a_29.action = .yes ∧ qualification check_e9cd50e8c94a_29 e = .yes :=
  review_iff check_e9cd50e8c94a_29 e
example : tests check_e9cd50e8c94a_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第六十七条（节选）　经营者有本条例第六十三条至第六十六条规定情形的，除依照法律、法规规定予以处罚外，处罚机关应当将违法经营者的行政处罚信息记入信用档案，并向社会公布。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e9cd50e8c94a_67 : Rule :=
  ⟨"经营者有本条例第六十三条至第六十六条规定情形的，除依照法律、法规规定予以处罚外", "处罚机关", "", "将违法经营者的行政处罚信息记入信用档案，并向社会公布", .duty⟩
theorem rule_e9cd50e8c94a_67 (e : Evidence) :
    review check_e9cd50e8c94a_67 e = outcome check_e9cd50e8c94a_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9cd50e8c94a_67.context = .yes ∧ e.party check_e9cd50e8c94a_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9cd50e8c94a_67.action = .yes ∧ qualification check_e9cd50e8c94a_67 e = .yes :=
  review_iff check_e9cd50e8c94a_67 e
example : tests check_e9cd50e8c94a_67 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第六十九条（节选）　有固定生产经营场所且具有一定规模的个体工商户，应当参照本条例第十二条、第十三条的规定，履行消防安全职责，并承担相应的法律责任。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_25a3e998ed82_69 : Rule :=
  ⟨"有固定生产经营场所且具有一定规模的个体工商户，", "本分句依上下文确定的适用主体", "", "参照本条例第十二条、第十三条的规定，履行消防安全职责，并承担相应的法律责任", .duty⟩
theorem rule_25a3e998ed82_69 (e : Evidence) :
    review check_25a3e998ed82_69 e = outcome check_25a3e998ed82_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a3e998ed82_69.context = .yes ∧ e.party check_25a3e998ed82_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a3e998ed82_69.action = .yes ∧ qualification check_25a3e998ed82_69 e = .yes :=
  review_iff check_25a3e998ed82_69 e
example : tests check_25a3e998ed82_69 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第二十条（节选）　在渔港内应当服从渔政渔港监督管理机构对水上交通安全秩序的统一管理。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cd30c5ab4628_20 : Rule :=
  ⟨"在渔港内", "本分句依上下文确定的适用主体", "", "服从渔政渔港监督管理机构对水上交通安全秩序的统一管理", .duty⟩
theorem rule_cd30c5ab4628_20 (e : Evidence) :
    review check_cd30c5ab4628_20 e = outcome check_cd30c5ab4628_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd30c5ab4628_20.context = .yes ∧ e.party check_cd30c5ab4628_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd30c5ab4628_20.action = .yes ∧ qualification check_cd30c5ab4628_20 e = .yes :=
  review_iff check_cd30c5ab4628_20 e
example : tests check_cd30c5ab4628_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第四十四条（节选）　禁止将不符合农用标准和环境标准的固体废物、废水施入农田。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e8d0998cc9fc_44 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "将不符合农用标准和环境标准的固体废物、废水施入农田", .ban⟩
theorem rule_e8d0998cc9fc_44 (e : Evidence) :
    review check_e8d0998cc9fc_44 e = outcome check_e8d0998cc9fc_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8d0998cc9fc_44.context = .yes ∧ e.party check_e8d0998cc9fc_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8d0998cc9fc_44.action = .yes ∧ qualification check_e8d0998cc9fc_44 e = .yes :=
  review_iff check_e8d0998cc9fc_44 e
example : tests check_e8d0998cc9fc_44 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第六十条（节选）　生态环境主管部门及其他负有生态环境保护监督管理职责的部门，应当依法与公安机关、人民检察院、人民法院建立行政执法与刑事司法衔接机制。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e8d0998cc9fc_60 : Rule :=
  ⟨"生态环境主管部门及其他负有生态环境保护监督管理职责的部门，", "本分句依上下文确定的适用主体", "", "依法与公安机关、人民检察院、人民法院建立行政执法与刑事司法衔接机制", .duty⟩
theorem rule_e8d0998cc9fc_60 (e : Evidence) :
    review check_e8d0998cc9fc_60 e = outcome check_e8d0998cc9fc_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8d0998cc9fc_60.context = .yes ∧ e.party check_e8d0998cc9fc_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8d0998cc9fc_60.action = .yes ∧ qualification check_e8d0998cc9fc_60 e = .yes :=
  review_iff check_e8d0998cc9fc_60 e
example : tests check_e8d0998cc9fc_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第十八条（节选）　禁止移动、损坏电力线路上的电气设备，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d70b7ebaa6e2_18 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "移动、损坏电力线路上的电气设备", .ban⟩
theorem rule_d70b7ebaa6e2_18 (e : Evidence) :
    review check_d70b7ebaa6e2_18 e = outcome check_d70b7ebaa6e2_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_d70b7ebaa6e2_18.context = .yes ∧ e.party check_d70b7ebaa6e2_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d70b7ebaa6e2_18.action = .yes ∧ qualification check_d70b7ebaa6e2_18 e = .yes :=
  review_iff check_d70b7ebaa6e2_18 e
example : tests check_d70b7ebaa6e2_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第二十八条（节选）　在城市以外采伐森林、林木（农村居民采伐自留地和房前屋后个人所有的零星树木除外），必须严格遵守森林法律、法规规定，依法申请办理林木采伐许可证，并按许可证规定进行采伐。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7d0bac280339_28 : Rule :=
  ⟨"在城市以外采伐森林、林木（农村居民采伐自留地和房前屋后个人所有的零星树木除外），", "本分句依上下文确定的适用主体", "", "严格遵守森林法律、法规规定，依法申请办理林木采伐许可证，并按许可证规定进行采伐", .duty⟩
theorem rule_7d0bac280339_28 (e : Evidence) :
    review check_7d0bac280339_28 e = outcome check_7d0bac280339_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d0bac280339_28.context = .yes ∧ e.party check_7d0bac280339_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d0bac280339_28.action = .yes ∧ qualification check_7d0bac280339_28 e = .yes :=
  review_iff check_7d0bac280339_28 e
example : tests check_7d0bac280339_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第三十条（节选）　城市和农村的古树名木，分别由林业和草原、城市绿化主管部门建立档案，设置标志，落实管护责任，严禁损伤或砍伐。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7d0bac280339_30 : Rule :=
  ⟨"城市和农村的古树名木，分别由林业和草原、城市绿化主管部门建立档案，设置标志，落实管护责任，", "本分句依上下文确定的适用主体", "", "损伤或砍伐", .ban⟩
theorem rule_7d0bac280339_30 (e : Evidence) :
    review check_7d0bac280339_30 e = outcome check_7d0bac280339_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d0bac280339_30.context = .yes ∧ e.party check_7d0bac280339_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d0bac280339_30.action = .yes ∧ qualification check_7d0bac280339_30 e = .yes :=
  review_iff check_7d0bac280339_30 e
example : tests check_7d0bac280339_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文节选
第三十二条（节选）　不符合标准的，不得用于营运。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_208942c30fe6_32 : Rule :=
  ⟨"不符合标准的，", "本分句依上下文确定的适用主体", "", "用于营运", .ban⟩
theorem rule_208942c30fe6_32 (e : Evidence) :
    review check_208942c30fe6_32 e = outcome check_208942c30fe6_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_208942c30fe6_32.context = .yes ∧ e.party check_208942c30fe6_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_208942c30fe6_32.action = .yes ∧ qualification check_208942c30fe6_32 e = .yes :=
  review_iff check_208942c30fe6_32 e
example : tests check_208942c30fe6_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第十条（节选）　禁止使用过期辅料、不符合相关标准的辅料、未经批准或者未通过关联审评审批的辅料生产药品。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2ec210b2fe84_10 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "使用过期辅料、不符合相关标准的辅料、未经批准或者未通过关联审评审批的辅料生产药品", .ban⟩
theorem rule_2ec210b2fe84_10 (e : Evidence) :
    review check_2ec210b2fe84_10 e = outcome check_2ec210b2fe84_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ec210b2fe84_10.context = .yes ∧ e.party check_2ec210b2fe84_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ec210b2fe84_10.action = .yes ∧ qualification check_2ec210b2fe84_10 e = .yes :=
  review_iff check_2ec210b2fe84_10 e
example : tests check_2ec210b2fe84_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第四十条（节选）　对生产、销售、使用假药、劣药行为作出的行政处罚决定，应当依法载明药品检验机构的质量检验结论。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2ec210b2fe84_40 : Rule :=
  ⟨"对生产、销售、使用假药、劣药行为作出的行政处罚决定，", "本分句依上下文确定的适用主体", "", "依法载明药品检验机构的质量检验结论", .duty⟩
theorem rule_2ec210b2fe84_40 (e : Evidence) :
    review check_2ec210b2fe84_40 e = outcome check_2ec210b2fe84_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ec210b2fe84_40.context = .yes ∧ e.party check_2ec210b2fe84_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ec210b2fe84_40.action = .yes ∧ qualification check_2ec210b2fe84_40 e = .yes :=
  review_iff check_2ec210b2fe84_40 e
example : tests check_2ec210b2fe84_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第二十六条（节选）　未经批准，不得在国境桥梁、拦江大坝上游览和其水域上下游各一百米范围内进行捕鱼、游泳、滑冰等活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_002ece5ef011_26 : Rule :=
  ⟨"未经批准，", "本分句依上下文确定的适用主体", "", "在国境桥梁、拦江大坝上游览和其水域上下游各一百米范围内进行捕鱼、游泳、滑冰等活动", .ban⟩
theorem rule_002ece5ef011_26 (e : Evidence) :
    review check_002ece5ef011_26 e = outcome check_002ece5ef011_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_002ece5ef011_26.context = .yes ∧ e.party check_002ece5ef011_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_002ece5ef011_26.action = .yes ∧ qualification check_002ece5ef011_26 e = .yes :=
  review_iff check_002ece5ef011_26 e
example : tests check_002ece5ef011_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第五十二条（节选）　食品小作坊、小餐饮店、小食杂店被吊销登记证，直接负责人和其他直接责任人员，自处罚决定作出之日起五年内不得申请食品生产经营登记，或者从事食品生产经营管理工作、担任食品生产经营企业食品安全管理人员。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3ca79ad0afe8_52 : Rule :=
  ⟨"食品小作坊、小餐饮店、小食杂店被吊销登记证，直接负责人和其他直接责任人员，自处罚决定作出之日起五年内", "本分句依上下文确定的适用主体", "", "申请食品生产经营登记，或者从事食品生产经营管理工作、担任食品生产经营企业食品安全管理人员", .ban⟩
theorem rule_3ca79ad0afe8_52 (e : Evidence) :
    review check_3ca79ad0afe8_52 e = outcome check_3ca79ad0afe8_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ca79ad0afe8_52.context = .yes ∧ e.party check_3ca79ad0afe8_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ca79ad0afe8_52.action = .yes ∧ qualification check_3ca79ad0afe8_52 e = .yes :=
  review_iff check_3ca79ad0afe8_52 e
example : tests check_3ca79ad0afe8_52 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
