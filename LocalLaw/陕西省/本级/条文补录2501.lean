import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第二十八条（节选）　个体工商户和私营企业生产经营所需的用水、用电、其他能源和交通运输，有关部门应当按照规定予以安排。
行动与明示依据核对
-/
def check_2b3f3302ce0d_28 : Rule := ⟨"个体工商户和私营企业生产经营所需的用水、用电、其他能源和交通运输，有关部门", .reference, "按照规定", "予以安排"⟩
theorem rule_2b3f3302ce0d_28 (e : Evidence) :
    review check_2b3f3302ce0d_28 e = .met ↔ fulfilled check_2b3f3302ce0d_28 e :=
  met_iff check_2b3f3302ce0d_28 e
example : tests check_2b3f3302ce0d_28 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd3ee433bc9
原文节选
第二十五条（节选）　县级以上人民政府应当优先发展乡村教育事业，
行动优先性核对
-/
def check_7d7d74c86e4d_25 : Rule := ⟨"县级以上人民政府", .priority, "优先", "发展乡村教育事业"⟩
theorem rule_7d7d74c86e4d_25 (e : Evidence) :
    review check_7d7d74c86e4d_25 e = .met ↔ fulfilled check_7d7d74c86e4d_25 e :=
  met_iff check_7d7d74c86e4d_25 e
example : tests check_7d7d74c86e4d_25 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828f87c46188f
原文节选
第十五条（节选）　担任专门委员会和工作委员会职务的常务委员会组成人员，应当积极参加专门委员会和工作委员会的工作，
办理程度核对
-/
def check_91fc532e592d_15 : Rule := ⟨"担任专门委员会和工作委员会职务的常务委员会组成人员，", .quality, "积极", "参加专门委员会和工作委员会的工作"⟩
theorem rule_91fc532e592d_15 (e : Evidence) :
    review check_91fc532e592d_15 e = .met ↔ fulfilled check_91fc532e592d_15 e :=
  met_iff check_91fc532e592d_15 e
example : tests check_91fc532e592d_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828f87c46188f
原文节选
第二十条（节选）　常务委员会组成人员在外事活动中，应当严格遵守外事纪律和有关规定，
办理程度核对
-/
def check_91fc532e592d_20 : Rule := ⟨"常务委员会组成人员在外事活动中，", .quality, "严格", "遵守外事纪律和有关规定"⟩
theorem rule_91fc532e592d_20 (e : Evidence) :
    review check_91fc532e592d_20 e = .met ↔ fulfilled check_91fc532e592d_20 e :=
  met_iff check_91fc532e592d_20 e
example : tests check_91fc532e592d_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第五条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_52d9ef2a5f71_5 : Rule := ⟨"常务委员会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_52d9ef2a5f71_5 (e : Evidence) :
    review check_52d9ef2a5f71_5 e = .met ↔ fulfilled check_52d9ef2a5f71_5 e :=
  met_iff check_52d9ef2a5f71_5 e
example : tests check_52d9ef2a5f71_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第二十条（节选）　制定、调整与城乡居民生活关系重大的公用事业、公益性服务以及自然垄断经营等商品和服务的政府指导价、政府定价，应当严格控制其利润率。
办理程度核对
-/
def check_1a4f310e09fc_20 : Rule := ⟨"制定、调整与城乡居民生活关系重大的公用事业、公益性服务以及自然垄断经营等商品和服务的政府指导价、政府定价，", .quality, "严格", "控制其利润率"⟩
theorem rule_1a4f310e09fc_20 (e : Evidence) :
    review check_1a4f310e09fc_20 e = .met ↔ fulfilled check_1a4f310e09fc_20 e :=
  met_iff check_1a4f310e09fc_20 e
example : tests check_1a4f310e09fc_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第十七条（节选）　劳动者依法享受年休假、探亲假、婚假、丧假等假期期间,用人单位应当按照劳动合同约定的工资标准支付假期工资。
行动与明示依据核对
-/
def check_0abbfd823baa_17 : Rule := ⟨"劳动者依法享受年休假、探亲假、婚假、丧假等假期期间,用人单位", .reference, "按照劳动合同约定的工资标准", "支付假期工资"⟩
theorem rule_0abbfd823baa_17 (e : Evidence) :
    review check_0abbfd823baa_17 e = .met ↔ fulfilled check_0abbfd823baa_17 e :=
  met_iff check_0abbfd823baa_17 e
example : tests check_0abbfd823baa_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第二十五条（节选）　用人单位停工停业,未超过一个工资支付周期的,应当按照劳动合同约定的工资标准支付劳动者工资。
行动与明示依据核对
-/
def check_0abbfd823baa_25 : Rule := ⟨"用人单位停工停业,未超过一个工资支付周期的,", .reference, "按照劳动合同约定的工资标准", "支付劳动者工资"⟩
theorem rule_0abbfd823baa_25 (e : Evidence) :
    review check_0abbfd823baa_25 e = .met ↔ fulfilled check_0abbfd823baa_25 e :=
  met_iff check_0abbfd823baa_25 e
example : tests check_0abbfd823baa_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c569ba0640
原文节选
第十条（节选）　受理机构的工作人员，必须严格遵守调查纪律，
办理程度核对
-/
def check_b7a54b5d0b4a_10 : Rule := ⟨"受理机构的工作人员，", .quality, "严格", "遵守调查纪律"⟩
theorem rule_b7a54b5d0b4a_10 (e : Evidence) :
    review check_b7a54b5d0b4a_10 e = .met ↔ fulfilled check_b7a54b5d0b4a_10 e :=
  met_iff check_b7a54b5d0b4a_10 e
example : tests check_b7a54b5d0b4a_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第十五条（节选）　公路建设项目应当依法实行项目法人负责制度、招标投标制度、工程监理制度、合同管理制度和工程质量责任追究制度。
行动合法性核对
-/
def check_d932bb9df816_15 : Rule := ⟨"公路建设项目", .lawful, "依法", "实行项目法人负责制度、招标投标制度、工程监理制度、合同管理制度和工程质量责任追究制度"⟩
theorem rule_d932bb9df816_15 (e : Evidence) :
    review check_d932bb9df816_15 e = .met ↔ fulfilled check_d932bb9df816_15 e :=
  met_iff check_d932bb9df816_15 e
example : tests check_d932bb9df816_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第二十三条（节选）　司法鉴定机构应当统一受理办案机关的司法鉴定委托，
办理程度核对
-/
def check_081fce7e2528_23 : Rule := ⟨"司法鉴定机构", .quality, "统一", "受理办案机关的司法鉴定委托"⟩
theorem rule_081fce7e2528_23 (e : Evidence) :
    review check_081fce7e2528_23 e = .met ↔ fulfilled check_081fce7e2528_23 e :=
  met_iff check_081fce7e2528_23 e
example : tests check_081fce7e2528_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第二十八条（节选）　各级政府和有关部门、单位应当积极协助、配合。
办理程度核对
-/
def check_b507347d699a_28 : Rule := ⟨"各级政府和有关部门、单位", .quality, "积极", "协助、配合"⟩
theorem rule_b507347d699a_28 (e : Evidence) :
    review check_b507347d699a_28 e = .met ↔ fulfilled check_b507347d699a_28 e :=
  met_iff check_b507347d699a_28 e
example : tests check_b507347d699a_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第十六条（节选）　产生工业固体废物的建设项目，应当按照生态环境影响评价文件和项目设计要求配备建设相应的固体废物贮存设施。
行动与明示依据核对
-/
def check_6f3bf14badb0_16 : Rule := ⟨"产生工业固体废物的建设项目，", .reference, "按照生态环境影响评价文件和项目设计要求", "配备建设相应的固体废物贮存设施"⟩
theorem rule_6f3bf14badb0_16 (e : Evidence) :
    review check_6f3bf14badb0_16 e = .met ↔ fulfilled check_6f3bf14badb0_16 e :=
  met_iff check_6f3bf14badb0_16 e
example : tests check_6f3bf14badb0_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第五十二条（节选）　产生、收集、贮存、运输、利用、处置固体废物的单位相关信用信息，应当依法依规纳入全国信用信息共享平台。
行动合法性核对
-/
def check_6f3bf14badb0_52 : Rule := ⟨"产生、收集、贮存、运输、利用、处置固体废物的单位相关信用信息，", .lawful, "依法依规", "纳入全国信用信息共享平台"⟩
theorem rule_6f3bf14badb0_52 (e : Evidence) :
    review check_6f3bf14badb0_52 e = .met ↔ fulfilled check_6f3bf14badb0_52 e :=
  met_iff check_6f3bf14badb0_52 e
example : tests check_6f3bf14badb0_52 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第四十六条（节选）　省人民政府按照国家有关规定负责农村商业银行、农村合作银行、农村信用社等农村合作金融机构的风险处置工作，所在地设区的市、县（市、区）人民政府应当按照省人民政府的要求做好相关工作。
行动与明示依据核对
-/
def check_7c3dff007c0a_46 : Rule := ⟨"省人民政府按照国家有关规定负责农村商业银行、农村合作银行、农村信用社等农村合作金融机构的风险处置工作，所在地设区的市、县（市、区）人民政府", .reference, "按照省人民政府的要求", "做好相关工作"⟩
theorem rule_7c3dff007c0a_46 (e : Evidence) :
    review check_7c3dff007c0a_46 e = .met ↔ fulfilled check_7c3dff007c0a_46 e :=
  met_iff check_7c3dff007c0a_46 e
example : tests check_7c3dff007c0a_46 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第八条（节选）　新闻媒体应当适时开展地质灾害防治公益性宣传。
行动时效性核对
-/
def check_370b732889c7_8 : Rule := ⟨"新闻媒体", .timing, "适时", "开展地质灾害防治公益性宣传"⟩
theorem rule_370b732889c7_8 (e : Evidence) :
    review check_370b732889c7_8 e = .met ↔ fulfilled check_370b732889c7_8 e :=
  met_iff check_370b732889c7_8 e
example : tests check_370b732889c7_8 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第十四条（节选）　编制和实施土地利用总体规划、矿产资源规划、移民搬迁规划以及水利、交通、能源等重大建设工程项目规划，应当充分考虑地质灾害防治要求，
办理程度核对
-/
def check_370b732889c7_14 : Rule := ⟨"编制和实施土地利用总体规划、矿产资源规划、移民搬迁规划以及水利、交通、能源等重大建设工程项目规划，", .quality, "充分", "考虑地质灾害防治要求"⟩
theorem rule_370b732889c7_14 (e : Evidence) :
    review check_370b732889c7_14 e = .met ↔ fulfilled check_370b732889c7_14 e :=
  met_iff check_370b732889c7_14 e
example : tests check_370b732889c7_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第三十八条（节选）　公共事业用水，应当优先使用中水。
行动优先性核对
-/
def check_d676c5667999_38 : Rule := ⟨"公共事业用水，", .priority, "优先", "使用中水"⟩
theorem rule_d676c5667999_38 (e : Evidence) :
    review check_d676c5667999_38 e = .met ↔ fulfilled check_d676c5667999_38 e :=
  met_iff check_d676c5667999_38 e
example : tests check_d676c5667999_38 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第二十七条（节选）　城乡规划的实施，应当合理确定建设规模和时序，
办理程度核对
-/
def check_ec7ce2025d74_27 : Rule := ⟨"城乡规划的实施，", .quality, "合理", "确定建设规模和时序"⟩
theorem rule_ec7ce2025d74_27 (e : Evidence) :
    review check_ec7ce2025d74_27 e = .met ↔ fulfilled check_ec7ce2025d74_27 e :=
  met_iff check_ec7ce2025d74_27 e
example : tests check_ec7ce2025d74_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第十五条（节选）　市容环境卫生责任人应当按照要求履行责任。
行动与明示依据核对
-/
def check_2e08932e9c88_15 : Rule := ⟨"市容环境卫生责任人", .reference, "按照要求", "履行责任"⟩
theorem rule_2e08932e9c88_15 (e : Evidence) :
    review check_2e08932e9c88_15 e = .met ↔ fulfilled check_2e08932e9c88_15 e :=
  met_iff check_2e08932e9c88_15 e
example : tests check_2e08932e9c88_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第十七条（节选）　企业因破产、解散以及其他原因宣布终止的，在清算财产时，应当依法向社会保险经办机构支付应缴纳的职工基本养老保险费。
行动合法性核对
-/
def check_2445d4f8a228_17 : Rule := ⟨"企业因破产、解散以及其他原因宣布终止的，在清算财产时，", .lawful, "依法", "向社会保险经办机构支付应缴纳的职工基本养老保险费"⟩
theorem rule_2445d4f8a228_17 (e : Evidence) :
    review check_2445d4f8a228_17 e = .met ↔ fulfilled check_2445d4f8a228_17 e :=
  met_iff check_2445d4f8a228_17 e
example : tests check_2445d4f8a228_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第十二条（节选）　新建、扩建、改建的建设项目，应当依法进行生态环境影响评价。
行动合法性核对
-/
def check_580eaeaf8397_12 : Rule := ⟨"新建、扩建、改建的建设项目，", .lawful, "依法", "进行生态环境影响评价"⟩
theorem rule_580eaeaf8397_12 (e : Evidence) :
    review check_580eaeaf8397_12 e = .met ↔ fulfilled check_580eaeaf8397_12 e :=
  met_iff check_580eaeaf8397_12 e
example : tests check_580eaeaf8397_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第十五条（节选）　向大气排放污染物的企业事业单位和其他生产经营者，应当依法缴纳环境保护税。
行动合法性核对
-/
def check_580eaeaf8397_15 : Rule := ⟨"向大气排放污染物的企业事业单位和其他生产经营者，", .lawful, "依法", "缴纳环境保护税"⟩
theorem rule_580eaeaf8397_15 (e : Evidence) :
    review check_580eaeaf8397_15 e = .met ↔ fulfilled check_580eaeaf8397_15 e :=
  met_iff check_580eaeaf8397_15 e
example : tests check_580eaeaf8397_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第二十一条（节选）　生活困难的见义勇为人员及其家庭，应当按照有关规定纳入当地最低生活保障。
行动与明示依据核对
-/
def check_4ca281ff9f8d_21 : Rule := ⟨"生活困难的见义勇为人员及其家庭，", .reference, "按照有关规定", "纳入当地最低生活保障"⟩
theorem rule_4ca281ff9f8d_21 (e : Evidence) :
    review check_4ca281ff9f8d_21 e = .met ↔ fulfilled check_4ca281ff9f8d_21 e :=
  met_iff check_4ca281ff9f8d_21 e
example : tests check_4ca281ff9f8d_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文节选
第九条（节选）　承包方应当依法保护和合理利用土地，
行动合法性核对
-/
def check_f9e96bf302b1_9 : Rule := ⟨"承包方", .lawful, "依法", "保护和合理利用土地"⟩
theorem rule_f9e96bf302b1_9 (e : Evidence) :
    review check_f9e96bf302b1_9 e = .met ↔ fulfilled check_f9e96bf302b1_9 e :=
  met_iff check_f9e96bf302b1_9 e
example : tests check_f9e96bf302b1_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第七条（节选）　农民专业合作社应当依法开展生产经营活动，
行动合法性核对
-/
def check_b9076149f48b_7 : Rule := ⟨"农民专业合作社", .lawful, "依法", "开展生产经营活动"⟩
theorem rule_b9076149f48b_7 (e : Evidence) :
    review check_b9076149f48b_7 e = .met ↔ fulfilled check_b9076149f48b_7 e :=
  met_iff check_b9076149f48b_7 e
example : tests check_b9076149f48b_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第十一条（节选）　未成年人的监护人应当依法履行监护职责，
行动合法性核对
-/
def check_9820746e7b81_11 : Rule := ⟨"未成年人的监护人", .lawful, "依法", "履行监护职责"⟩
theorem rule_9820746e7b81_11 (e : Evidence) :
    review check_9820746e7b81_11 e = .met ↔ fulfilled check_9820746e7b81_11 e :=
  met_iff check_9820746e7b81_11 e
example : tests check_9820746e7b81_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第二十二条（节选）　机场、火车站、汽车客运站、大型商场、旅游景点等公共场所应当按照规定配备母婴室、第三卫生间，
行动与明示依据核对
-/
def check_14f4b20b85f3_22 : Rule := ⟨"机场、火车站、汽车客运站、大型商场、旅游景点等公共场所", .reference, "按照规定", "配备母婴室、第三卫生间"⟩
theorem rule_14f4b20b85f3_22 (e : Evidence) :
    review check_14f4b20b85f3_22 e = .met ↔ fulfilled check_14f4b20b85f3_22 e :=
  met_iff check_14f4b20b85f3_22 e
example : tests check_14f4b20b85f3_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第三十二条（节选）　互联网平台企业在制定平台进入退出、订单分配、订单完成时长、抽成报酬、工作时间、奖惩等直接涉及劳动者权益的制度规则和平台算法时，应当充分听取妇女组织和女性劳动者意见建议，
办理程度核对
-/
def check_14f4b20b85f3_32 : Rule := ⟨"互联网平台企业在制定平台进入退出、订单分配、订单完成时长、抽成报酬、工作时间、奖惩等直接涉及劳动者权益的制度规则和平台算法时，", .quality, "充分", "听取妇女组织和女性劳动者意见建议"⟩
theorem rule_14f4b20b85f3_32 (e : Evidence) :
    review check_14f4b20b85f3_32 e = .met ↔ fulfilled check_14f4b20b85f3_32 e :=
  met_iff check_14f4b20b85f3_32 e
example : tests check_14f4b20b85f3_32 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第二十五条（节选）　工会和人力资源社会保障、交通运输、市场监督管理、邮政、网信等部门和单位应当按照职责推动平台企业、平台用工合作企业建立健全协商机制，
行动与明示依据核对
-/
def check_1e5dcf0eaa52_25 : Rule := ⟨"工会和人力资源社会保障、交通运输、市场监督管理、邮政、网信等部门和单位", .reference, "按照职责", "推动平台企业、平台用工合作企业建立健全协商机制"⟩
theorem rule_1e5dcf0eaa52_25 (e : Evidence) :
    review check_1e5dcf0eaa52_25 e = .met ↔ fulfilled check_1e5dcf0eaa52_25 e :=
  met_iff check_1e5dcf0eaa52_25 e
example : tests check_1e5dcf0eaa52_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第十四条（节选）　慈善组织应当依法履行信息公开义务，
行动合法性核对
-/
def check_ede803ddb212_14 : Rule := ⟨"慈善组织", .lawful, "依法", "履行信息公开义务"⟩
theorem rule_ede803ddb212_14 (e : Evidence) :
    review check_ede803ddb212_14 e = .met ↔ fulfilled check_ede803ddb212_14 e :=
  met_iff check_ede803ddb212_14 e
example : tests check_ede803ddb212_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第二十二条（节选）　合作开展公开募捐的，合作双方应当依法签订书面协议，
行动合法性核对
-/
def check_ede803ddb212_22 : Rule := ⟨"合作开展公开募捐的，合作双方", .lawful, "依法", "签订书面协议"⟩
theorem rule_ede803ddb212_22 (e : Evidence) :
    review check_ede803ddb212_22 e = .met ↔ fulfilled check_ede803ddb212_22 e :=
  met_iff check_ede803ddb212_22 e
example : tests check_ede803ddb212_22 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第三十二条（节选）　养犬人、养犬单位应当妥善管理饲养犬只，
办理程度核对
-/
def check_22c5cd8c48b6_32 : Rule := ⟨"养犬人、养犬单位", .quality, "妥善", "管理饲养犬只"⟩
theorem rule_22c5cd8c48b6_32 (e : Evidence) :
    review check_22c5cd8c48b6_32 e = .met ↔ fulfilled check_22c5cd8c48b6_32 e :=
  met_iff check_22c5cd8c48b6_32 e
example : tests check_22c5cd8c48b6_32 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第二十条（节选）　母婴保健服务机构对所接生的新生儿，应当按照有关规定出具出生医学证明。
行动与明示依据核对
-/
def check_9bcc500c60e1_20 : Rule := ⟨"母婴保健服务机构对所接生的新生儿，", .reference, "按照有关规定", "出具出生医学证明"⟩
theorem rule_9bcc500c60e1_20 (e : Evidence) :
    review check_9bcc500c60e1_20 e = .met ↔ fulfilled check_9bcc500c60e1_20 e :=
  met_iff check_9bcc500c60e1_20 e
example : tests check_9bcc500c60e1_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第三十六条（节选）　从事母婴保健工作的人员应当严格遵守职业道德，
办理程度核对
-/
def check_9bcc500c60e1_36 : Rule := ⟨"从事母婴保健工作的人员", .quality, "严格", "遵守职业道德"⟩
theorem rule_9bcc500c60e1_36 (e : Evidence) :
    review check_9bcc500c60e1_36 e = .met ↔ fulfilled check_9bcc500c60e1_36 e :=
  met_iff check_9bcc500c60e1_36 e
example : tests check_9bcc500c60e1_36 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a133e4312894
原文节选
第九条（节选）　县级以上人民政府应当严格落实耕地质量保护制度，
办理程度核对
-/
def check_835ba899f1a9_9 : Rule := ⟨"县级以上人民政府", .quality, "严格", "落实耕地质量保护制度"⟩
theorem rule_835ba899f1a9_9 (e : Evidence) :
    review check_835ba899f1a9_9 e = .met ↔ fulfilled check_835ba899f1a9_9 e :=
  met_iff check_835ba899f1a9_9 e
example : tests check_835ba899f1a9_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第十五条（节选）　会员依照《中国红十字会章程》，应当按规定缴纳会费，
行动与明示依据核对
-/
def check_16098ed68b90_15 : Rule := ⟨"会员依照《中国红十字会章程》，", .reference, "按规定", "缴纳会费"⟩
theorem rule_16098ed68b90_15 (e : Evidence) :
    review check_16098ed68b90_15 e = .met ↔ fulfilled check_16098ed68b90_15 e :=
  met_iff check_16098ed68b90_15 e
example : tests check_16098ed68b90_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第三十三条（节选）　县级以上红十字会应当依法设置独立账户和捐赠账户，
行动合法性核对
-/
def check_16098ed68b90_33 : Rule := ⟨"县级以上红十字会", .lawful, "依法", "设置独立账户和捐赠账户"⟩
theorem rule_16098ed68b90_33 (e : Evidence) :
    review check_16098ed68b90_33 e = .met ↔ fulfilled check_16098ed68b90_33 e :=
  met_iff check_16098ed68b90_33 e
example : tests check_16098ed68b90_33 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c510b105e5
原文节选
第三条（节选）　县级以上人民政府各业务主管部门、企业事业组织，应当根据统计任务的需要设置统计机构或在有关机构中配备统计人员，
行动与明示依据核对
-/
def check_6130e969ab9d_3 : Rule := ⟨"县级以上人民政府各业务主管部门、企业事业组织，", .reference, "根据统计任务的需要", "设置统计机构或在有关机构中配备统计人员"⟩
theorem rule_6130e969ab9d_3 (e : Evidence) :
    review check_6130e969ab9d_3 e = .met ↔ fulfilled check_6130e969ab9d_3 e :=
  met_iff check_6130e969ab9d_3 e
example : tests check_6130e969ab9d_3 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第十五条（节选）　用人单位应当按照国家有关规定保障赡养人年休假和探亲休假的权利。
行动与明示依据核对
-/
def check_d8db80da7842_15 : Rule := ⟨"用人单位", .reference, "按照国家有关规定", "保障赡养人年休假和探亲休假的权利"⟩
theorem rule_d8db80da7842_15 (e : Evidence) :
    review check_d8db80da7842_15 e = .met ↔ fulfilled check_d8db80da7842_15 e :=
  met_iff check_d8db80da7842_15 e
example : tests check_d8db80da7842_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第三十二条（节选）　电信部门应当优先提供防汛抗洪通信服务；
行动优先性核对
-/
def check_0fe6b905fee2_32 : Rule := ⟨"电信部门", .priority, "优先", "提供防汛抗洪通信服务"⟩
theorem rule_0fe6b905fee2_32 (e : Evidence) :
    review check_0fe6b905fee2_32 e = .met ↔ fulfilled check_0fe6b905fee2_32 e :=
  met_iff check_0fe6b905fee2_32 e
example : tests check_0fe6b905fee2_32 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第十五条（节选）　核定公布为省级以上文物保护单位的延安革命旧址，应当依法编制保护规划，
行动合法性核对
-/
def check_d3a5f625d69f_15 : Rule := ⟨"核定公布为省级以上文物保护单位的延安革命旧址，", .lawful, "依法", "编制保护规划"⟩
theorem rule_d3a5f625d69f_15 (e : Evidence) :
    review check_d3a5f625d69f_15 e = .met ↔ fulfilled check_d3a5f625d69f_15 e :=
  met_iff check_d3a5f625d69f_15 e
example : tests check_d3a5f625d69f_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第二十一条（节选）　在延安革命旧址建设控制地带内，新建、改建、扩建建筑物、构筑物的，应当依法履行报批手续，
行动合法性核对
-/
def check_d3a5f625d69f_21 : Rule := ⟨"在延安革命旧址建设控制地带内，新建、改建、扩建建筑物、构筑物的，", .lawful, "依法", "履行报批手续"⟩
theorem rule_d3a5f625d69f_21 (e : Evidence) :
    review check_d3a5f625d69f_21 e = .met ↔ fulfilled check_d3a5f625d69f_21 e :=
  met_iff check_d3a5f625d69f_21 e
example : tests check_d3a5f625d69f_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第五条（节选）　从事建筑产品的交易活动，应当依法签订书面合同。
行动合法性核对
-/
def check_7e62a9b07b49_5 : Rule := ⟨"从事建筑产品的交易活动，", .lawful, "依法", "签订书面合同"⟩
theorem rule_7e62a9b07b49_5 (e : Evidence) :
    review check_7e62a9b07b49_5 e = .met ↔ fulfilled check_7e62a9b07b49_5 e :=
  met_iff check_7e62a9b07b49_5 e
example : tests check_7e62a9b07b49_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第五条（节选）　从事建设工程活动，应当严格执行基本建设程序，
办理程度核对
-/
def check_942a65b11222_5 : Rule := ⟨"从事建设工程活动，", .quality, "严格", "执行基本建设程序"⟩
theorem rule_942a65b11222_5 (e : Evidence) :
    review check_942a65b11222_5 e = .met ↔ fulfilled check_942a65b11222_5 e :=
  met_iff check_942a65b11222_5 e
example : tests check_942a65b11222_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第二十三条（节选）　勘察单位应当按照法律、法规和工程建设技术标准进行勘察，
行动与明示依据核对
-/
def check_942a65b11222_23 : Rule := ⟨"勘察单位", .reference, "按照法律、法规和工程建设技术标准", "进行勘察"⟩
theorem rule_942a65b11222_23 (e : Evidence) :
    review check_942a65b11222_23 e = .met ↔ fulfilled check_942a65b11222_23 e :=
  met_iff check_942a65b11222_23 e
example : tests check_942a65b11222_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第三十二条（节选）　新兵因身体、政治等原因被部队作退回处理的，县级以上人民政府征兵办公室应当按照规定办理退兵。
行动与明示依据核对
-/
def check_bdb3d05b3392_32 : Rule := ⟨"新兵因身体、政治等原因被部队作退回处理的，县级以上人民政府征兵办公室", .reference, "按照规定", "办理退兵"⟩
theorem rule_bdb3d05b3392_32 (e : Evidence) :
    review check_bdb3d05b3392_32 e = .met ↔ fulfilled check_bdb3d05b3392_32 e :=
  met_iff check_bdb3d05b3392_32 e
example : tests check_bdb3d05b3392_32 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第四十九条（节选）　省司法行政部门应当依法建立律师、律师事务所诚信信息系统，
行动合法性核对
-/
def check_90dd1051502b_49 : Rule := ⟨"省司法行政部门", .lawful, "依法", "建立律师、律师事务所诚信信息系统"⟩
theorem rule_90dd1051502b_49 (e : Evidence) :
    review check_90dd1051502b_49 e = .met ↔ fulfilled check_90dd1051502b_49 e :=
  met_iff check_90dd1051502b_49 e
example : tests check_90dd1051502b_49 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第三十七条（节选）　在志愿服务中，因志愿服务活动组织者的过错给志愿者造成损害的，志愿服务活动组织者应当依法承担损害赔偿责任。
行动合法性核对
-/
def check_9a8640773da2_37 : Rule := ⟨"在志愿服务中，因志愿服务活动组织者的过错给志愿者造成损害的，志愿服务活动组织者", .lawful, "依法", "承担损害赔偿责任"⟩
theorem rule_9a8640773da2_37 (e : Evidence) :
    review check_9a8640773da2_37 e = .met ↔ fulfilled check_9a8640773da2_37 e :=
  met_iff check_9a8640773da2_37 e
example : tests check_9a8640773da2_37 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第三十三条（节选）　省旅游行政主管部门和市场监督管理部门，应当依法组织制定旅游业地方标准，
行动合法性核对
-/
def check_115f71d614de_33 : Rule := ⟨"省旅游行政主管部门和市场监督管理部门，", .lawful, "依法", "组织制定旅游业地方标准"⟩
theorem rule_115f71d614de_33 (e : Evidence) :
    review check_115f71d614de_33 e = .met ↔ fulfilled check_115f71d614de_33 e :=
  met_iff check_115f71d614de_33 e
example : tests check_115f71d614de_33 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e456ce3a3b45
原文节选
第十四条（节选）　各级机关应当按照本级标准配置办公设备和家具。
行动与明示依据核对
-/
def check_c400b3f14503_14 : Rule := ⟨"各级机关", .reference, "按照本级标准", "配置办公设备和家具"⟩
theorem rule_c400b3f14503_14 (e : Evidence) :
    review check_c400b3f14503_14 e = .met ↔ fulfilled check_c400b3f14503_14 e :=
  met_iff check_c400b3f14503_14 e
example : tests check_c400b3f14503_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第十八条（节选）　基干民兵外出三十天以上的，应当按规定履行请假手续，
行动与明示依据核对
-/
def check_44d0d7093bf8_18 : Rule := ⟨"基干民兵外出三十天以上的，", .reference, "按规定", "履行请假手续"⟩
theorem rule_44d0d7093bf8_18 (e : Evidence) :
    review check_44d0d7093bf8_18 e = .met ↔ fulfilled check_44d0d7093bf8_18 e :=
  met_iff check_44d0d7093bf8_18 e
example : tests check_44d0d7093bf8_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd1ac64b6f08
原文节选
第十条（节选）　县（市、区）人民代表大会常务委员会有关工作机构和乡（镇）人民代表大会主席团应当主动参与民生实事项目征集工作，
办理程度核对
-/
def check_5eb254539494_10 : Rule := ⟨"县（市、区）人民代表大会常务委员会有关工作机构和乡（镇）人民代表大会主席团", .quality, "主动", "参与民生实事项目征集工作"⟩
theorem rule_5eb254539494_10 (e : Evidence) :
    review check_5eb254539494_10 e = .met ↔ fulfilled check_5eb254539494_10 e :=
  met_iff check_5eb254539494_10 e
example : tests check_5eb254539494_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第三十五条（节选）　供电、供气、供热、供水等单位应当按照规定报送纳入能源资源消耗统计对象的民用建筑的用电、用气、用热、用水等结算数据。
行动与明示依据核对
-/
def check_60dc079f50f2_35 : Rule := ⟨"供电、供气、供热、供水等单位", .reference, "按照规定", "报送纳入能源资源消耗统计对象的民用建筑的用电、用气、用热、用水等结算数据"⟩
theorem rule_60dc079f50f2_35 (e : Evidence) :
    review check_60dc079f50f2_35 e = .met ↔ fulfilled check_60dc079f50f2_35 e :=
  met_iff check_60dc079f50f2_35 e
example : tests check_60dc079f50f2_35 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文节选
第二十四条（节选）　承担气候可行性论证的机构及其人员应当依法履行职责，
行动合法性核对
-/
def check_d97334135891_24 : Rule := ⟨"承担气候可行性论证的机构及其人员", .lawful, "依法", "履行职责"⟩
theorem rule_d97334135891_24 (e : Evidence) :
    review check_d97334135891_24 e = .met ↔ fulfilled check_d97334135891_24 e :=
  met_iff check_d97334135891_24 e
example : tests check_d97334135891_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文节选
第二十七条（节选）　县级以上人民政府在经济社会发展过程中，应当充分考虑生态环境和气候资源承载力，
办理程度核对
-/
def check_d97334135891_27 : Rule := ⟨"县级以上人民政府在经济社会发展过程中，", .quality, "充分", "考虑生态环境和气候资源承载力"⟩
theorem rule_d97334135891_27 (e : Evidence) :
    review check_d97334135891_27 e = .met ↔ fulfilled check_d97334135891_27 e :=
  met_iff check_d97334135891_27 e
example : tests check_d97334135891_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第六条（节选）　省和汉江、丹江流域设区的市、县（市、区）发展改革、自然资源、住房城乡建设、卫生健康、水利、农业农村、应急管理、林业、市场监督管理等主管部门，应当按照各自职责做好水污染防治工作。
行动与明示依据核对
-/
def check_57107dad1d56_6 : Rule := ⟨"省和汉江、丹江流域设区的市、县（市、区）发展改革、自然资源、住房城乡建设、卫生健康、水利、农业农村、应急管理、林业、市场监督管理等主管部门，", .reference, "按照各自职责", "做好水污染防治工作"⟩
theorem rule_57107dad1d56_6 (e : Evidence) :
    review check_57107dad1d56_6 e = .met ↔ fulfilled check_57107dad1d56_6 e :=
  met_iff check_57107dad1d56_6 e
example : tests check_57107dad1d56_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第十四条（节选）　律师事务所、基层法律服务所、律师、基层法律服务工作者应当依法参与法律援助工作，
行动合法性核对
-/
def check_2567c2f6331b_14 : Rule := ⟨"律师事务所、基层法律服务所、律师、基层法律服务工作者", .lawful, "依法", "参与法律援助工作"⟩
theorem rule_2567c2f6331b_14 (e : Evidence) :
    review check_2567c2f6331b_14 e = .met ↔ fulfilled check_2567c2f6331b_14 e :=
  met_iff check_2567c2f6331b_14 e
example : tests check_2567c2f6331b_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第五条（节选）　县级以上人民政府市场监督管理、发展和改革、住房和城乡建设、交通运输、商务、文化和旅游、卫生健康、广播电视、通信等有关行政主管部门应当依法加强对经营者的监督，
行动合法性核对
-/
def check_79513a30ca8f_5 : Rule := ⟨"县级以上人民政府市场监督管理、发展和改革、住房和城乡建设、交通运输、商务、文化和旅游、卫生健康、广播电视、通信等有关行政主管部门", .lawful, "依法", "加强对经营者的监督"⟩
theorem rule_79513a30ca8f_5 (e : Evidence) :
    review check_79513a30ca8f_5 e = .met ↔ fulfilled check_79513a30ca8f_5 e :=
  met_iff check_79513a30ca8f_5 e
example : tests check_79513a30ca8f_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第七十四条（节选）　发生火灾的单位和相关人员应当按照消防救援部门的要求保护现场，
行动与明示依据核对
-/
def check_a983eb2c3aed_74 : Rule := ⟨"发生火灾的单位和相关人员", .reference, "按照消防救援部门的要求", "保护现场"⟩
theorem rule_a983eb2c3aed_74 (e : Evidence) :
    review check_a983eb2c3aed_74 e = .met ↔ fulfilled check_a983eb2c3aed_74 e :=
  met_iff check_a983eb2c3aed_74 e
example : tests check_a983eb2c3aed_74 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第八条（节选）　各级河长应当依法履行河长职责，
行动合法性核对
-/
def check_872bf1468634_8 : Rule := ⟨"各级河长", .lawful, "依法", "履行河长职责"⟩
theorem rule_872bf1468634_8 (e : Evidence) :
    review check_872bf1468634_8 e = .met ↔ fulfilled check_872bf1468634_8 e :=
  met_iff check_872bf1468634_8 e
example : tests check_872bf1468634_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第三十三条（节选）　沿黄湿地的保护应当严格执行黄河保护法的有关规定，
办理程度核对
-/
def check_ec8e9484c4d5_33 : Rule := ⟨"沿黄湿地的保护", .quality, "严格", "执行黄河保护法的有关规定"⟩
theorem rule_ec8e9484c4d5_33 (e : Evidence) :
    review check_ec8e9484c4d5_33 e = .met ↔ fulfilled check_ec8e9484c4d5_33 e :=
  met_iff check_ec8e9484c4d5_33 e
example : tests check_ec8e9484c4d5_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第四十二条（节选）　县级以上人民政府组织开展湿地保护修复，应当充分考虑水资源禀赋条件和承载能力，
办理程度核对
-/
def check_ec8e9484c4d5_42 : Rule := ⟨"县级以上人民政府组织开展湿地保护修复，", .quality, "充分", "考虑水资源禀赋条件和承载能力"⟩
theorem rule_ec8e9484c4d5_42 (e : Evidence) :
    review check_ec8e9484c4d5_42 e = .met ↔ fulfilled check_ec8e9484c4d5_42 e :=
  met_iff check_ec8e9484c4d5_42 e
example : tests check_ec8e9484c4d5_42 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第八条（节选）　省、榆林市、神木市人民政府应当妥善处理经济建设、社会发展与石峁遗址保护的关系；
办理程度核对
-/
def check_e26d9d33de57_8 : Rule := ⟨"省、榆林市、神木市人民政府", .quality, "妥善", "处理经济建设、社会发展与石峁遗址保护的关系"⟩
theorem rule_e26d9d33de57_8 (e : Evidence) :
    review check_e26d9d33de57_8 e = .met ↔ fulfilled check_e26d9d33de57_8 e :=
  met_iff check_e26d9d33de57_8 e
example : tests check_e26d9d33de57_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第三条（节选）　开采矿产资源，必须依法缴纳资源税和资源补偿费。
行动合法性核对
-/
def check_eca64a133a9b_3 : Rule := ⟨"开采矿产资源，", .lawful, "依法", "缴纳资源税和资源补偿费"⟩
theorem rule_eca64a133a9b_3 (e : Evidence) :
    review check_eca64a133a9b_3 e = .met ↔ fulfilled check_eca64a133a9b_3 e :=
  met_iff check_eca64a133a9b_3 e
example : tests check_eca64a133a9b_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第十五条（节选）　中标人应当依法缴纳探矿权使用费、探矿权价款，
行动合法性核对
-/
def check_eca64a133a9b_15 : Rule := ⟨"中标人", .lawful, "依法", "缴纳探矿权使用费、探矿权价款"⟩
theorem rule_eca64a133a9b_15 (e : Evidence) :
    review check_eca64a133a9b_15 e = .met ↔ fulfilled check_eca64a133a9b_15 e :=
  met_iff check_eca64a133a9b_15 e
example : tests check_eca64a133a9b_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第二十九条（节选）　中标人应当依法缴纳采矿权使用费、采矿权价款，
行动合法性核对
-/
def check_eca64a133a9b_29 : Rule := ⟨"中标人", .lawful, "依法", "缴纳采矿权使用费、采矿权价款"⟩
theorem rule_eca64a133a9b_29 (e : Evidence) :
    review check_eca64a133a9b_29 e = .met ↔ fulfilled check_eca64a133a9b_29 e :=
  met_iff check_eca64a133a9b_29 e
example : tests check_eca64a133a9b_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第二十六条（节选）　农业科研、教学单位和农业高新技术产业示范区应当充分发挥科技优势和示范基地的辐射作用，
办理程度核对
-/
def check_e3264b2340ff_26 : Rule := ⟨"农业科研、教学单位和农业高新技术产业示范区", .quality, "充分", "发挥科技优势和示范基地的辐射作用"⟩
theorem rule_e3264b2340ff_26 (e : Evidence) :
    review check_e3264b2340ff_26 e = .met ↔ fulfilled check_e3264b2340ff_26 e :=
  met_iff check_e3264b2340ff_26 e
example : tests check_e3264b2340ff_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第五十二条（节选）　承担财政性资金设立的科学技术项目的单位和项目负责人应当全面履行项目合同约定义务，
办理程度核对
-/
def check_44af9bd304ee_52 : Rule := ⟨"承担财政性资金设立的科学技术项目的单位和项目负责人", .quality, "全面", "履行项目合同约定义务"⟩
theorem rule_44af9bd304ee_52 (e : Evidence) :
    review check_44af9bd304ee_52 e = .met ↔ fulfilled check_44af9bd304ee_52 e :=
  met_iff check_44af9bd304ee_52 e
example : tests check_44af9bd304ee_52 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第十三条（节选）　征收农村集体所有土地，应当依法给予补偿。
行动合法性核对
-/
def check_b8971c3d0208_13 : Rule := ⟨"征收农村集体所有土地，", .lawful, "依法", "给予补偿"⟩
theorem rule_b8971c3d0208_13 (e : Evidence) :
    review check_b8971c3d0208_13 e = .met ↔ fulfilled check_b8971c3d0208_13 e :=
  met_iff check_b8971c3d0208_13 e
example : tests check_b8971c3d0208_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文节选
第十二条（节选）　计划用水单位应当按照国家和本省有关规定提出用水计划建议，
行动与明示依据核对
-/
def check_d0ebfe740a93_12 : Rule := ⟨"计划用水单位", .reference, "按照国家和本省有关规定", "提出用水计划建议"⟩
theorem rule_d0ebfe740a93_12 (e : Evidence) :
    review check_d0ebfe740a93_12 e = .met ↔ fulfilled check_d0ebfe740a93_12 e :=
  met_iff check_d0ebfe740a93_12 e
example : tests check_d0ebfe740a93_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文节选
第二十八条（节选）　工业生产、城市绿化、道路清扫、车辆冲洗、建筑施工以及生态景观等用水，应当优先使用符合标准要求的再生水。
行动优先性核对
-/
def check_d0ebfe740a93_28 : Rule := ⟨"工业生产、城市绿化、道路清扫、车辆冲洗、建筑施工以及生态景观等用水，", .priority, "优先", "使用符合标准要求的再生水"⟩
theorem rule_d0ebfe740a93_28 (e : Evidence) :
    review check_d0ebfe740a93_28 e = .met ↔ fulfilled check_d0ebfe740a93_28 e :=
  met_iff check_d0ebfe740a93_28 e
example : tests check_d0ebfe740a93_28 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第四十五条（节选）　电网、热网等管理部门应当优先安排能源转换效率高的企业所生产的电能、热能上网销售。
行动优先性核对
-/
def check_4c1341e9c87e_45 : Rule := ⟨"电网、热网等管理部门", .priority, "优先", "安排能源转换效率高的企业所生产的电能、热能上网销售"⟩
theorem rule_4c1341e9c87e_45 (e : Evidence) :
    review check_4c1341e9c87e_45 e = .met ↔ fulfilled check_4c1341e9c87e_45 e :=
  met_iff check_4c1341e9c87e_45 e
example : tests check_4c1341e9c87e_45 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第十三条（节选）　黄帝陵保护区域内的文化遗产、古树名木以及黄帝陵的历史风貌和周边自然环境应当依法予以保护。
行动合法性核对
-/
def check_8a1329c7f4f4_13 : Rule := ⟨"黄帝陵保护区域内的文化遗产、古树名木以及黄帝陵的历史风貌和周边自然环境", .lawful, "依法", "予以保护"⟩
theorem rule_8a1329c7f4f4_13 (e : Evidence) :
    review check_8a1329c7f4f4_13 e = .met ↔ fulfilled check_8a1329c7f4f4_13 e :=
  met_iff check_8a1329c7f4f4_13 e
example : tests check_8a1329c7f4f4_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第十七条（节选）　黄帝陵建设控制地带的建筑物、构筑物应当依法履行相应的报批程序，
行动合法性核对
-/
def check_8a1329c7f4f4_17 : Rule := ⟨"黄帝陵建设控制地带的建筑物、构筑物", .lawful, "依法", "履行相应的报批程序"⟩
theorem rule_8a1329c7f4f4_17 (e : Evidence) :
    review check_8a1329c7f4f4_17 e = .met ↔ fulfilled check_8a1329c7f4f4_17 e :=
  met_iff check_8a1329c7f4f4_17 e
example : tests check_8a1329c7f4f4_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
