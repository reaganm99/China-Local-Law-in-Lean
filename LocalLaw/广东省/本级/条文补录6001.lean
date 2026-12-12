import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第十条（节选）　自贸试验区应当为中央驻粤单位履行职责和落实国家支持自贸试验区先行先试政策提供便利和协助，并创造条件使自贸试验区成为中央驻粤单位推进改革试验的重要平台。
同案两步履行核对
-/
def check_15853e7aa7af_10 : Rule :=
  ⟨"自贸试验区应当", "为中央驻粤单位履行职责和落实国家支持自贸试验区先行先试政策提供便利和协助", "并", "创造条件使自贸试验区成为中央驻粤单位推进改革试验的重要平台", .must⟩
theorem rule_15853e7aa7af_10 (e : Evidence) :
    review check_15853e7aa7af_10 e = .met ↔ complete check_15853e7aa7af_10 e :=
  met_iff check_15853e7aa7af_10 e
example : tests check_15853e7aa7af_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第九条（节选）　工资集体协商应当遵循工资分配按劳分配原则，实行同工同酬。
并列行动分别核对
-/
def check_bc12a371715c_9 : Rule :=
  ⟨"工资集体协商应当", "遵循工资分配按劳分配原则", "", "实行同工同酬", .must⟩
theorem rule_bc12a371715c_9 (e : Evidence) :
    review check_bc12a371715c_9 e = .met ↔ complete check_bc12a371715c_9 e :=
  met_iff check_bc12a371715c_9 e
example : tests check_bc12a371715c_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文节选
第二十九条（节选）　省人民政府交通运输主管部门应当与铁路监督管理机构建立地方铁路监督检查联动机制，并根据国家的授权或者委托依法对地方铁路建设违法行为实施行政处罚。
同案两步履行核对
-/
def check_aa3c24ee55fb_29 : Rule :=
  ⟨"省人民政府交通运输主管部门应当", "与铁路监督管理机构建立地方铁路监督检查联动机制", "并", "根据国家的授权或者委托依法对地方铁路建设违法行为实施行政处罚", .must⟩
theorem rule_aa3c24ee55fb_29 (e : Evidence) :
    review check_aa3c24ee55fb_29 e = .met ↔ complete check_aa3c24ee55fb_29 e :=
  met_iff check_aa3c24ee55fb_29 e
example : tests check_aa3c24ee55fb_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省保税区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb1f352ab0
原文节选
第四条（节选）　保税区内的单位和个人必须遵守国家法律、法规和本条例，不得损害国家和社会公共利益。
同案履行及禁止核对
-/
def check_10d60a1ac5a5_4 : Rule :=
  ⟨"保税区内的单位和个人必须", "遵守国家法律、法规和本条例", "不得", "损害国家和社会公共利益", .mustNot⟩
theorem rule_10d60a1ac5a5_4 (e : Evidence) :
    review check_10d60a1ac5a5_4 e = .met ↔ complete check_10d60a1ac5a5_4 e :=
  met_iff check_10d60a1ac5a5_4 e
example : tests check_10d60a1ac5a5_4 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第十六条（节选）　人力资源社会保障行政部门在用人单位设立的劳动保障宣传设施、举报投诉信箱，用人单位应当妥善保护，不得涂污、损毁或者遮盖。
同案履行及禁止核对
-/
def check_65bb8addd3c0_16 : Rule :=
  ⟨"人力资源社会保障行政部门在用人单位设立的劳动保障宣传设施、举报投诉信箱，用人单位应当", "妥善保护", "不得", "涂污、损毁或者遮盖", .mustNot⟩
theorem rule_65bb8addd3c0_16 (e : Evidence) :
    review check_65bb8addd3c0_16 e = .met ↔ complete check_65bb8addd3c0_16 e :=
  met_iff check_65bb8addd3c0_16 e
example : tests check_65bb8addd3c0_16 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第二十六条（节选）　办案机关和需要经常性委托鉴定的单位，应当加强鉴定委托的内部管理，统一规范司法鉴定机构选择、委托书签订、鉴定材料移送等程序要求。
并列行动分别核对
-/
def check_30a0141263f9_26 : Rule :=
  ⟨"办案机关和需要经常性委托鉴定的单位，应当", "加强鉴定委托的内部管理", "", "统一规范司法鉴定机构选择、委托书签订、鉴定材料移送等程序要求", .must⟩
theorem rule_30a0141263f9_26 (e : Evidence) :
    review check_30a0141263f9_26 e = .met ↔ complete check_30a0141263f9_26 e :=
  met_iff check_30a0141263f9_26 e
example : tests check_30a0141263f9_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289156234800
原文节选
第十九条（节选）　人大常委会对重大事项作出决定决议，有关国家机关、组织和个人应当执行，并根据决定决议规定的期限报告执行情况。
同案两步履行核对
-/
def check_5feec32a7dcd_19 : Rule :=
  ⟨"人大常委会对重大事项作出决定决议，有关国家机关、组织和个人应当", "执行", "并", "根据决定决议规定的期限报告执行情况", .must⟩
theorem rule_5feec32a7dcd_19 (e : Evidence) :
    review check_5feec32a7dcd_19 e = .met ↔ complete check_5feec32a7dcd_19 e :=
  met_iff check_5feec32a7dcd_19 e
example : tests check_5feec32a7dcd_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第十三条（节选）　固体废物污染防治设施应当符合经批准的环境影响评价文件要求，不得擅自拆除或者闲置。
同案履行及禁止核对
-/
def check_1a1749b365d1_13 : Rule :=
  ⟨"固体废物污染防治设施应当", "符合经批准的环境影响评价文件要求", "不得", "擅自拆除或者闲置", .mustNot⟩
theorem rule_1a1749b365d1_13 (e : Evidence) :
    review check_1a1749b365d1_13 e = .met ↔ complete check_1a1749b365d1_13 e :=
  met_iff check_1a1749b365d1_13 e
example : tests check_1a1749b365d1_13 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第七条（节选）　国土空间规划的编制、实施应当公开征求社会公众意见，主动接受公众监督。
并列行动分别核对
-/
def check_1495b88b4382_7 : Rule :=
  ⟨"国土空间规划的编制、实施应当", "公开征求社会公众意见", "", "主动接受公众监督", .must⟩
theorem rule_1495b88b4382_7 (e : Evidence) :
    review check_1495b88b4382_7 e = .met ↔ complete check_1495b88b4382_7 e :=
  met_iff check_1495b88b4382_7 e
example : tests check_1495b88b4382_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第十一条（节选）　国土空间规划必须严格执行，不得擅自修改；
同案履行及禁止核对
-/
def check_1495b88b4382_11 : Rule :=
  ⟨"国土空间规划必须", "严格执行", "不得", "擅自修改", .mustNot⟩
theorem rule_1495b88b4382_11 (e : Evidence) :
    review check_1495b88b4382_11 e = .met ↔ complete check_1495b88b4382_11 e :=
  met_iff check_1495b88b4382_11 e
example : tests check_1495b88b4382_11 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文节选
第二十六条（节选）　承租人与次承租人应当按照本条例规定订立租赁合同，并且进行登记。
同案两步履行核对
-/
def check_82befb60cb79_26 : Rule :=
  ⟨"承租人与次承租人应当", "按照本条例规定订立租赁合同", "并且", "进行登记", .must⟩
theorem rule_82befb60cb79_26 (e : Evidence) :
    review check_82befb60cb79_26 e = .met ↔ complete check_82befb60cb79_26 e :=
  met_iff check_82befb60cb79_26 e
example : tests check_82befb60cb79_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第十六条（节选）　制定、调整政府指导价、政府定价，应当依据有关商品或者服务的社会平均成本、市场供求状况、国民经济与社会发展要求以及社会承受能力，并有利于节约资源、保护环境、促进技术创新。
同案两步履行核对
-/
def check_a286ee24b324_16 : Rule :=
  ⟨"制定、调整政府指导价、政府定价，应当", "依据有关商品或者服务的社会平均成本、市场供求状况、国民经济与社会发展要求以及社会承受能力", "并", "有利于节约资源、保护环境、促进技术创新", .must⟩
theorem rule_a286ee24b324_16 (e : Evidence) :
    review check_a286ee24b324_16 e = .met ↔ complete check_a286ee24b324_16 e :=
  met_iff check_a286ee24b324_16 e
example : tests check_a286ee24b324_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第三十六条（节选）　在城市建设中确需拆迁、改建工会所属的工人文化宫、俱乐部、疗养院、职工学校等职工活动场所，当地人民政府或者有关单位应当征求工会的意见，并在拆迁、改建所需土地和资金方面予以保障。
同案两步履行核对
-/
def check_9aa041a76dfb_36 : Rule :=
  ⟨"在城市建设中确需拆迁、改建工会所属的工人文化宫、俱乐部、疗养院、职工学校等职工活动场所，当地人民政府或者有关单位应当", "征求工会的意见", "并", "在拆迁、改建所需土地和资金方面予以保障", .must⟩
theorem rule_9aa041a76dfb_36 (e : Evidence) :
    review check_9aa041a76dfb_36 e = .met ↔ complete check_9aa041a76dfb_36 e :=
  met_iff check_9aa041a76dfb_36 e
example : tests check_9aa041a76dfb_36 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第四十三条（节选）　律师承办业务，应当按照规定由律师事务所向委托人统一收取律师费和有关办案费用，不得私自收费或者接受委托人的财物和其他利益。
同案履行及禁止核对
-/
def check_3f7309f9e04f_43 : Rule :=
  ⟨"律师承办业务，应当", "按照规定由律师事务所向委托人统一收取律师费和有关办案费用", "不得", "私自收费或者接受委托人的财物和其他利益", .mustNot⟩
theorem rule_3f7309f9e04f_43 (e : Evidence) :
    review check_3f7309f9e04f_43 e = .met ↔ complete check_3f7309f9e04f_43 e :=
  met_iff check_3f7309f9e04f_43 e
example : tests check_3f7309f9e04f_43 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第四十二条（节选）　每届村民委员会主任、副主任、委员任期内至少应当培训一次，培训经费由不设区的市、市辖区、县、自治县以及镇（乡）两级人民政府列入财政预算。
并列行动分别核对
-/
def check_232e4e643036_42 : Rule :=
  ⟨"每届村民委员会主任、副主任、委员任期内至少应当", "培训一次", "", "培训经费由不设区的市、市辖区、县、自治县以及镇（乡）两级人民政府列入财政预算", .must⟩
theorem rule_232e4e643036_42 (e : Evidence) :
    review check_232e4e643036_42 e = .met ↔ complete check_232e4e643036_42 e :=
  met_iff check_232e4e643036_42 e
example : tests check_232e4e643036_42 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第三十一条（节选）　经营者收购农副产品和销售农业生产资料，应当正确使用计量器具进行交易和评定等级，不得利用计量器具伪造数据或者压低等级。
同案履行及禁止核对
-/
def check_ee598fe0c04e_31 : Rule :=
  ⟨"经营者收购农副产品和销售农业生产资料，应当", "正确使用计量器具进行交易和评定等级", "不得", "利用计量器具伪造数据或者压低等级", .mustNot⟩
theorem rule_ee598fe0c04e_31 (e : Evidence) :
    review check_ee598fe0c04e_31 e = .met ↔ complete check_ee598fe0c04e_31 e :=
  met_iff check_ee598fe0c04e_31 e
example : tests check_ee598fe0c04e_31 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第三十四条（节选）　供水、供电、供气、供热（冷）的经营者，应当按照用户、消费者使用的计量器具指示的量值进行结算，不得将户外管线或者其他设施的能源损耗和损失转嫁给用户、消费者。
同案履行及禁止核对
-/
def check_ee598fe0c04e_34 : Rule :=
  ⟨"供水、供电、供气、供热（冷）的经营者，应当", "按照用户、消费者使用的计量器具指示的量值进行结算", "不得", "将户外管线或者其他设施的能源损耗和损失转嫁给用户、消费者", .mustNot⟩
theorem rule_ee598fe0c04e_34 (e : Evidence) :
    review check_ee598fe0c04e_34 e = .met ↔ complete check_ee598fe0c04e_34 e :=
  met_iff check_ee598fe0c04e_34 e
example : tests check_ee598fe0c04e_34 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第三十六条（节选）　餐饮业中经营以量计价的商品，应当用符合规定的计量器具计量计价，不得估算计价。
同案履行及禁止核对
-/
def check_ee598fe0c04e_36 : Rule :=
  ⟨"餐饮业中经营以量计价的商品，应当", "用符合规定的计量器具计量计价", "不得", "估算计价", .mustNot⟩
theorem rule_ee598fe0c04e_36 (e : Evidence) :
    review check_ee598fe0c04e_36 e = .met ↔ complete check_ee598fe0c04e_36 e :=
  met_iff check_ee598fe0c04e_36 e
example : tests check_ee598fe0c04e_36 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文节选
第三十一条（节选）　评估考核应当邀请人大代表、政协委员以及专家学者参与，并广泛听取社会公众的意见。
同案两步履行核对
-/
def check_7ac62ae1d96d_31 : Rule :=
  ⟨"评估考核应当", "邀请人大代表、政协委员以及专家学者参与", "并", "广泛听取社会公众的意见", .must⟩
theorem rule_7ac62ae1d96d_31 (e : Evidence) :
    review check_7ac62ae1d96d_31 e = .met ↔ complete check_7ac62ae1d96d_31 e :=
  met_iff check_7ac62ae1d96d_31 e
example : tests check_7ac62ae1d96d_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第十四条（节选）　志愿服务组织应当通过现场调查、走访志愿服务对象、电话或者网络询问等方式核实与志愿服务有关的信息，并及时答复申请志愿服务的组织或者个人。
同案两步履行核对
-/
def check_2965f1952397_14 : Rule :=
  ⟨"志愿服务组织应当", "通过现场调查、走访志愿服务对象、电话或者网络询问等方式核实与志愿服务有关的信息", "并", "及时答复申请志愿服务的组织或者个人", .must⟩
theorem rule_2965f1952397_14 (e : Evidence) :
    review check_2965f1952397_14 e = .met ↔ complete check_2965f1952397_14 e :=
  met_iff check_2965f1952397_14 e
example : tests check_2965f1952397_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055ab37e78eb
原文节选
第二十五条（节选）　信仰伊斯兰教的少数民族的公共墓地应当予以保护，不得侵占。
同案履行及禁止核对
-/
def check_6476eff2df5f_25 : Rule :=
  ⟨"信仰伊斯兰教的少数民族的公共墓地应当", "予以保护", "不得", "侵占", .mustNot⟩
theorem rule_6476eff2df5f_25 (e : Evidence) :
    review check_6476eff2df5f_25 e = .met ↔ complete check_6476eff2df5f_25 e :=
  met_iff check_6476eff2df5f_25 e
example : tests check_6476eff2df5f_25 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第十四条（节选）　对品行有缺点、学习有困难的未成年学生，学校应当耐心教育、帮助，不得歧视。
同案履行及禁止核对
-/
def check_a2efe1393b67_14 : Rule :=
  ⟨"对品行有缺点、学习有困难的未成年学生，学校应当", "耐心教育、帮助", "不得", "歧视", .mustNot⟩
theorem rule_a2efe1393b67_14 (e : Evidence) :
    review check_a2efe1393b67_14 e = .met ↔ complete check_a2efe1393b67_14 e :=
  met_iff check_a2efe1393b67_14 e
example : tests check_a2efe1393b67_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第三十九条（节选）　罢免要求应当书面提出，并列明罢免理由。
同案两步履行核对
-/
def check_d7af62f10d57_39 : Rule :=
  ⟨"罢免要求应当", "书面提出", "并", "列明罢免理由", .must⟩
theorem rule_d7af62f10d57_39 (e : Evidence) :
    review check_d7af62f10d57_39 e = .met ↔ complete check_d7af62f10d57_39 e :=
  met_iff check_d7af62f10d57_39 e
example : tests check_d7af62f10d57_39 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第三十五条（节选）　当事人对海洋行政主管部门及其他有关部门的监督检查应当予以配合，不得拒绝、妨碍海洋行政主管部门及其他有关部门的执法人员依法执行公务。
同案履行及禁止核对
-/
def check_fc170a2f30e4_35 : Rule :=
  ⟨"当事人对海洋行政主管部门及其他有关部门的监督检查应当", "予以配合", "不得", "拒绝、妨碍海洋行政主管部门及其他有关部门的执法人员依法执行公务", .mustNot⟩
theorem rule_fc170a2f30e4_35 (e : Evidence) :
    review check_fc170a2f30e4_35 e = .met ↔ complete check_fc170a2f30e4_35 e :=
  met_iff check_fc170a2f30e4_35 e
example : tests check_fc170a2f30e4_35 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第二十一条（节选）　合作区应当建设以先进制造业、战略性新兴产业为主导的现代化产业体系，重点发展智能网联汽车、智能机器人、新能源、节能环保、新材料、海洋经济等产业集群。
并列行动分别核对
-/
def check_4b047e1ff6a9_21 : Rule :=
  ⟨"合作区应当", "建设以先进制造业、战略性新兴产业为主导的现代化产业体系", "", "重点发展智能网联汽车、智能机器人、新能源、节能环保、新材料、海洋经济等产业集群", .must⟩
theorem rule_4b047e1ff6a9_21 (e : Evidence) :
    review check_4b047e1ff6a9_21 e = .met ↔ complete check_4b047e1ff6a9_21 e :=
  met_iff check_4b047e1ff6a9_21 e
example : tests check_4b047e1ff6a9_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第二十四条（节选）　渔业船舶的船名号、船籍港应当按照有关规定书写、悬挂，不得覆盖、涂改、伪造。
同案履行及禁止核对
-/
def check_1f04223f90c3_24 : Rule :=
  ⟨"渔业船舶的船名号、船籍港应当", "按照有关规定书写、悬挂", "不得", "覆盖、涂改、伪造", .mustNot⟩
theorem rule_1f04223f90c3_24 (e : Evidence) :
    review check_1f04223f90c3_24 e = .met ↔ complete check_1f04223f90c3_24 e :=
  met_iff check_1f04223f90c3_24 e
example : tests check_1f04223f90c3_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第十六条（节选）　首次业主大会会议应当对管理规约、业主大会议事规则进行表决，并选举业主委员会。
同案两步履行核对
-/
def check_ed8512bba398_16 : Rule :=
  ⟨"首次业主大会会议应当", "对管理规约、业主大会议事规则进行表决", "并", "选举业主委员会", .must⟩
theorem rule_ed8512bba398_16 (e : Evidence) :
    review check_ed8512bba398_16 e = .met ↔ complete check_ed8512bba398_16 e :=
  met_iff check_ed8512bba398_16 e
example : tests check_ed8512bba398_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第四十一条（节选）　对特种设备安全监督管理部门依法实施的安全监察、监督抽查，当事人应当予以配合，不得拒绝、阻挠。
同案履行及禁止核对
-/
def check_ecbb29321be5_41 : Rule :=
  ⟨"对特种设备安全监督管理部门依法实施的安全监察、监督抽查，当事人应当", "予以配合", "不得", "拒绝、阻挠", .mustNot⟩
theorem rule_ecbb29321be5_41 (e : Evidence) :
    review check_ecbb29321be5_41 e = .met ↔ complete check_ecbb29321be5_41 e :=
  met_iff check_ecbb29321be5_41 e
example : tests check_ecbb29321be5_41 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第三十三条（节选）　体育、文化等重大活动的主办方，应当遵守官方标志、特殊标志和奥林匹克标志保护等有关法律法规，依法规范活动中的知识产权使用行为。
并列行动分别核对
-/
def check_8e1f04055e97_33 : Rule :=
  ⟨"体育、文化等重大活动的主办方，应当", "遵守官方标志、特殊标志和奥林匹克标志保护等有关法律法规", "", "依法规范活动中的知识产权使用行为", .must⟩
theorem rule_8e1f04055e97_33 (e : Evidence) :
    review check_8e1f04055e97_33 e = .met ↔ complete check_8e1f04055e97_33 e :=
  met_iff check_8e1f04055e97_33 e
example : tests check_8e1f04055e97_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第四十条（节选）　社会保险行政部门、社会保险费征收机构、卫生行政部门、社会保险经办机构和财政部门、审计机关对社会保险基金相关举报、投诉，应当依法处理，不得推诿。
同案履行及禁止核对
-/
def check_1f31acfacfe0_40 : Rule :=
  ⟨"社会保险行政部门、社会保险费征收机构、卫生行政部门、社会保险经办机构和财政部门、审计机关对社会保险基金相关举报、投诉，应当", "依法处理", "不得", "推诿", .mustNot⟩
theorem rule_1f31acfacfe0_40 (e : Evidence) :
    review check_1f31acfacfe0_40 e = .met ↔ complete check_1f31acfacfe0_40 e :=
  met_iff check_1f31acfacfe0_40 e
example : tests check_1f31acfacfe0_40 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省租赁房屋治安管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e080a071ec
原文节选
第十条（节选）　出租人出租房屋，应当核验承租人的身份证件并按照规定登记有关信息，不得将房屋出租给身份不明、拒绝登记身份信息的单位或者个人。
同案履行及禁止核对
-/
def check_d6857baa7519_10 : Rule :=
  ⟨"出租人出租房屋，应当", "核验承租人的身份证件并按照规定登记有关信息", "不得", "将房屋出租给身份不明、拒绝登记身份信息的单位或者个人", .mustNot⟩
theorem rule_d6857baa7519_10 (e : Evidence) :
    review check_d6857baa7519_10 e = .met ↔ complete check_d6857baa7519_10 e :=
  met_iff check_d6857baa7519_10 e
example : tests check_d6857baa7519_10 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第七条（节选）　股份合作企业的设立、经营管理、财务管理等活动，应当遵守有关法律、法规，接受政府有关部门的指导、监督。
并列行动分别核对
-/
def check_6cddcc966663_7 : Rule :=
  ⟨"股份合作企业的设立、经营管理、财务管理等活动，应当", "遵守有关法律、法规", "", "接受政府有关部门的指导、监督", .must⟩
theorem rule_6cddcc966663_7 (e : Evidence) :
    review check_6cddcc966663_7 e = .met ↔ complete check_6cddcc966663_7 e :=
  met_iff check_6cddcc966663_7 e
example : tests check_6cddcc966663_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第四十三条（节选）　合并前应当进行资产评估，并编制资产负债表及财产清单。
同案两步履行核对
-/
def check_6cddcc966663_43 : Rule :=
  ⟨"合并前应当", "进行资产评估", "并", "编制资产负债表及财产清单", .must⟩
theorem rule_6cddcc966663_43 (e : Evidence) :
    review check_6cddcc966663_43 e = .met ↔ complete check_6cddcc966663_43 e :=
  met_iff check_6cddcc966663_43 e
example : tests check_6cddcc966663_43 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第七条（节选）　修建拦河、临河、跨（过）河建筑物和进行航道建设，应当符合航道发展规划和航道技术等级、防洪排涝标准等有关规定，并按国家基本建设程序办理有关手续。
同案两步履行核对
-/
def check_07285a1726b2_7 : Rule :=
  ⟨"修建拦河、临河、跨（过）河建筑物和进行航道建设，应当", "符合航道发展规划和航道技术等级、防洪排涝标准等有关规定", "并", "按国家基本建设程序办理有关手续", .must⟩
theorem rule_07285a1726b2_7 (e : Evidence) :
    review check_07285a1726b2_7 e = .met ↔ complete check_07285a1726b2_7 e :=
  met_iff check_07285a1726b2_7 e
example : tests check_07285a1726b2_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第四十一条（节选）　本条例施行前已经登记成立的行业协会，登记管理机关认为不符合本条例规定的，应当要求其在本条例施行之日起一年内达到本条例规定，并依法申请重新登记。
同案两步履行核对
-/
def check_1ed78d4841c5_41 : Rule :=
  ⟨"本条例施行前已经登记成立的行业协会，登记管理机关认为不符合本条例规定的，应当", "要求其在本条例施行之日起一年内达到本条例规定", "并", "依法申请重新登记", .must⟩
theorem rule_1ed78d4841c5_41 (e : Evidence) :
    review check_1ed78d4841c5_41 e = .met ↔ complete check_1ed78d4841c5_41 e :=
  met_iff check_1ed78d4841c5_41 e
example : tests check_1ed78d4841c5_41 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第四条（节选）　行政机构设置和编制的核定必须依照国家和省规定的程序审批，不得擅自变动。
同案履行及禁止核对
-/
def check_1606ed57b61b_4 : Rule :=
  ⟨"行政机构设置和编制的核定必须", "依照国家和省规定的程序审批", "不得", "擅自变动", .mustNot⟩
theorem rule_1606ed57b61b_4 (e : Evidence) :
    review check_1606ed57b61b_4 e = .met ↔ complete check_1606ed57b61b_4 e :=
  met_iff check_1606ed57b61b_4 e
example : tests check_1606ed57b61b_4 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第二十条（节选）　行政机构及其内设机构的名称应当规范、明确，并与该机构的职责相符。
同案两步履行核对
-/
def check_1606ed57b61b_20 : Rule :=
  ⟨"行政机构及其内设机构的名称应当", "规范、明确", "并", "与该机构的职责相符", .must⟩
theorem rule_1606ed57b61b_20 (e : Evidence) :
    review check_1606ed57b61b_20 e = .met ↔ complete check_1606ed57b61b_20 e :=
  met_iff check_1606ed57b61b_20 e
example : tests check_1606ed57b61b_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第二十四条（节选）　因见义勇为误工的人员，所在工作单位应当视同出勤，不得降低其福利待遇或者违法解除其劳动合同。
同案履行及禁止核对
-/
def check_7bee37c14c0c_24 : Rule :=
  ⟨"因见义勇为误工的人员，所在工作单位应当", "视同出勤", "不得", "降低其福利待遇或者违法解除其劳动合同", .mustNot⟩
theorem rule_7bee37c14c0c_24 (e : Evidence) :
    review check_7bee37c14c0c_24 e = .met ↔ complete check_7bee37c14c0c_24 e :=
  met_iff check_7bee37c14c0c_24 e
example : tests check_7bee37c14c0c_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第二条（节选）　开展预防未成年人犯罪工作，应当尊重未成年人人格尊严，保护未成年人的名誉权、隐私权和个人信息等合法权益。
并列行动分别核对
-/
def check_f20e1015ece9_2 : Rule :=
  ⟨"开展预防未成年人犯罪工作，应当", "尊重未成年人人格尊严", "", "保护未成年人的名誉权、隐私权和个人信息等合法权益", .must⟩
theorem rule_f20e1015ece9_2 (e : Evidence) :
    review check_f20e1015ece9_2 e = .met ↔ complete check_f20e1015ece9_2 e :=
  met_iff check_f20e1015ece9_2 e
example : tests check_f20e1015ece9_2 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第六条（节选）　开发区的任何单位和个人，必须遵守中华人民共和国法律、法规和本条例，不得损害社会公共利益。
同案履行及禁止核对
-/
def check_9c7d64412b9d_6 : Rule :=
  ⟨"开发区的任何单位和个人，必须", "遵守中华人民共和国法律、法规和本条例", "不得", "损害社会公共利益", .mustNot⟩
theorem rule_9c7d64412b9d_6 (e : Evidence) :
    review check_9c7d64412b9d_6 e = .met ↔ complete check_9c7d64412b9d_6 e :=
  met_iff check_9c7d64412b9d_6 e
example : tests check_9c7d64412b9d_6 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
