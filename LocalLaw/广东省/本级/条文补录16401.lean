import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文节选
第五十四条（节选）　拒不改正的，责令停止执业活动，其直接责任人员五年内不得从事中医药相关活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a5727a6fbf98_54 : Rule :=
  ⟨"拒不改正的，责令停止执业活动，其直接责任人员五年内", "本分句依上下文确定的适用主体", "", "从事中医药相关活动", .ban⟩
theorem rule_a5727a6fbf98_54 (e : Evidence) :
    review check_a5727a6fbf98_54 e = outcome check_a5727a6fbf98_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5727a6fbf98_54.context = .yes ∧ e.party check_a5727a6fbf98_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5727a6fbf98_54.action = .yes ∧ qualification check_a5727a6fbf98_54 e = .yes :=
  review_iff check_a5727a6fbf98_54 e
example : tests check_a5727a6fbf98_54 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第四十四条（节选）　经省人才工作相关主管部门认定的高层次人才，可以按照有关规定在社会保障、购房购车、职称评定等方面与工作所在地居民享受同等待遇，在落户、出入境、长期居留、永久居留、医疗、子女入学、配偶安置、社会保险、入住人才公寓等方面享受便利。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e065a9c9c60c_44 : Rule :=
  ⟨"经省人才工作相关主管部门认定的高层次人才，", "本分句依上下文确定的适用主体", "", "按照有关规定在社会保障、购房购车、职称评定等方面与工作所在地居民享受同等待遇，在落户、出入境、长期居留、永久居留、医疗、子女入学、配偶安置、社会保险、入住人才公寓等方面享受便利", .choice⟩
theorem rule_e065a9c9c60c_44 (e : Evidence) :
    review check_e065a9c9c60c_44 e = outcome check_e065a9c9c60c_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_e065a9c9c60c_44.context = .yes ∧ e.party check_e065a9c9c60c_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e065a9c9c60c_44.action = .yes ∧ qualification check_e065a9c9c60c_44 e = .yes :=
  review_iff check_e065a9c9c60c_44 e
example : tests check_e065a9c9c60c_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第二十六条（节选）　行政机关应当依法将行政许可、行政处罚、行政强制措施的决定，以及行政监督检查的有关情况与其他有关行政机关交换共享。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ee848b5b04cf_26 : Rule :=
  ⟨"本条适用范围与共同条件", "行政机关", "", "依法将行政许可、行政处罚、行政强制措施的决定，以及行政监督检查的有关情况与其他有关行政机关交换共享", .duty⟩
theorem rule_ee848b5b04cf_26 (e : Evidence) :
    review check_ee848b5b04cf_26 e = outcome check_ee848b5b04cf_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee848b5b04cf_26.context = .yes ∧ e.party check_ee848b5b04cf_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee848b5b04cf_26.action = .yes ∧ qualification check_ee848b5b04cf_26 e = .yes :=
  review_iff check_ee848b5b04cf_26 e
example : tests check_ee848b5b04cf_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第四十七条（节选）　三年内该单位或者直接责任人员不得申报利用本省财政性资金设立的科技项目。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2f3252d08cc9_47 : Rule :=
  ⟨"本条适用范围与共同条件", "三年内该单位或者直接责任人员", "", "申报利用本省财政性资金设立的科技项目", .ban⟩
theorem rule_2f3252d08cc9_47 (e : Evidence) :
    review check_2f3252d08cc9_47 e = outcome check_2f3252d08cc9_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f3252d08cc9_47.context = .yes ∧ e.party check_2f3252d08cc9_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f3252d08cc9_47.action = .yes ∧ qualification check_2f3252d08cc9_47 e = .yes :=
  review_iff check_2f3252d08cc9_47 e
example : tests check_2f3252d08cc9_47 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第三十三条（节选）　化妆品广告应当真实、合法，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_da649505dfcc_33 : Rule :=
  ⟨"化妆品广告", "本分句依上下文确定的适用主体", "", "真实、合法", .duty⟩
theorem rule_da649505dfcc_33 (e : Evidence) :
    review check_da649505dfcc_33 e = outcome check_da649505dfcc_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_da649505dfcc_33.context = .yes ∧ e.party check_da649505dfcc_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da649505dfcc_33.action = .yes ∧ qualification check_da649505dfcc_33 e = .yes :=
  review_iff check_da649505dfcc_33 e
example : tests check_da649505dfcc_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第四十九条（节选）　化妆品监督管理部门和其他有关部门对化妆品电子商务交易活动的监测记录资料，可以作为对违法电子商务交易经营者实施行政处罚或者采取行政强制措施的依据。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_da649505dfcc_49 : Rule :=
  ⟨"化妆品监督管理部门和其他有关部门对化妆品电子商务交易活动的监测记录资料，", "本分句依上下文确定的适用主体", "", "作为对违法电子商务交易经营者实施行政处罚或者采取行政强制措施的依据", .choice⟩
theorem rule_da649505dfcc_49 (e : Evidence) :
    review check_da649505dfcc_49 e = outcome check_da649505dfcc_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_da649505dfcc_49.context = .yes ∧ e.party check_da649505dfcc_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da649505dfcc_49.action = .yes ∧ qualification check_da649505dfcc_49 e = .yes :=
  review_iff check_da649505dfcc_49 e
example : tests check_da649505dfcc_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第四十三条（节选）　原司法鉴定机构以及与其有利害关系的司法鉴定机构不得接受重新鉴定委托；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_30a0141263f9_43 : Rule :=
  ⟨"本条适用范围与共同条件", "原司法鉴定机构以及与其有利害关系的司法鉴定机构", "", "接受重新鉴定委托", .ban⟩
theorem rule_30a0141263f9_43 (e : Evidence) :
    review check_30a0141263f9_43 e = outcome check_30a0141263f9_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_30a0141263f9_43.context = .yes ∧ e.party check_30a0141263f9_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30a0141263f9_43.action = .yes ∧ qualification check_30a0141263f9_43 e = .yes :=
  review_iff check_30a0141263f9_43 e
example : tests check_30a0141263f9_43 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第六条（节选）　代表建议、批评和意见工作所需经费，应当纳入本级财政予以保障。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_80a74871a5b7_6 : Rule :=
  ⟨"代表建议、批评和意见工作所需经费，", "本分句依上下文确定的适用主体", "", "纳入本级财政予以保障", .duty⟩
theorem rule_80a74871a5b7_6 (e : Evidence) :
    review check_80a74871a5b7_6 e = outcome check_80a74871a5b7_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_80a74871a5b7_6.context = .yes ∧ e.party check_80a74871a5b7_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80a74871a5b7_6.action = .yes ∧ qualification check_80a74871a5b7_6 e = .yes :=
  review_iff check_80a74871a5b7_6 e
example : tests check_80a74871a5b7_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第二十二条（节选）　实际上已经迁居本地但是户籍没有转入的，在取得户籍所在地选民资格的证明后，可以在现居住地办理选民登记。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_de57a38d7235_22 : Rule :=
  ⟨"实际上已经迁居本地但是户籍没有转入的，在取得户籍所在地选民资格的证明后，", "本分句依上下文确定的适用主体", "", "在现居住地办理选民登记", .choice⟩
theorem rule_de57a38d7235_22 (e : Evidence) :
    review check_de57a38d7235_22 e = outcome check_de57a38d7235_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_de57a38d7235_22.context = .yes ∧ e.party check_de57a38d7235_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de57a38d7235_22.action = .yes ∧ qualification check_de57a38d7235_22 e = .yes :=
  review_iff check_de57a38d7235_22 e
example : tests check_de57a38d7235_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第十五条（节选）　市场开办者和市场服务管理机构应当积极协助有关行政执法部门查处市场内的违章违法行为，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a240eddbb710_15 : Rule :=
  ⟨"本条适用范围与共同条件", "市场开办者和市场服务管理机构", "", "积极协助有关行政执法部门查处市场内的违章违法行为", .duty⟩
theorem rule_a240eddbb710_15 (e : Evidence) :
    review check_a240eddbb710_15 e = outcome check_a240eddbb710_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_a240eddbb710_15.context = .yes ∧ e.party check_a240eddbb710_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a240eddbb710_15.action = .yes ∧ qualification check_a240eddbb710_15 e = .yes :=
  review_iff check_a240eddbb710_15 e
example : tests check_a240eddbb710_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第二十六条（节选）　预售人设置商品房样板房的，其布置、装修和设备的质量，除当事人另有约定的外，应当与预售说明书和实际交付使用的商品房一致；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_104061040fa4_26 : Rule :=
  ⟨"预售人设置商品房样板房的，其布置、装修和设备的质量，除当事人另有约定的外，", "本分句依上下文确定的适用主体", "", "与预售说明书和实际交付使用的商品房一致", .duty⟩
theorem rule_104061040fa4_26 (e : Evidence) :
    review check_104061040fa4_26 e = outcome check_104061040fa4_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_104061040fa4_26.context = .yes ∧ e.party check_104061040fa4_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_104061040fa4_26.action = .yes ∧ qualification check_104061040fa4_26 e = .yes :=
  review_iff check_104061040fa4_26 e
example : tests check_104061040fa4_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第五十二条（节选）　施工现场铺贴各类瓷砖、石板材等装饰块件的，禁止采用干式方法进行切割。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2365ca7868c5_52 : Rule :=
  ⟨"施工现场铺贴各类瓷砖、石板材等装饰块件的，", "本分句依上下文确定的适用主体", "", "采用干式方法进行切割", .ban⟩
theorem rule_2365ca7868c5_52 (e : Evidence) :
    review check_2365ca7868c5_52 e = outcome check_2365ca7868c5_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_2365ca7868c5_52.context = .yes ∧ e.party check_2365ca7868c5_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2365ca7868c5_52.action = .yes ∧ qualification check_2365ca7868c5_52 e = .yes :=
  review_iff check_2365ca7868c5_52 e
example : tests check_2365ca7868c5_52 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第二十二条（节选）　任何组织或者个人进入宗教活动场所，应当尊重场所的宗教信仰和传统习惯，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_64a6d65d61f0_22 : Rule :=
  ⟨"任何组织或者个人进入宗教活动场所，", "本分句依上下文确定的适用主体", "", "尊重场所的宗教信仰和传统习惯", .duty⟩
theorem rule_64a6d65d61f0_22 (e : Evidence) :
    review check_64a6d65d61f0_22 e = outcome check_64a6d65d61f0_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_64a6d65d61f0_22.context = .yes ∧ e.party check_64a6d65d61f0_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64a6d65d61f0_22.action = .yes ∧ qualification check_64a6d65d61f0_22 e = .yes :=
  review_iff check_64a6d65d61f0_22 e
example : tests check_64a6d65d61f0_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第二十七条（节选）　代表在人民代表大会各种会议上的发言和表决，不受法律追究，任何组织和个人不得对代表进行压制、打击报复。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_50cc24033005_27 : Rule :=
  ⟨"代表在人民代表大会各种会议上的发言和表决，不受法律追究", "任何组织和个人", "", "对代表进行压制、打击报复", .ban⟩
theorem rule_50cc24033005_27 (e : Evidence) :
    review check_50cc24033005_27 e = outcome check_50cc24033005_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_50cc24033005_27.context = .yes ∧ e.party check_50cc24033005_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50cc24033005_27.action = .yes ∧ qualification check_50cc24033005_27 e = .yes :=
  review_iff check_50cc24033005_27 e
example : tests check_50cc24033005_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第八条（节选）　下属委员会成员由村民委员会成员共同讨论确定，村民委员会成员可以兼任下属委员会成员；
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_232e4e643036_8 : Rule :=
  ⟨"下属委员会成员由村民委员会成员共同讨论确定，村民委员会成员", "本分句依上下文确定的适用主体", "", "兼任下属委员会成员", .choice⟩
theorem rule_232e4e643036_8 (e : Evidence) :
    review check_232e4e643036_8 e = outcome check_232e4e643036_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_232e4e643036_8.context = .yes ∧ e.party check_232e4e643036_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_232e4e643036_8.action = .yes ∧ qualification check_232e4e643036_8 e = .yes :=
  review_iff check_232e4e643036_8 e
example : tests check_232e4e643036_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第二十五条（节选）　村民自治章程、村规民约以及村民会议或者村民代表会议的决定不得与宪法、法律、法规和国家政策相抵触，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_232e4e643036_25 : Rule :=
  ⟨"本条适用范围与共同条件", "村民自治章程、村规民约以及村民会议或者村民代表会议的决定", "", "与宪法、法律、法规和国家政策相抵触", .ban⟩
theorem rule_232e4e643036_25 (e : Evidence) :
    review check_232e4e643036_25 e = outcome check_232e4e643036_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_232e4e643036_25.context = .yes ∧ e.party check_232e4e643036_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_232e4e643036_25.action = .yes ∧ qualification check_232e4e643036_25 e = .yes :=
  review_iff check_232e4e643036_25 e
example : tests check_232e4e643036_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文节选
第十条（节选）　经营者要求消费者运送的，经营者应当承担运输费、误工费、差旅费等合理费用。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4b7ae1f89117_10 : Rule :=
  ⟨"经营者要求消费者运送的", "经营者", "", "承担运输费、误工费、差旅费等合理费用", .duty⟩
theorem rule_4b7ae1f89117_10 (e : Evidence) :
    review check_4b7ae1f89117_10 e = outcome check_4b7ae1f89117_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b7ae1f89117_10.context = .yes ∧ e.party check_4b7ae1f89117_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b7ae1f89117_10.action = .yes ∧ qualification check_4b7ae1f89117_10 e = .yes :=
  review_iff check_4b7ae1f89117_10 e
example : tests check_4b7ae1f89117_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第三十八条（节选）　实施综合行政执法改革的地区，可以依法将部分消防行政处罚权纳入相对集中行政处罚权范围。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_376e2d9f083a_38 : Rule :=
  ⟨"实施综合行政执法改革的地区，", "本分句依上下文确定的适用主体", "", "依法将部分消防行政处罚权纳入相对集中行政处罚权范围", .choice⟩
theorem rule_376e2d9f083a_38 (e : Evidence) :
    review check_376e2d9f083a_38 e = outcome check_376e2d9f083a_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_376e2d9f083a_38.context = .yes ∧ e.party check_376e2d9f083a_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_376e2d9f083a_38.action = .yes ∧ qualification check_376e2d9f083a_38 e = .yes :=
  review_iff check_376e2d9f083a_38 e
example : tests check_376e2d9f083a_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第二十五条（节选）　不得伪造数据或者出具虚假报告。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ee598fe0c04e_25 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "伪造数据或者出具虚假报告", .ban⟩
theorem rule_ee598fe0c04e_25 (e : Evidence) :
    review check_ee598fe0c04e_25 e = outcome check_ee598fe0c04e_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee598fe0c04e_25.context = .yes ∧ e.party check_ee598fe0c04e_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee598fe0c04e_25.action = .yes ∧ qualification check_ee598fe0c04e_25 e = .yes :=
  review_iff check_ee598fe0c04e_25 e
example : tests check_ee598fe0c04e_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第十二条（节选）　省人民政府科学技术主管部门应当根据被许可人的申请，在该行政许可有效期届满前作出是否准予延续的决定；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ffc39548f648_12 : Rule :=
  ⟨"本条适用范围与共同条件", "省人民政府科学技术主管部门", "", "根据被许可人的申请，在该行政许可有效期届满前作出是否准予延续的决定", .duty⟩
theorem rule_ffc39548f648_12 (e : Evidence) :
    review check_ffc39548f648_12 e = outcome check_ffc39548f648_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffc39548f648_12.context = .yes ∧ e.party check_ffc39548f648_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffc39548f648_12.action = .yes ∧ qualification check_ffc39548f648_12 e = .yes :=
  review_iff check_ffc39548f648_12 e
example : tests check_ffc39548f648_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第五十条（节选）　对受检单位造成损失的，应当承担相应的赔偿责任；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ffc39548f648_50 : Rule :=
  ⟨"对受检单位造成损失的，", "本分句依上下文确定的适用主体", "", "承担相应的赔偿责任", .duty⟩
theorem rule_ffc39548f648_50 (e : Evidence) :
    review check_ffc39548f648_50 e = outcome check_ffc39548f648_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffc39548f648_50.context = .yes ∧ e.party check_ffc39548f648_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffc39548f648_50.action = .yes ∧ qualification check_ffc39548f648_50 e = .yes :=
  review_iff check_ffc39548f648_50 e
example : tests check_ffc39548f648_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第十三条（节选）　未成年人的父母或者其他监护人及其他家庭成员应当注重家庭建设，培育积极健康的家庭文化，树立和传承优良家风，弘扬中华民族家庭美德，共同构建文明、和睦的家庭关系，为未成年人健康成长营造良好的家庭环境。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b7f049e921a7_13 : Rule :=
  ⟨"未成年人的父母或者其他监护人及其他家庭成员", "本分句依上下文确定的适用主体", "", "注重家庭建设，培育积极健康的家庭文化，树立和传承优良家风，弘扬中华民族家庭美德，共同构建文明、和睦的家庭关系，为未成年人健康成长营造良好的家庭环境", .duty⟩
theorem rule_b7f049e921a7_13 (e : Evidence) :
    review check_b7f049e921a7_13 e = outcome check_b7f049e921a7_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7f049e921a7_13.context = .yes ∧ e.party check_b7f049e921a7_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7f049e921a7_13.action = .yes ∧ qualification check_b7f049e921a7_13 e = .yes :=
  review_iff check_b7f049e921a7_13 e
example : tests check_b7f049e921a7_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第十五条（节选）　未成年人的父母或者其他监护人实施家庭教育，应当关注未成年人的生理、心理、智力发展状况，尊重其参与相关家庭事务和发表意见的权利，注重言传身教、严慈相济。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b7f049e921a7_15 : Rule :=
  ⟨"未成年人的父母或者其他监护人实施家庭教育，", "本分句依上下文确定的适用主体", "", "关注未成年人的生理、心理、智力发展状况，尊重其参与相关家庭事务和发表意见的权利，注重言传身教、严慈相济", .duty⟩
theorem rule_b7f049e921a7_15 (e : Evidence) :
    review check_b7f049e921a7_15 e = outcome check_b7f049e921a7_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7f049e921a7_15.context = .yes ∧ e.party check_b7f049e921a7_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7f049e921a7_15.action = .yes ∧ qualification check_b7f049e921a7_15 e = .yes :=
  review_iff check_b7f049e921a7_15 e
example : tests check_b7f049e921a7_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第三十七条（节选）　公安机关、人民检察院、人民法院在办理涉未成年人案件过程中，发现未成年人的父母或者其他监护人存在监护教育不当或者失管失教问题，尚未导致未成年人行为偏差或者遭受侵害后果的，应当予以批评教育，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b7f049e921a7_37 : Rule :=
  ⟨"公安机关、人民检察院、人民法院在办理涉未成年人案件过程中，发现未成年人的父母或者其他监护人存在监护教育不当或者失管失教问题，尚未导致未成年人行为偏差或者遭受侵害后果的，", "本分句依上下文确定的适用主体", "", "予以批评教育", .duty⟩
theorem rule_b7f049e921a7_37 (e : Evidence) :
    review check_b7f049e921a7_37 e = outcome check_b7f049e921a7_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7f049e921a7_37.context = .yes ∧ e.party check_b7f049e921a7_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7f049e921a7_37.action = .yes ∧ qualification check_b7f049e921a7_37 e = .yes :=
  review_iff check_b7f049e921a7_37 e
example : tests check_b7f049e921a7_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第二十九条（节选）　岭南中药材生产者应当合理安排岭南中药材生产，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9a527fc6e3f4_29 : Rule :=
  ⟨"岭南中药材生产者", "本分句依上下文确定的适用主体", "", "合理安排岭南中药材生产", .duty⟩
theorem rule_9a527fc6e3f4_29 (e : Evidence) :
    review check_9a527fc6e3f4_29 e = outcome check_9a527fc6e3f4_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a527fc6e3f4_29.context = .yes ∧ e.party check_9a527fc6e3f4_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a527fc6e3f4_29.action = .yes ∧ qualification check_9a527fc6e3f4_29 e = .yes :=
  review_iff check_9a527fc6e3f4_29 e
example : tests check_9a527fc6e3f4_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第四十三条（节选）　不同监管部门的行政执法人员在联合执法中共同依法取得的证据，可以作为行政执法证据共同使用。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4dc9ee201108_43 : Rule :=
  ⟨"不同监管部门的行政执法人员在联合执法中共同依法取得的证据，", "本分句依上下文确定的适用主体", "", "作为行政执法证据共同使用", .choice⟩
theorem rule_4dc9ee201108_43 (e : Evidence) :
    review check_4dc9ee201108_43 e = outcome check_4dc9ee201108_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_4dc9ee201108_43.context = .yes ∧ e.party check_4dc9ee201108_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4dc9ee201108_43.action = .yes ∧ qualification check_4dc9ee201108_43 e = .yes :=
  review_iff check_4dc9ee201108_43 e
example : tests check_4dc9ee201108_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省归侨侨眷权益保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fe24c0faf
原文节选
第十五条（节选）　归侨、侨眷的侨汇收入，任何单位或者个人不得截留、冻结、侵吞、扣压或者没收，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a17c065ff8c9_15 : Rule :=
  ⟨"归侨、侨眷的侨汇收入", "任何单位或者个人", "", "截留、冻结、侵吞、扣压或者没收", .ban⟩
theorem rule_a17c065ff8c9_15 (e : Evidence) :
    review check_a17c065ff8c9_15 e = outcome check_a17c065ff8c9_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_a17c065ff8c9_15.context = .yes ∧ e.party check_a17c065ff8c9_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a17c065ff8c9_15.action = .yes ∧ qualification check_a17c065ff8c9_15 e = .yes :=
  review_iff check_a17c065ff8c9_15 e
example : tests check_a17c065ff8c9_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第十九条（节选）　未取得旅行社业务经营许可的单位和个人，不得以组织旅游的名义，利用微信、博客等社交平台或者行业协会、学会、车友会、驴友会、俱乐部等形式，从事旅游经营业务。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_42272f657f0e_19 : Rule :=
  ⟨"未取得旅行社业务经营许可的单位和个人，", "本分句依上下文确定的适用主体", "", "以组织旅游的名义，利用微信、博客等社交平台或者行业协会、学会、车友会、驴友会、俱乐部等形式，从事旅游经营业务", .ban⟩
theorem rule_42272f657f0e_19 (e : Evidence) :
    review check_42272f657f0e_19 e = outcome check_42272f657f0e_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_42272f657f0e_19.context = .yes ∧ e.party check_42272f657f0e_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42272f657f0e_19.action = .yes ∧ qualification check_42272f657f0e_19 e = .yes :=
  review_iff check_42272f657f0e_19 e
example : tests check_42272f657f0e_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第四十六条（节选）　公安机关、人民检察院、人民法院、司法行政机关办理未成年人刑事案件，应当由专门机构或者专人负责，根据未成年人身心发展特点，采取分别羁押、分案起诉、分案审理、分别矫治等措施。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a2efe1393b67_46 : Rule :=
  ⟨"公安机关、人民检察院、人民法院、司法行政机关办理未成年人刑事案件，", "本分句依上下文确定的适用主体", "", "由专门机构或者专人负责，根据未成年人身心发展特点，采取分别羁押、分案起诉、分案审理、分别矫治等措施", .duty⟩
theorem rule_a2efe1393b67_46 (e : Evidence) :
    review check_a2efe1393b67_46 e = outcome check_a2efe1393b67_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2efe1393b67_46.context = .yes ∧ e.party check_a2efe1393b67_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2efe1393b67_46.action = .yes ∧ qualification check_a2efe1393b67_46 e = .yes :=
  review_iff check_a2efe1393b67_46 e
example : tests check_a2efe1393b67_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第五十条（节选）　未成年人应当掌握基本的生存知识和应对意外伤害等突发性事件的技能，增强抵御自然灾害和不法侵害的自我保护意识和能力。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a2efe1393b67_50 : Rule :=
  ⟨"未成年人", "本分句依上下文确定的适用主体", "", "掌握基本的生存知识和应对意外伤害等突发性事件的技能，增强抵御自然灾害和不法侵害的自我保护意识和能力", .duty⟩
theorem rule_a2efe1393b67_50 (e : Evidence) :
    review check_a2efe1393b67_50 e = outcome check_a2efe1393b67_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2efe1393b67_50.context = .yes ∧ e.party check_a2efe1393b67_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2efe1393b67_50.action = .yes ∧ qualification check_a2efe1393b67_50 e = .yes :=
  review_iff check_a2efe1393b67_50 e
example : tests check_a2efe1393b67_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fcd760f9b
原文节选
第十条（节选）　对于区域较大或者较为分散的村，可以在其便于村民观看的公共场所增设村务公开栏。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1cfec205f617_10 : Rule :=
  ⟨"对于区域较大或者较为分散的村，", "本分句依上下文确定的适用主体", "", "在其便于村民观看的公共场所增设村务公开栏", .choice⟩
theorem rule_1cfec205f617_10 (e : Evidence) :
    review check_1cfec205f617_10 e = outcome check_1cfec205f617_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_1cfec205f617_10.context = .yes ∧ e.party check_1cfec205f617_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1cfec205f617_10.action = .yes ∧ qualification check_1cfec205f617_10 e = .yes :=
  review_iff check_1cfec205f617_10 e
example : tests check_1cfec205f617_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第五十条（节选）　任何单位和个人不得阻碍林权争议调处工作，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_49b213a3db02_50 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "阻碍林权争议调处工作", .ban⟩
theorem rule_49b213a3db02_50 (e : Evidence) :
    review check_49b213a3db02_50 e = outcome check_49b213a3db02_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_49b213a3db02_50.context = .yes ∧ e.party check_49b213a3db02_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49b213a3db02_50.action = .yes ∧ qualification check_49b213a3db02_50 e = .yes :=
  review_iff check_49b213a3db02_50 e
example : tests check_49b213a3db02_50 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第六十五条（节选）　法律、法规、规章规定由县级以上人民政府林业主管部门实施的行政处罚，可以依法委托符合法定条件的组织实施。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3dc273cf44ae_65 : Rule :=
  ⟨"法律、法规、规章规定由县级以上人民政府林业主管部门实施的行政处罚，", "本分句依上下文确定的适用主体", "", "依法委托符合法定条件的组织实施", .choice⟩
theorem rule_3dc273cf44ae_65 (e : Evidence) :
    review check_3dc273cf44ae_65 e = outcome check_3dc273cf44ae_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_3dc273cf44ae_65.context = .yes ∧ e.party check_3dc273cf44ae_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3dc273cf44ae_65.action = .yes ∧ qualification check_3dc273cf44ae_65 e = .yes :=
  review_iff check_3dc273cf44ae_65 e
example : tests check_3dc273cf44ae_65 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省母婴保健管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f6b701878cdec8e971bd
原文节选
第十八条（节选）　禁止进行非医学需要的胚胎、胎儿性别鉴定或者选择性别的人工终止妊娠。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fadcd7aa31ed_18 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "进行非医学需要的胚胎、胎儿性别鉴定或者选择性别的人工终止妊娠", .ban⟩
theorem rule_fadcd7aa31ed_18 (e : Evidence) :
    review check_fadcd7aa31ed_18 e = outcome check_fadcd7aa31ed_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_fadcd7aa31ed_18.context = .yes ∧ e.party check_fadcd7aa31ed_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fadcd7aa31ed_18.action = .yes ∧ qualification check_fadcd7aa31ed_18 e = .yes :=
  review_iff check_fadcd7aa31ed_18 e
example : tests check_fadcd7aa31ed_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第二十条（节选）　水产品生产者应当遵守饲料和饲料添加剂、渔药管理等有关法律法规和有关渔业投入品使用安全规定，建立健全渔业投入品安全使用制度，按照规定的用量、次数、方法和安全间隔期，合理使用渔业投入品。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_60ca16bfb4cf_20 : Rule :=
  ⟨"水产品生产者", "本分句依上下文确定的适用主体", "", "遵守饲料和饲料添加剂、渔药管理等有关法律法规和有关渔业投入品使用安全规定，建立健全渔业投入品安全使用制度，按照规定的用量、次数、方法和安全间隔期，合理使用渔业投入品", .duty⟩
theorem rule_60ca16bfb4cf_20 (e : Evidence) :
    review check_60ca16bfb4cf_20 e = outcome check_60ca16bfb4cf_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_60ca16bfb4cf_20.context = .yes ∧ e.party check_60ca16bfb4cf_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60ca16bfb4cf_20.action = .yes ∧ qualification check_60ca16bfb4cf_20 e = .yes :=
  review_iff check_60ca16bfb4cf_20 e
example : tests check_60ca16bfb4cf_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第四十条（节选）　县级以上人民政府农业农村行政主管部门、市场监督管理部门应当建立完善水产品质量安全信息系统，依据各自职责公布抽样检验结果、行政处罚情况等水产品质量安全日常监督管理信息，督促市场开办者公开检验信息。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_60ca16bfb4cf_40 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府农业农村行政主管部门、市场监督管理部门", "", "建立完善水产品质量安全信息系统，依据各自职责公布抽样检验结果、行政处罚情况等水产品质量安全日常监督管理信息，督促市场开办者公开检验信息", .duty⟩
theorem rule_60ca16bfb4cf_40 (e : Evidence) :
    review check_60ca16bfb4cf_40 e = outcome check_60ca16bfb4cf_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_60ca16bfb4cf_40.context = .yes ∧ e.party check_60ca16bfb4cf_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60ca16bfb4cf_40.action = .yes ∧ qualification check_60ca16bfb4cf_40 e = .yes :=
  review_iff check_60ca16bfb4cf_40 e
example : tests check_60ca16bfb4cf_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第六条（节选）　未经验收合格的水利工程不得交付使用。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_986893156eb5_6 : Rule :=
  ⟨"未经验收合格的水利工程", "本分句依上下文确定的适用主体", "", "交付使用", .ban⟩
theorem rule_986893156eb5_6 (e : Evidence) :
    review check_986893156eb5_6 e = outcome check_986893156eb5_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_986893156eb5_6.context = .yes ∧ e.party check_986893156eb5_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_986893156eb5_6.action = .yes ∧ qualification check_986893156eb5_6 e = .yes :=
  review_iff check_986893156eb5_6 e
example : tests check_986893156eb5_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第十三条（节选）　未达设计标准的水利工程，应当进行达标加固，更新改造；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_986893156eb5_13 : Rule :=
  ⟨"未达设计标准的水利工程，", "本分句依上下文确定的适用主体", "", "进行达标加固，更新改造", .duty⟩
theorem rule_986893156eb5_13 (e : Evidence) :
    review check_986893156eb5_13 e = outcome check_986893156eb5_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_986893156eb5_13.context = .yes ∧ e.party check_986893156eb5_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_986893156eb5_13.action = .yes ∧ qualification check_986893156eb5_13 e = .yes :=
  review_iff check_986893156eb5_13 e
example : tests check_986893156eb5_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第四十三条（节选）　情节特别严重的，可以没收渔船；
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_47305c5ca850_43 : Rule :=
  ⟨"情节特别严重的，", "本分句依上下文确定的适用主体", "", "没收渔船", .choice⟩
theorem rule_47305c5ca850_43 (e : Evidence) :
    review check_47305c5ca850_43 e = outcome check_47305c5ca850_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_47305c5ca850_43.context = .yes ∧ e.party check_47305c5ca850_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47305c5ca850_43.action = .yes ∧ qualification check_47305c5ca850_43 e = .yes :=
  review_iff check_47305c5ca850_43 e
example : tests check_47305c5ca850_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第十六条（节选）　船舶应当按照指定区域在渔港水域内停泊，并遵守有关管理规定。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1f04223f90c3_16 : Rule :=
  ⟨"船舶", "本分句依上下文确定的适用主体", "", "按照指定区域在渔港水域内停泊，并遵守有关管理规定", .duty⟩
theorem rule_1f04223f90c3_16 (e : Evidence) :
    review check_1f04223f90c3_16 e = outcome check_1f04223f90c3_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f04223f90c3_16.context = .yes ∧ e.party check_1f04223f90c3_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f04223f90c3_16.action = .yes ∧ qualification check_1f04223f90c3_16 e = .yes :=
  review_iff check_1f04223f90c3_16 e
example : tests check_1f04223f90c3_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第二十二条（节选）　未建立自然保护区的湿地，对生态景观优美、生物多样性丰富、人文景观集中、科普宣传教育价值明显、可供开展生态旅游的区域，经县级以上人民政府批准，可以建立湿地公园。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_282842e0aa2d_22 : Rule :=
  ⟨"未建立自然保护区的湿地，对生态景观优美、生物多样性丰富、人文景观集中、科普宣传教育价值明显、可供开展生态旅游的区域，经县级以上人民政府批准，", "本分句依上下文确定的适用主体", "", "建立湿地公园", .choice⟩
theorem rule_282842e0aa2d_22 (e : Evidence) :
    review check_282842e0aa2d_22 e = outcome check_282842e0aa2d_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_282842e0aa2d_22.context = .yes ∧ e.party check_282842e0aa2d_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_282842e0aa2d_22.action = .yes ∧ qualification check_282842e0aa2d_22 e = .yes :=
  review_iff check_282842e0aa2d_22 e
example : tests check_282842e0aa2d_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第二十条（节选）　禁止将未经无害化处理废弃物混入生活垃圾或者其他废弃物中堆放、清运。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_27e71cb82a11_20 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "将未经无害化处理废弃物混入生活垃圾或者其他废弃物中堆放、清运", .ban⟩
theorem rule_27e71cb82a11_20 (e : Evidence) :
    review check_27e71cb82a11_20 e = outcome check_27e71cb82a11_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_27e71cb82a11_20.context = .yes ∧ e.party check_27e71cb82a11_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27e71cb82a11_20.action = .yes ∧ qualification check_27e71cb82a11_20 e = .yes :=
  review_iff check_27e71cb82a11_20 e
example : tests check_27e71cb82a11_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37aa90d11cd9
原文节选
第十二条（节选）　未成年人的父母或者其他监护人应当践行简约适度、绿色低碳的生活方式，通过言传身教、相互促进等方式开展生态环境教育，积极陪同未成年人参与学校、社区、生态环境教育基地等组织开展的生态环境教育，培养未成年人的生态环境素养，树立崇尚生态文明、践行绿色生活的良好家风。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0e0f04755d60_12 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "践行简约适度、绿色低碳的生活方式，通过言传身教、相互促进等方式开展生态环境教育，积极陪同未成年人参与学校、社区、生态环境教育基地等组织开展的生态环境教育，培养未成年人的生态环境素养，树立崇尚生态文明、践行绿色生活的良好家风", .duty⟩
theorem rule_0e0f04755d60_12 (e : Evidence) :
    review check_0e0f04755d60_12 e = outcome check_0e0f04755d60_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e0f04755d60_12.context = .yes ∧ e.party check_0e0f04755d60_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e0f04755d60_12.action = .yes ∧ qualification check_0e0f04755d60_12 e = .yes :=
  review_iff check_0e0f04755d60_12 e
example : tests check_0e0f04755d60_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省租赁房屋治安管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e080a071ec
原文节选
第二十一条（节选）　出租人及其代理人、承租人，以及房地产经纪机构、电子商务平台等机构及其工作人员，应当妥善保管获悉的租赁房屋信息及相关个人信息，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d6857baa7519_21 : Rule :=
  ⟨"出租人及其代理人、承租人，以及房地产经纪机构、电子商务平台等机构及其工作人员，", "本分句依上下文确定的适用主体", "", "妥善保管获悉的租赁房屋信息及相关个人信息", .duty⟩
theorem rule_d6857baa7519_21 (e : Evidence) :
    review check_d6857baa7519_21 e = outcome check_d6857baa7519_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6857baa7519_21.context = .yes ∧ e.party check_d6857baa7519_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6857baa7519_21.action = .yes ∧ qualification check_d6857baa7519_21 e = .yes :=
  review_iff check_d6857baa7519_21 e
example : tests check_d6857baa7519_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第三十条（节选）　行政执法主体对人民法院、人民检察院在审判、检察工作中发现的行政执法中存在的问题提出的司法建议、检察建议，应当依法办理。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c63a87e21e80_30 : Rule :=
  ⟨"行政执法主体对人民法院、人民检察院在审判、检察工作中发现的行政执法中存在的问题提出的司法建议、检察建议，", "本分句依上下文确定的适用主体", "", "依法办理", .duty⟩
theorem rule_c63a87e21e80_30 (e : Evidence) :
    review check_c63a87e21e80_30 e = outcome check_c63a87e21e80_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_c63a87e21e80_30.context = .yes ∧ e.party check_c63a87e21e80_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c63a87e21e80_30.action = .yes ∧ qualification check_c63a87e21e80_30 e = .yes :=
  review_iff check_c63a87e21e80_30 e
example : tests check_c63a87e21e80_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第四十九条（节选）　公安机关交通管理部门及其交通警察应当依法履行职责，公开办事制度和程序，简化办事手续，方便人民群众，严格、公正、文明执法，保障道路交通有序、安全、畅通。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9798e26ad56c_49 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察", "本分句依上下文确定的适用主体", "", "依法履行职责，公开办事制度和程序，简化办事手续，方便人民群众，严格、公正、文明执法，保障道路交通有序、安全、畅通", .duty⟩
theorem rule_9798e26ad56c_49 (e : Evidence) :
    review check_9798e26ad56c_49 e = outcome check_9798e26ad56c_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_9798e26ad56c_49.context = .yes ∧ e.party check_9798e26ad56c_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9798e26ad56c_49.action = .yes ∧ qualification check_9798e26ad56c_49 e = .yes :=
  review_iff check_9798e26ad56c_49 e
example : tests check_9798e26ad56c_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第十三条（节选）　铁路沿线各级人民政府应当根据需要启动应急协调机制，做好相关安全保障工作。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e0da50bc38ba_13 : Rule :=
  ⟨"本条适用范围与共同条件", "铁路沿线各级人民政府", "", "根据需要启动应急协调机制，做好相关安全保障工作", .duty⟩
theorem rule_e0da50bc38ba_13 (e : Evidence) :
    review check_e0da50bc38ba_13 e = outcome check_e0da50bc38ba_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0da50bc38ba_13.context = .yes ∧ e.party check_e0da50bc38ba_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0da50bc38ba_13.action = .yes ∧ qualification check_e0da50bc38ba_13 e = .yes :=
  review_iff check_e0da50bc38ba_13 e
example : tests check_e0da50bc38ba_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第五十七条（节选）　食品安全监督管理部门和其他有关部门对网络食品交易活动的监测记录资料，可以作为对违法网络交易经营者实施行政处罚或者采取行政强制措施的依据。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_963e732d8d37_57 : Rule :=
  ⟨"食品安全监督管理部门和其他有关部门对网络食品交易活动的监测记录资料，", "本分句依上下文确定的适用主体", "", "作为对违法网络交易经营者实施行政处罚或者采取行政强制措施的依据", .choice⟩
theorem rule_963e732d8d37_57 (e : Evidence) :
    review check_963e732d8d37_57 e = outcome check_963e732d8d37_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_963e732d8d37_57.context = .yes ∧ e.party check_963e732d8d37_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_963e732d8d37_57.action = .yes ∧ qualification check_963e732d8d37_57 e = .yes :=
  review_iff check_963e732d8d37_57 e
example : tests check_963e732d8d37_57 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
