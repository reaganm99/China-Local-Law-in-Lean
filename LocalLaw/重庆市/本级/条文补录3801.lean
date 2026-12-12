import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第七条（节选）　工会、共青团、妇联、残联、红十字会、科协等社会团体和老年人组织、社工组织、慈善组织、志愿服务组织等社会组织，应当根据章程或者职责，开展养老服务有关工作。
办理依据核对
-/
def check_d1e863f783fb_7 : Rule := ⟨"工会、共青团、妇联、残联、红十字会、科协等社会团体和老年人组织、社工组织、慈善组织、志愿服务组织等社会组织，", none, .basedOn, "章程或者职责",
    "章程或者职责", [], some "开展养老服务有关工作"⟩
theorem rule_d1e863f783fb_7 (e : Evidence) :
    review check_d1e863f783fb_7 e = .unmet ↔ gap check_d1e863f783fb_7 e :=
  gap_iff check_d1e863f783fb_7 e
example : tests check_d1e863f783fb_7 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第十条（节选）　高标准农田建设和农村土地综合整治涉及农田基础条件整治方面的标准应当满足宜机化要求。
符合要求核对
-/
def check_546193f402a3_10 : Rule := ⟨"高标准农田建设和农村土地综合整治涉及农田基础条件整治方面的标准", none, .matchRule, "宜机化要求",
    "宜机化要求", [], none⟩
theorem rule_546193f402a3_10 (e : Evidence) :
    review check_546193f402a3_10 e = .unmet ↔ gap check_546193f402a3_10 e :=
  gap_iff check_546193f402a3_10 e
example : tests check_546193f402a3_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《重庆市农村初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9
原文节选
第三条（节选）　实施农村初级卫生保健应当坚持政府领导、部门配合、分级负责、社会支持、人人参与和社会效益为主的原则。
原则适用核对
-/
def check_d6e6436cdffa_3 : Rule := ⟨"实施农村初级卫生保健", none, .principle, "政府领导、部门配合、分级负责、社会支持、人人参与和社会效益为主的原则",
    "政府领导、部门配合、分级负责、社会支持、人人参与和社会效益为主的原则", [], none⟩
theorem rule_d6e6436cdffa_3 (e : Evidence) :
    review check_d6e6436cdffa_3 e = .unmet ↔ gap check_d6e6436cdffa_3 e :=
  gap_iff check_d6e6436cdffa_3 e
example : tests check_d6e6436cdffa_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第三条（节选）　房屋征收与补偿应当遵循决策民主、程序正当、结果公开、公平合理、及时补偿的原则。
原则适用核对
-/
def check_5ece454ddfa6_3 : Rule := ⟨"房屋征收与补偿", none, .principle, "决策民主、程序正当、结果公开、公平合理、及时补偿的原则",
    "决策民主、程序正当、结果公开、公平合理、及时补偿的原则", [], none⟩
theorem rule_5ece454ddfa6_3 (e : Evidence) :
    review check_5ece454ddfa6_3 e = .unmet ↔ gap check_5ece454ddfa6_3 e :=
  gap_iff check_5ece454ddfa6_3 e
example : tests check_5ece454ddfa6_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第四条（节选）　地质灾害防治应当坚持统筹规划、预防为主、避让优先、综合防治的原则。
原则适用核对
-/
def check_f7dc296989df_4 : Rule := ⟨"地质灾害防治", none, .principle, "统筹规划、预防为主、避让优先、综合防治的原则",
    "统筹规划、预防为主、避让优先、综合防治的原则", [], none⟩
theorem rule_f7dc296989df_4 (e : Evidence) :
    review check_f7dc296989df_4 e = .unmet ↔ gap check_f7dc296989df_4 e :=
  gap_iff check_f7dc296989df_4 e
example : tests check_f7dc296989df_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第四十三条（节选）　备用供水或者应急供水水质、水量应当符合城市应急供水的要求。
符合要求核对
-/
def check_53c41b5a7915_43 : Rule := ⟨"备用供水或者应急供水水质、水量", none, .matchRule, "城市应急供水的要求",
    "城市应急供水的要求", [], none⟩
theorem rule_53c41b5a7915_43 (e : Evidence) :
    review check_53c41b5a7915_43 e = .unmet ↔ gap check_53c41b5a7915_43 e :=
  gap_iff check_53c41b5a7915_43 e
example : tests check_53c41b5a7915_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第三条（节选）　本市各级国家机关、企业事业单位、社会团体、城乡基层群众性自治组织，应当依照有关法律、法规和本条例的规定，保障妇女的合法权益。
依规办理核对
-/
def check_9d665c54bbbc_3 : Rule := ⟨"本市各级国家机关、企业事业单位、社会团体、城乡基层群众性自治组织，", none, .applyRule, "有关法律、法规和本条例的规定",
    "有关法律、法规和本条例的规定", [], some "保障妇女的合法权益"⟩
theorem rule_9d665c54bbbc_3 (e : Evidence) :
    review check_9d665c54bbbc_3 e = .unmet ↔ gap check_9d665c54bbbc_3 e :=
  gap_iff check_9d665c54bbbc_3 e
example : tests check_9d665c54bbbc_3 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第五十八条（节选）　市、区县（自治县）人民代表大会各专门委员会和常务委员会工作机构，乡、民族乡、镇的人民代表大会主席团以及本市有关机关、组织应当按照代表要求，提供拟提议案或者建议、批评和意见涉及的法律、法规、政策等相关资料。
依规办理核对
-/
def check_a75e051f3c19_58 : Rule := ⟨"市、区县（自治县）人民代表大会各专门委员会和常务委员会工作机构，乡、民族乡、镇的人民代表大会主席团以及本市有关机关、组织", none, .applyRule, "代表要求",
    "代表要求", [], some "提供拟提议案或者建议、批评和意见涉及的法律、法规、政策等相关资料"⟩
theorem rule_a75e051f3c19_58 (e : Evidence) :
    review check_a75e051f3c19_58 e = .unmet ↔ gap check_a75e051f3c19_58 e :=
  gap_iff check_a75e051f3c19_58 e
example : tests check_a75e051f3c19_58 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第二条（节选）　在本市行政区域内与农业技术推广有关的单位和个人，必须遵守本办法。
遵守执行核对
-/
def check_103868b70616_2 : Rule := ⟨"在本市行政区域内与农业技术推广有关的单位和个人，", some "本市行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_103868b70616_2 (e : Evidence) :
    review check_103868b70616_2 e = .unmet ↔ gap check_103868b70616_2 e :=
  gap_iff check_103868b70616_2 e
example : tests check_103868b70616_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第二条（节选）　在本市行政区域内从事养殖、增殖和捕捞水生动物、水生植物等渔业生产活动及其相关的活动，必须遵守本办法。
遵守执行核对
-/
def check_d8770e9b5b00_2 : Rule := ⟨"在本市行政区域内从事养殖、增殖和捕捞水生动物、水生植物等渔业生产活动及其相关的活动，", some "本市行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_d8770e9b5b00_2 (e : Evidence) :
    review check_d8770e9b5b00_2 e = .unmet ↔ gap check_d8770e9b5b00_2 e :=
  gap_iff check_d8770e9b5b00_2 e
example : tests check_d8770e9b5b00_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db
原文节选
第二条（节选）　在本市行政区域内的公共道路和露天公共场所举行的集会、游行、示威，必须遵守《中华人民共和国集会游行示威法》及其实施条例和本办法。
遵守执行核对
-/
def check_bdcd4dad9c90_2 : Rule := ⟨"在本市行政区域内的公共道路和露天公共场所举行的集会、游行、示威，", some "本市行政区域内", .observe, "《中华人民共和国集会游行示威法》及其实施条例和本办法",
    "《中华人民共和国集会游行示威法》及其实施条例和本办法", [], none⟩
theorem rule_bdcd4dad9c90_2 (e : Evidence) :
    review check_bdcd4dad9c90_2 e = .unmet ↔ gap check_bdcd4dad9c90_2 e :=
  gap_iff check_bdcd4dad9c90_2 e
example : tests check_bdcd4dad9c90_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第三条（节选）　标准化工作应当坚持政府引导、市场驱动、社会参与、协同推进的原则。
原则适用核对
-/
def check_3439c55e06f6_3 : Rule := ⟨"标准化工作", none, .principle, "政府引导、市场驱动、社会参与、协同推进的原则",
    "政府引导、市场驱动、社会参与、协同推进的原则", [], none⟩
theorem rule_3439c55e06f6_3 (e : Evidence) :
    review check_3439c55e06f6_3 e = .unmet ↔ gap check_3439c55e06f6_3 e :=
  gap_iff check_3439c55e06f6_3 e
example : tests check_3439c55e06f6_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《重庆市气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb76ff3b109a
原文节选
第二条（节选）　在本市行政区域内从事气象探测、预报以及气象科技成果的使用和传播、气象灾害防御、气候资源开发利用和保护管理等活动，应当遵守本条例。
遵守执行核对
-/
def check_bedca01ab4e9_2 : Rule := ⟨"在本市行政区域内从事气象探测、预报以及气象科技成果的使用和传播、气象灾害防御、气候资源开发利用和保护管理等活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_bedca01ab4e9_2 (e : Evidence) :
    review check_bedca01ab4e9_2 e = .unmet ↔ gap check_bedca01ab4e9_2 e :=
  gap_iff check_bedca01ab4e9_2 e
example : tests check_bedca01ab4e9_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第三条（节选）　水污染防治应当坚持保护优先、预防为主、防治结合、综合治理、公众参与、损害担责的原则。
原则适用核对
-/
def check_a2ce1adef102_3 : Rule := ⟨"水污染防治", none, .principle, "保护优先、预防为主、防治结合、综合治理、公众参与、损害担责的原则",
    "保护优先、预防为主、防治结合、综合治理、公众参与、损害担责的原则", [], none⟩
theorem rule_a2ce1adef102_3 (e : Evidence) :
    review check_a2ce1adef102_3 e = .unmet ↔ gap check_a2ce1adef102_3 e :=
  gap_iff check_a2ce1adef102_3 e
example : tests check_a2ce1adef102_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第十五条（节选）　水污染防治设施应当符合经批准或者备案的生态环境影响评价文件的要求。
符合要求核对
-/
def check_a2ce1adef102_15 : Rule := ⟨"水污染防治设施", none, .matchRule, "经批准或者备案的生态环境影响评价文件的要求",
    "经批准或者备案的生态环境影响评价文件的要求", [], none⟩
theorem rule_a2ce1adef102_15 (e : Evidence) :
    review check_a2ce1adef102_15 e = .unmet ↔ gap check_a2ce1adef102_15 e :=
  gap_iff check_a2ce1adef102_15 e
example : tests check_a2ce1adef102_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文节选
第三条（节选）　在本市行政区域内从事液化气经营活动及其监督管理，应当遵守本条例。
遵守执行核对
-/
def check_cd55c1200222_3 : Rule := ⟨"在本市行政区域内从事液化气经营活动及其监督管理，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_cd55c1200222_3 (e : Evidence) :
    review check_cd55c1200222_3 e = .unmet ↔ gap check_cd55c1200222_3 e :=
  gap_iff check_cd55c1200222_3 e
example : tests check_cd55c1200222_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第六十九条（节选）　物业服务收费应当遵循合理、公开、费用与服务水平相适应的原则。
原则适用核对
-/
def check_53b44a05d5c7_69 : Rule := ⟨"物业服务收费", none, .principle, "合理、公开、费用与服务水平相适应的原则",
    "合理、公开、费用与服务水平相适应的原则", [], none⟩
theorem rule_53b44a05d5c7_69 (e : Evidence) :
    review check_53b44a05d5c7_69 e = .unmet ↔ gap check_53b44a05d5c7_69 e :=
  gap_iff check_53b44a05d5c7_69 e
example : tests check_53b44a05d5c7_69 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第三条（节选）　特种设备安全工作应当坚持安全第一、预防为主、节能环保、综合治理的原则。
原则适用核对
-/
def check_27101f8a98b3_3 : Rule := ⟨"特种设备安全工作", none, .principle, "安全第一、预防为主、节能环保、综合治理的原则",
    "安全第一、预防为主、节能环保、综合治理的原则", [], none⟩
theorem rule_27101f8a98b3_3 (e : Evidence) :
    review check_27101f8a98b3_3 e = .unmet ↔ gap check_27101f8a98b3_3 e :=
  gap_iff check_27101f8a98b3_3 e
example : tests check_27101f8a98b3_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文节选
第二条（节选）　在本市行政区域内从事电信以及与电信相关的活动，应当遵守本条例。
遵守执行核对
-/
def check_e02e0e62e5fa_2 : Rule := ⟨"在本市行政区域内从事电信以及与电信相关的活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_e02e0e62e5fa_2 (e : Evidence) :
    review check_e02e0e62e5fa_2 e = .unmet ↔ gap check_e02e0e62e5fa_2 e :=
  gap_iff check_e02e0e62e5fa_2 e
example : tests check_e02e0e62e5fa_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第四条（节选）　科普是公益事业，是全社会的共同任务，应当坚持政府主导、全民参与的原则。
原则适用核对
-/
def check_2d5068a3b091_4 : Rule := ⟨"科普是公益事业，是全社会的共同任务，", none, .principle, "政府主导、全民参与的原则",
    "政府主导、全民参与的原则", [], none⟩
theorem rule_2d5068a3b091_4 (e : Evidence) :
    review check_2d5068a3b091_4 e = .unmet ↔ gap check_2d5068a3b091_4 e :=
  gap_iff check_2d5068a3b091_4 e
example : tests check_2d5068a3b091_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第二条（节选）　凡在本市行政区域内的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_6a51f6bb66ea_2 : Rule := ⟨"凡在本市行政区域内的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_6a51f6bb66ea_2 (e : Evidence) :
    review check_6a51f6bb66ea_2 e = .unmet ↔ gap check_6a51f6bb66ea_2 e :=
  gap_iff check_6a51f6bb66ea_2 e
example : tests check_6a51f6bb66ea_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第三条（节选）　节能应当遵循政府引导、市场调节、科技推动、社会参与的原则。
原则适用核对
-/
def check_e23e4cd68bef_3 : Rule := ⟨"节能", none, .principle, "政府引导、市场调节、科技推动、社会参与的原则",
    "政府引导、市场调节、科技推动、社会参与的原则", [], none⟩
theorem rule_e23e4cd68bef_3 (e : Evidence) :
    review check_e23e4cd68bef_3 e = .unmet ↔ gap check_e23e4cd68bef_3 e :=
  gap_iff check_e23e4cd68bef_3 e
example : tests check_e23e4cd68bef_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第二条（节选）　在本市从事计量活动和对计量活动实施监督管理，应当遵守本条例。
遵守执行核对
-/
def check_450c84cac489_2 : Rule := ⟨"在本市从事计量活动和对计量活动实施监督管理，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_450c84cac489_2 (e : Evidence) :
    review check_450c84cac489_2 e = .unmet ↔ gap check_450c84cac489_2 e :=
  gap_iff check_450c84cac489_2 e
example : tests check_450c84cac489_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第二条（节选）　在本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_01e10a361e8c_2 : Rule := ⟨"在本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_01e10a361e8c_2 (e : Evidence) :
    review check_01e10a361e8c_2 e = .unmet ↔ gap check_01e10a361e8c_2 e :=
  gap_iff check_01e10a361e8c_2 e
example : tests check_01e10a361e8c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第二条（节选）　凡在本市行政区域内从事长江防护林体系规划、建设、保护、管理和经营利用活动，必须遵守本条例。
遵守执行核对
-/
def check_57f5748c07d4_2 : Rule := ⟨"凡在本市行政区域内从事长江防护林体系规划、建设、保护、管理和经营利用活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_57f5748c07d4_2 (e : Evidence) :
    review check_57f5748c07d4_2 e = .unmet ↔ gap check_57f5748c07d4_2 e :=
  gap_iff check_57f5748c07d4_2 e
example : tests check_57f5748c07d4_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文节选
第十二条（节选）　水库、油气田、核电站等重大建设工程的建设单位，应当按照国家规定或者强震动台网规划，建设专用地震监测台网或者强震动监测设施。
依规办理核对
-/
def check_552d0ab6a9d8_12 : Rule := ⟨"水库、油气田、核电站等重大建设工程的建设单位，", none, .applyRule, "国家规定或者强震动台网规划",
    "国家规定或者强震动台网规划", [], some "建设专用地震监测台网或者强震动监测设施"⟩
theorem rule_552d0ab6a9d8_12 (e : Evidence) :
    review check_552d0ab6a9d8_12 e = .unmet ↔ gap check_552d0ab6a9d8_12 e :=
  gap_iff check_552d0ab6a9d8_12 e
example : tests check_552d0ab6a9d8_12 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第五条（节选）　青年从事创业活动，应当遵守法律法规；
遵守执行核对
-/
def check_ea51b41c1ea1_5 : Rule := ⟨"青年从事创业活动，", none, .observe, "法律法规",
    "法律法规", [], none⟩
theorem rule_ea51b41c1ea1_5 (e : Evidence) :
    review check_ea51b41c1ea1_5 e = .unmet ↔ gap check_ea51b41c1ea1_5 e :=
  gap_iff check_ea51b41c1ea1_5 e
example : tests check_ea51b41c1ea1_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第三条（节选）　预算审查监督应当坚持全面规范、公开透明、突出重点、注重实效的原则。
原则适用核对
-/
def check_cba3fcc5f6a4_3 : Rule := ⟨"预算审查监督", none, .principle, "全面规范、公开透明、突出重点、注重实效的原则",
    "全面规范", ["公开透明", "突出重点", "注重实效"], none⟩
theorem rule_cba3fcc5f6a4_3 (e : Evidence) :
    review check_cba3fcc5f6a4_3 e = .unmet ↔ gap check_cba3fcc5f6a4_3 e :=
  gap_iff check_cba3fcc5f6a4_3 e
example : tests check_cba3fcc5f6a4_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当依照本条例和上级人民政府的规定，做好本辖区内食品小作坊和食品摊贩的监督管理工作。
依规办理核对
-/
def check_979be1d2888f_5 : Rule := ⟨"乡镇人民政府、街道办事处", none, .applyRule, "本条例和上级人民政府的规定",
    "本条例和上级人民政府的规定", [], some "做好本辖区内食品小作坊和食品摊贩的监督管理工作"⟩
theorem rule_979be1d2888f_5 (e : Evidence) :
    review check_979be1d2888f_5 e = .unmet ↔ gap check_979be1d2888f_5 e :=
  gap_iff check_979be1d2888f_5 e
example : tests check_979be1d2888f_5 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
