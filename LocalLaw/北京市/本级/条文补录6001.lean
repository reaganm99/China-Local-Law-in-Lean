import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《北京市人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f008e2d30
原文节选
第二条（节选）　本市一切组织和个人都必须尊重代表的权利，支持代表依法进行视察。
并列行动分别核对
-/
def check_18a44c7ae0a5_2 : Rule :=
  ⟨"本市一切组织和个人都必须", "尊重代表的权利", "", "支持代表依法进行视察", .must⟩
theorem rule_18a44c7ae0a5_2 (e : Evidence) :
    review check_18a44c7ae0a5_2 e = .met ↔ complete check_18a44c7ae0a5_2 e :=
  met_iff check_18a44c7ae0a5_2 e
example : tests check_18a44c7ae0a5_2 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第二十二条（节选）　个别人选因特殊情况在两次会议上不能提请任命的，提请人应当向市人大常委会主任会议说明，并最迟提请下一次市人大常委会会议任命。
同案两步履行核对
-/
def check_95b0e28bf0f0_22 : Rule :=
  ⟨"个别人选因特殊情况在两次会议上不能提请任命的，提请人应当", "向市人大常委会主任会议说明", "并", "最迟提请下一次市人大常委会会议任命", .must⟩
theorem rule_95b0e28bf0f0_22 (e : Evidence) :
    review check_95b0e28bf0f0_22 e = .met ↔ complete check_95b0e28bf0f0_22 e :=
  met_iff check_95b0e28bf0f0_22 e
example : tests check_95b0e28bf0f0_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第十八条（节选）　向常务委员会提出议案，应当采用书面形式，并同时提出议案文本和说明。
同案两步履行核对
-/
def check_69b9fa6a7fff_18 : Rule :=
  ⟨"向常务委员会提出议案，应当", "采用书面形式", "并", "同时提出议案文本和说明", .must⟩
theorem rule_69b9fa6a7fff_18 (e : Evidence) :
    review check_69b9fa6a7fff_18 e = .met ↔ complete check_69b9fa6a7fff_18 e :=
  met_iff check_69b9fa6a7fff_18 e
example : tests check_69b9fa6a7fff_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第七十六条（节选）　市人民政府提交的关于审计查出问题整改情况报告，应当重点反映审计查出突出问题的整改情况、整改效果、完善体制机制情况、未整改问题的原因和下一步举措等内容，并附审计查出突出问题的单项整改结果和详细整改清单。
同案两步履行核对
-/
def check_c1a93b6a9d2c_76 : Rule :=
  ⟨"市人民政府提交的关于审计查出问题整改情况报告，应当", "重点反映审计查出突出问题的整改情况、整改效果、完善体制机制情况、未整改问题的原因和下一步举措等内容", "并", "附审计查出突出问题的单项整改结果和详细整改清单", .must⟩
theorem rule_c1a93b6a9d2c_76 (e : Evidence) :
    review check_c1a93b6a9d2c_76 e = .met ↔ complete check_c1a93b6a9d2c_76 e :=
  met_iff check_c1a93b6a9d2c_76 e
example : tests check_c1a93b6a9d2c_76 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第八条（节选）　政府及有关部门应当接受社会监督员的监督，及时整改查实的问题。
并列行动分别核对
-/
def check_00d0640f5c72_8 : Rule :=
  ⟨"政府及有关部门应当", "接受社会监督员的监督", "", "及时整改查实的问题", .must⟩
theorem rule_00d0640f5c72_8 (e : Evidence) :
    review check_00d0640f5c72_8 e = .met ↔ complete check_00d0640f5c72_8 e :=
  met_iff check_00d0640f5c72_8 e
example : tests check_00d0640f5c72_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第三十三条（节选）　住房租赁企业发布房源信息、推荐房源应当真实、准确，同时注明企业信息和发布房源信息的从业人员信息；
同案两步履行核对
-/
def check_22d355d9b812_33 : Rule :=
  ⟨"住房租赁企业发布房源信息、推荐房源应当", "真实、准确", "同时", "注明企业信息和发布房源信息的从业人员信息", .must⟩
theorem rule_22d355d9b812_33 (e : Evidence) :
    review check_22d355d9b812_33 e = .met ↔ complete check_22d355d9b812_33 e :=
  met_iff check_22d355d9b812_33 e
example : tests check_22d355d9b812_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第三十条（节选）　私营企业和个体工商户应当遵守税收、质量、环境保护、安全生产等法律、法规，建立健全内部管理制度。
并列行动分别核对
-/
def check_30c186e41709_30 : Rule :=
  ⟨"私营企业和个体工商户应当", "遵守税收、质量、环境保护、安全生产等法律、法规", "", "建立健全内部管理制度", .must⟩
theorem rule_30c186e41709_30 (e : Evidence) :
    review check_30c186e41709_30 e = .met ↔ complete check_30c186e41709_30 e :=
  met_iff check_30c186e41709_30 e
example : tests check_30c186e41709_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第四十五条（节选）　游人应当文明游园、爱护公物、保护环境，不得影响和妨碍他人游览、休憩。
同案履行及禁止核对
-/
def check_ddf273c16e37_45 : Rule :=
  ⟨"游人应当", "文明游园、爱护公物、保护环境", "不得", "影响和妨碍他人游览、休憩", .mustNot⟩
theorem rule_ddf273c16e37_45 (e : Evidence) :
    review check_ddf273c16e37_45 e = .met ↔ complete check_ddf273c16e37_45 e :=
  met_iff check_ddf273c16e37_45 e
example : tests check_ddf273c16e37_45 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文节选
第二十四条（节选）　经营者应当配合行业主管部门的监督检查，不得拒绝和阻挠。
同案履行及禁止核对
-/
def check_490acade2619_24 : Rule :=
  ⟨"经营者应当", "配合行业主管部门的监督检查", "不得", "拒绝和阻挠", .mustNot⟩
theorem rule_490acade2619_24 (e : Evidence) :
    review check_490acade2619_24 e = .met ↔ complete check_490acade2619_24 e :=
  met_iff check_490acade2619_24 e
example : tests check_490acade2619_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第十六条（节选）　人民政府、监察委员会、人民法院、人民检察院对有关专门委员会或者常务委员会有关工作机构汇总整理的意见，应当研究处理并在专项工作报告中作出回应，明确意见采纳情况。
并列行动分别核对
-/
def check_40a96db71e92_16 : Rule :=
  ⟨"人民政府、监察委员会、人民法院、人民检察院对有关专门委员会或者常务委员会有关工作机构汇总整理的意见，应当", "研究处理并在专项工作报告中作出回应", "", "明确意见采纳情况", .must⟩
theorem rule_40a96db71e92_16 (e : Evidence) :
    review check_40a96db71e92_16 e = .met ↔ complete check_40a96db71e92_16 e :=
  met_iff check_40a96db71e92_16 e
example : tests check_40a96db71e92_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第十六条（节选）　公共场所标识应当以规范汉字为基本服务用字，不得单独使用外语；
同案履行及禁止核对
-/
def check_e7e0c051a5c6_16 : Rule :=
  ⟨"公共场所标识应当", "以规范汉字为基本服务用字", "不得", "单独使用外语", .mustNot⟩
theorem rule_e7e0c051a5c6_16 (e : Evidence) :
    review check_e7e0c051a5c6_16 e = .met ↔ complete check_e7e0c051a5c6_16 e :=
  met_iff check_e7e0c051a5c6_16 e
example : tests check_e7e0c051a5c6_16 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第五十七条（节选）　城市更新项目应当按照经审查通过的实施方案进行更新和经营利用，不得擅自改变用途、分割销售。
同案履行及禁止核对
-/
def check_491eeed24ef3_57 : Rule :=
  ⟨"城市更新项目应当", "按照经审查通过的实施方案进行更新和经营利用", "不得", "擅自改变用途、分割销售", .mustNot⟩
theorem rule_491eeed24ef3_57 (e : Evidence) :
    review check_491eeed24ef3_57 e = .met ↔ complete check_491eeed24ef3_57 e :=
  met_iff check_491eeed24ef3_57 e
example : tests check_491eeed24ef3_57 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文节选
第二十七条（节选）　承办者搭建临时设施、建筑物应当委托有资质的单位设计、施工，并与场所管理者、施工单位签订搭建临时设施、建筑物的安全协议。
同案两步履行核对
-/
def check_6975d7e377d9_27 : Rule :=
  ⟨"承办者搭建临时设施、建筑物应当", "委托有资质的单位设计、施工", "并", "与场所管理者、施工单位签订搭建临时设施、建筑物的安全协议", .must⟩
theorem rule_6975d7e377d9_27 (e : Evidence) :
    review check_6975d7e377d9_27 e = .met ↔ complete check_6975d7e377d9_27 e :=
  met_iff check_6975d7e377d9_27 e
example : tests check_6975d7e377d9_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
原文节选
第二十二条（节选）　推广新的学前教育的训练方案、教材等科研成果，应当经专家鉴定，并报市或者区教育行政部门备案。
同案两步履行核对
-/
def check_6d5ae69b36cc_22 : Rule :=
  ⟨"推广新的学前教育的训练方案、教材等科研成果，应当", "经专家鉴定", "并", "报市或者区教育行政部门备案", .must⟩
theorem rule_6d5ae69b36cc_22 (e : Evidence) :
    review check_6d5ae69b36cc_22 e = .met ↔ complete check_6d5ae69b36cc_22 e :=
  met_iff check_6d5ae69b36cc_22 e
example : tests check_6d5ae69b36cc_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第四十一条（节选）　乡镇人民政府和街道办事处统筹辖区力量加强安全生产监督检查和日常巡查，发现安全生产违法行为或者生产安全事故隐患的，应当责令改正，并按照有关规定向有关部门报告。
同案两步履行核对
-/
def check_714a6aeecc12_41 : Rule :=
  ⟨"乡镇人民政府和街道办事处统筹辖区力量加强安全生产监督检查和日常巡查，发现安全生产违法行为或者生产安全事故隐患的，应当", "责令改正", "并", "按照有关规定向有关部门报告", .must⟩
theorem rule_714a6aeecc12_41 (e : Evidence) :
    review check_714a6aeecc12_41 e = .met ↔ complete check_714a6aeecc12_41 e :=
  met_iff check_714a6aeecc12_41 e
example : tests check_714a6aeecc12_41 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第三十三条（节选）　常务委员会和乡、民族乡、镇的人民代表大会主席团，应当健全完善代表反映人民群众意见和要求的处理反馈机制，推动有关机关、组织认真研究、及时反馈。
并列行动分别核对
-/
def check_c2c574d595ee_33 : Rule :=
  ⟨"常务委员会和乡、民族乡、镇的人民代表大会主席团，应当", "健全完善代表反映人民群众意见和要求的处理反馈机制", "", "推动有关机关、组织认真研究、及时反馈", .must⟩
theorem rule_c2c574d595ee_33 (e : Evidence) :
    review check_c2c574d595ee_33 e = .met ↔ complete check_c2c574d595ee_33 e :=
  met_iff check_c2c574d595ee_33 e
example : tests check_c2c574d595ee_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第十九条（节选）　用人单位和有关部门在晋职、晋级、评定专业技术职务等方面，应当坚持男女平等的原则，不得歧视妇女。
同案履行及禁止核对
-/
def check_608c67bfe4b5_19 : Rule :=
  ⟨"用人单位和有关部门在晋职、晋级、评定专业技术职务等方面，应当", "坚持男女平等的原则", "不得", "歧视妇女", .mustNot⟩
theorem rule_608c67bfe4b5_19 (e : Evidence) :
    review check_608c67bfe4b5_19 e = .met ↔ complete check_608c67bfe4b5_19 e :=
  met_iff check_608c67bfe4b5_19 e
example : tests check_608c67bfe4b5_19 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第二十七条（节选）　工会建立劳动保护监督组织，设立劳动保护监督检查员，依法对用人单位安全生产、职业健康情况进行监督检查，用人单位应当予以协助，不得妨碍或者阻挠。
同案履行及禁止核对
-/
def check_b6dee3f2f244_27 : Rule :=
  ⟨"工会建立劳动保护监督组织，设立劳动保护监督检查员，依法对用人单位安全生产、职业健康情况进行监督检查，用人单位应当", "予以协助", "不得", "妨碍或者阻挠", .mustNot⟩
theorem rule_b6dee3f2f244_27 (e : Evidence) :
    review check_b6dee3f2f244_27 e = .met ↔ complete check_b6dee3f2f244_27 e :=
  met_iff check_b6dee3f2f244_27 e
example : tests check_b6dee3f2f244_27 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第三十五条（节选）　村应当建立村民委员会印章使用的审批、登记、备案等管理制度，并纳入村民自治章程或者村规民约。
同案两步履行核对
-/
def check_7a1c3c943ebe_35 : Rule :=
  ⟨"村应当", "建立村民委员会印章使用的审批、登记、备案等管理制度", "并", "纳入村民自治章程或者村规民约", .must⟩
theorem rule_7a1c3c943ebe_35 (e : Evidence) :
    review check_7a1c3c943ebe_35 e = .met ↔ complete check_7a1c3c943ebe_35 e :=
  met_iff check_7a1c3c943ebe_35 e
example : tests check_7a1c3c943ebe_35 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第五十七条（节选）　有关部门对残疾人联合会提出的意见或者建议应当按照规定调查处理，并及时将处理情况书面告知残疾人联合会。
同案两步履行核对
-/
def check_d4c0b22ca88a_57 : Rule :=
  ⟨"有关部门对残疾人联合会提出的意见或者建议应当", "按照规定调查处理", "并", "及时将处理情况书面告知残疾人联合会", .must⟩
theorem rule_d4c0b22ca88a_57 (e : Evidence) :
    review check_d4c0b22ca88a_57 e = .met ↔ complete check_d4c0b22ca88a_57 e :=
  met_iff check_d4c0b22ca88a_57 e
example : tests check_d4c0b22ca88a_57 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第十五条（节选）　本市气象台站应当为国家和本市举办的重大活动提供定时、定点气象预报，并根据天气变化情况及时补充或者订正。
同案两步履行核对
-/
def check_de0bb4aa3ade_15 : Rule :=
  ⟨"本市气象台站应当", "为国家和本市举办的重大活动提供定时、定点气象预报", "并", "根据天气变化情况及时补充或者订正", .must⟩
theorem rule_de0bb4aa3ade_15 (e : Evidence) :
    review check_de0bb4aa3ade_15 e = .met ↔ complete check_de0bb4aa3ade_15 e :=
  met_iff check_de0bb4aa3ade_15 e
example : tests check_de0bb4aa3ade_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第四十八条（节选）　受到自然灾害危害或者发生事故灾难、公共卫生事件的单位，应当采取必要措施防止危害扩大，同时向所在地区、县人民政府报告；
同案两步履行核对
-/
def check_c747a087ce4a_48 : Rule :=
  ⟨"受到自然灾害危害或者发生事故灾难、公共卫生事件的单位，应当", "采取必要措施防止危害扩大", "同时", "向所在地区、县人民政府报告", .must⟩
theorem rule_c747a087ce4a_48 (e : Evidence) :
    review check_c747a087ce4a_48 e = .met ↔ complete check_c747a087ce4a_48 e :=
  met_iff check_c747a087ce4a_48 e
example : tests check_c747a087ce4a_48 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第十二条（节选）　本市制定的地方节能标准应当公布，并根据经济社会发展情况适时修订。
同案两步履行核对
-/
def check_5f0023bddd78_12 : Rule :=
  ⟨"本市制定的地方节能标准应当", "公布", "并", "根据经济社会发展情况适时修订", .must⟩
theorem rule_5f0023bddd78_12 (e : Evidence) :
    review check_5f0023bddd78_12 e = .met ↔ complete check_5f0023bddd78_12 e :=
  met_iff check_5f0023bddd78_12 e
example : tests check_5f0023bddd78_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第十二条（节选）　建设用地规划条件中应当明确绿色建筑等级、能源、能耗、装配式建筑适用标准，并作为国有土地使用权出让合同或者国有土地划拨决定书的组成部分。
同案两步履行核对
-/
def check_869b4067cc8c_12 : Rule :=
  ⟨"建设用地规划条件中应当", "明确绿色建筑等级、能源、能耗、装配式建筑适用标准", "并", "作为国有土地使用权出让合同或者国有土地划拨决定书的组成部分", .must⟩
theorem rule_869b4067cc8c_12 (e : Evidence) :
    review check_869b4067cc8c_12 e = .met ↔ complete check_869b4067cc8c_12 e :=
  met_iff check_869b4067cc8c_12 e
example : tests check_869b4067cc8c_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第十六条（节选）　在建筑工程立项、规划、设计、施工、监理中应当编制绿色专篇，明确绿色建筑等级、装配式建筑要求、超低能耗建筑性能、可再生能源与绿色建材应用、节能减排效益、技术路径等相关内容。
并列行动分别核对
-/
def check_869b4067cc8c_16 : Rule :=
  ⟨"在建筑工程立项、规划、设计、施工、监理中应当", "编制绿色专篇", "", "明确绿色建筑等级、装配式建筑要求、超低能耗建筑性能、可再生能源与绿色建材应用、节能减排效益、技术路径等相关内容", .must⟩
theorem rule_869b4067cc8c_16 (e : Evidence) :
    review check_869b4067cc8c_16 e = .met ↔ complete check_869b4067cc8c_16 e :=
  met_iff check_869b4067cc8c_16 e
example : tests check_869b4067cc8c_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第三十七条（节选）　勘察、设计单位应当提供现场技术服务，及时解决施工中出现的勘察、设计问题。
并列行动分别核对
-/
def check_635dcb8af2d1_37 : Rule :=
  ⟨"勘察、设计单位应当", "提供现场技术服务", "", "及时解决施工中出现的勘察、设计问题", .must⟩
theorem rule_635dcb8af2d1_37 (e : Evidence) :
    review check_635dcb8af2d1_37 e = .met ↔ complete check_635dcb8af2d1_37 e :=
  met_iff check_635dcb8af2d1_37 e
example : tests check_635dcb8af2d1_37 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第十三条（节选）　经营、发布技术交易广告，经营者或者发布者应当查验广告内容是否与有关的技术文件、技术鉴定证书等证明材料一致，不得设计、制作、代理和发布内容不实、证明文件不全的广告。
同案履行及禁止核对
-/
def check_c045ca4c6261_13 : Rule :=
  ⟨"经营、发布技术交易广告，经营者或者发布者应当", "查验广告内容是否与有关的技术文件、技术鉴定证书等证明材料一致", "不得", "设计、制作、代理和发布内容不实、证明文件不全的广告", .mustNot⟩
theorem rule_c045ca4c6261_13 (e : Evidence) :
    review check_c045ca4c6261_13 e = .met ↔ complete check_c045ca4c6261_13 e :=
  met_iff check_c045ca4c6261_13 e
example : tests check_c045ca4c6261_13 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第三十七条（节选）　配套服务设施应当统一规划、合理布局，不得影响景区景容。
同案履行及禁止核对
-/
def check_4c578a87a59e_37 : Rule :=
  ⟨"配套服务设施应当", "统一规划、合理布局", "不得", "影响景区景容", .mustNot⟩
theorem rule_4c578a87a59e_37 (e : Evidence) :
    review check_4c578a87a59e_37 e = .met ↔ complete check_4c578a87a59e_37 e :=
  met_iff check_4c578a87a59e_37 e
example : tests check_4c578a87a59e_37 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第五十七条（节选）　城乡居民开展民宿经营，应当办理工商登记，遵守国家和本市有关民宿管理的规定。
并列行动分别核对
-/
def check_4c578a87a59e_57 : Rule :=
  ⟨"城乡居民开展民宿经营，应当", "办理工商登记", "", "遵守国家和本市有关民宿管理的规定", .must⟩
theorem rule_4c578a87a59e_57 (e : Evidence) :
    review check_4c578a87a59e_57 e = .met ↔ complete check_4c578a87a59e_57 e :=
  met_iff check_4c578a87a59e_57 e
example : tests check_4c578a87a59e_57 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第二十八条（节选）　车站、机场、景区、商场、学校、医院、社会福利机构等公共场所以及其他人员密集场所的经营、管理单位，应当通过电子显示装置、有线广播等方式向公众传播气象灾害预警信息，并及时更新。
同案两步履行核对
-/
def check_3672cad15814_28 : Rule :=
  ⟨"车站、机场、景区、商场、学校、医院、社会福利机构等公共场所以及其他人员密集场所的经营、管理单位，应当", "通过电子显示装置、有线广播等方式向公众传播气象灾害预警信息", "并", "及时更新", .must⟩
theorem rule_3672cad15814_28 (e : Evidence) :
    review check_3672cad15814_28 e = .met ↔ complete check_3672cad15814_28 e :=
  met_iff check_3672cad15814_28 e
example : tests check_3672cad15814_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第三十五条（节选）　向公共污水处理设施排放工业废水的企业事业单位和其他生产经营者，应当在排污口建设取样井，并为水务、生态环境部门和受纳废水的污水集中处理设施的运营单位提供取样、监测流量的便利条件。
同案两步履行核对
-/
def check_c07088b7d566_35 : Rule :=
  ⟨"向公共污水处理设施排放工业废水的企业事业单位和其他生产经营者，应当", "在排污口建设取样井", "并", "为水务、生态环境部门和受纳废水的污水集中处理设施的运营单位提供取样、监测流量的便利条件", .must⟩
theorem rule_c07088b7d566_35 (e : Evidence) :
    review check_c07088b7d566_35 e = .met ↔ complete check_c07088b7d566_35 e :=
  met_iff check_c07088b7d566_35 e
example : tests check_c07088b7d566_35 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第三十九条（节选）　水污染防治设施应当正常运行，不得擅自拆除或者闲置。
同案履行及禁止核对
-/
def check_a1d28a3cc3d7_39 : Rule :=
  ⟨"水污染防治设施应当", "正常运行", "不得", "擅自拆除或者闲置", .mustNot⟩
theorem rule_a1d28a3cc3d7_39 (e : Evidence) :
    review check_a1d28a3cc3d7_39 e = .met ↔ complete check_a1d28a3cc3d7_39 e :=
  met_iff check_a1d28a3cc3d7_39 e
example : tests check_a1d28a3cc3d7_39 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第八十五条（节选）　专项维修资金属于业主共有，应当专项用于共用部位、共用设施设备保修期满后的维修、更新和改造，不得挪作他用。
同案履行及禁止核对
-/
def check_f6387d871123_85 : Rule :=
  ⟨"专项维修资金属于业主共有，应当", "专项用于共用部位、共用设施设备保修期满后的维修、更新和改造", "不得", "挪作他用", .mustNot⟩
theorem rule_f6387d871123_85 (e : Evidence) :
    review check_f6387d871123_85 e = .met ↔ complete check_f6387d871123_85 e :=
  met_iff check_f6387d871123_85 e
example : tests check_f6387d871123_85 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第三十一条（节选）　区、县科普活动经费应当按照本辖区常住人口每人每年O.5元的标准由区、县财政予以保证，并逐年增长。
同案两步履行核对
-/
def check_d02355c26278_31 : Rule :=
  ⟨"区、县科普活动经费应当", "按照本辖区常住人口每人每年O.5元的标准由区、县财政予以保证", "并", "逐年增长", .must⟩
theorem rule_d02355c26278_31 (e : Evidence) :
    review check_d02355c26278_31 e = .met ↔ complete check_d02355c26278_31 e :=
  met_iff check_d02355c26278_31 e
example : tests check_d02355c26278_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
