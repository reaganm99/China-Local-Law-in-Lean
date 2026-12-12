import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《山西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997e797d3d4f8d
原文节选
第二十三条（节选）　用人单位发布或者向人力资源服务机构提供的单位基本情况、招聘人数、招聘条件、工作内容、工作地点、职业危害、安全生产状况、基本劳动报酬、福利待遇、社会保险等信息，应当合法、真实，不得含有民族、种族、性别、地域、宗教信仰等方面的歧视性内容。
同案履行及禁止核对
-/
def check_39fb2ca919f5_23 : Rule :=
  ⟨"用人单位发布或者向人力资源服务机构提供的单位基本情况、招聘人数、招聘条件、工作内容、工作地点、职业危害、安全生产状况、基本劳动报酬、福利待遇、社会保险等信息，应当", "合法、真实", "不得", "含有民族、种族、性别、地域、宗教信仰等方面的歧视性内容", .mustNot⟩
theorem rule_39fb2ca919f5_23 (e : Evidence) :
    review check_39fb2ca919f5_23 e = .met ↔ complete check_39fb2ca919f5_23 e :=
  met_iff check_39fb2ca919f5_23 e
example : tests check_39fb2ca919f5_23 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997e797d3d4f8d
原文节选
第二十七条（节选）　人力资源服务机构接受用人单位委托招聘人员，应当要求用人单位提供招聘简章、营业执照或者有关部门批准设立的文件、经办人的身份证件、用人单位的委托证明，并对所提供材料的真实性、合法性进行审查。
同案两步履行核对
-/
def check_39fb2ca919f5_27 : Rule :=
  ⟨"人力资源服务机构接受用人单位委托招聘人员，应当", "要求用人单位提供招聘简章、营业执照或者有关部门批准设立的文件、经办人的身份证件、用人单位的委托证明", "并", "对所提供材料的真实性、合法性进行审查", .must⟩
theorem rule_39fb2ca919f5_27 (e : Evidence) :
    review check_39fb2ca919f5_27 e = .met ↔ complete check_39fb2ca919f5_27 e :=
  met_iff check_39fb2ca919f5_27 e
example : tests check_39fb2ca919f5_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第十条（节选）　新建建筑物内的电信网、广播电视网、互联网等信息管线、配线设施以及建设项目用地范围内的信息管道，应当纳入建设项目的设计文件，并与建设项目同时施工。
同案两步履行核对
-/
def check_5116096802ad_10 : Rule :=
  ⟨"新建建筑物内的电信网、广播电视网、互联网等信息管线、配线设施以及建设项目用地范围内的信息管道，应当", "纳入建设项目的设计文件", "并", "与建设项目同时施工", .must⟩
theorem rule_5116096802ad_10 (e : Evidence) :
    review check_5116096802ad_10 e = .met ↔ complete check_5116096802ad_10 e :=
  met_iff check_5116096802ad_10 e
example : tests check_5116096802ad_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文节选
第十六条（节选）　县级以上人民政府产品质量监督、工商行政管理和主管农业机械化工作的部门，应当受理农业机械产品质量、维修质量和作业质量等投诉，并及时调查处理。
同案两步履行核对
-/
def check_b56e1dea9421_16 : Rule :=
  ⟨"县级以上人民政府产品质量监督、工商行政管理和主管农业机械化工作的部门，应当", "受理农业机械产品质量、维修质量和作业质量等投诉", "并", "及时调查处理", .must⟩
theorem rule_b56e1dea9421_16 (e : Evidence) :
    review check_b56e1dea9421_16 e = .met ↔ complete check_b56e1dea9421_16 e :=
  met_iff check_b56e1dea9421_16 e
example : tests check_b56e1dea9421_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第六条（节选）　用人单位招用劳动者时，应当公示招聘简章，如实告知劳动者工作内容、工作条件、工作地点、职业危害、安全生产状况、劳动报酬、社会保险以及劳动者要求了解的其他情况。
并列行动分别核对
-/
def check_7eb5d47f2ead_6 : Rule :=
  ⟨"用人单位招用劳动者时，应当", "公示招聘简章", "", "如实告知劳动者工作内容、工作条件、工作地点、职业危害、安全生产状况、劳动报酬、社会保险以及劳动者要求了解的其他情况", .must⟩
theorem rule_7eb5d47f2ead_6 (e : Evidence) :
    review check_7eb5d47f2ead_6 e = .met ↔ complete check_7eb5d47f2ead_6 e :=
  met_iff check_7eb5d47f2ead_6 e
example : tests check_7eb5d47f2ead_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第二十八条（节选）　历史文化名城、名镇、名村和街区内的各项建设应当尊重传统格局、空间尺度和历史风貌，不得进行没有依据的复原复建。
同案履行及禁止核对
-/
def check_19d203796cb7_28 : Rule :=
  ⟨"历史文化名城、名镇、名村和街区内的各项建设应当", "尊重传统格局、空间尺度和历史风貌", "不得", "进行没有依据的复原复建", .mustNot⟩
theorem rule_19d203796cb7_28 (e : Evidence) :
    review check_19d203796cb7_28 e = .met ↔ complete check_19d203796cb7_28 e :=
  met_iff check_19d203796cb7_28 e
example : tests check_19d203796cb7_28 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be007983e31c4
原文节选
第十六条（节选）　车站、机场、码头、地铁、公园、景区、商场、影剧院、广场等公共场所的管理单位，应当利用宣传栏、橱窗、画廊、电子显示屏以及摆放哲学社会科学普及读物等形式，宣传哲学社会科学知识。
并列行动分别核对
-/
def check_2ea40d7bdc68_16 : Rule :=
  ⟨"车站、机场、码头、地铁、公园、景区、商场、影剧院、广场等公共场所的管理单位，应当", "利用宣传栏、橱窗、画廊、电子显示屏以及摆放哲学社会科学普及读物等形式", "", "宣传哲学社会科学知识", .must⟩
theorem rule_2ea40d7bdc68_16 (e : Evidence) :
    review check_2ea40d7bdc68_16 e = .met ↔ complete check_2ea40d7bdc68_16 e :=
  met_iff check_2ea40d7bdc68_16 e
example : tests check_2ea40d7bdc68_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第七条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，推动本行政区域社会主义精神文明建设。
并列行动分别核对
-/
def check_5801dd930fe3_7 : Rule :=
  ⟨"地方立法应当", "倡导和弘扬社会主义核心价值观", "", "推动本行政区域社会主义精神文明建设", .must⟩
theorem rule_5801dd930fe3_7 (e : Evidence) :
    review check_5801dd930fe3_7 e = .met ↔ complete check_5801dd930fe3_7 e :=
  met_iff check_5801dd930fe3_7 e
example : tests check_5801dd930fe3_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第十七条（节选）　商品房预售款必须用于预售项目的工程建设，不得挪作他用。
同案履行及禁止核对
-/
def check_f9c337ff9d6b_17 : Rule :=
  ⟨"商品房预售款必须", "用于预售项目的工程建设", "不得", "挪作他用", .mustNot⟩
theorem rule_f9c337ff9d6b_17 (e : Evidence) :
    review check_f9c337ff9d6b_17 e = .met ↔ complete check_f9c337ff9d6b_17 e :=
  met_iff check_f9c337ff9d6b_17 e
example : tests check_f9c337ff9d6b_17 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
原文节选
第二十六条（节选）　宗教团体、宗教院校、宗教活动场所取得的合法收入，应当用于与其宗旨相符的活动以及公益慈善事业，不得用于分配。
同案履行及禁止核对
-/
def check_3db002981768_26 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所取得的合法收入，应当", "用于与其宗旨相符的活动以及公益慈善事业", "不得", "用于分配", .mustNot⟩
theorem rule_3db002981768_26 (e : Evidence) :
    review check_3db002981768_26 e = .met ↔ complete check_3db002981768_26 e :=
  met_iff check_3db002981768_26 e
example : tests check_3db002981768_26 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第二条（节选）　一切组织和个人都必须尊重代表的权利，支持代表执行代表职务。
并列行动分别核对
-/
def check_7c3410b654ad_2 : Rule :=
  ⟨"一切组织和个人都必须", "尊重代表的权利", "", "支持代表执行代表职务", .must⟩
theorem rule_7c3410b654ad_2 (e : Evidence) :
    review check_7c3410b654ad_2 e = .met ↔ complete check_7c3410b654ad_2 e :=
  met_iff check_7c3410b654ad_2 e
example : tests check_7c3410b654ad_2 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第四十六条（节选）　征收补偿安置协议、征用补偿协议应当将享有相关权益的妇女列入，并详细记载享有的权益内容。
同案两步履行核对
-/
def check_fac3b17b4d69_46 : Rule :=
  ⟨"征收补偿安置协议、征用补偿协议应当", "将享有相关权益的妇女列入", "并", "详细记载享有的权益内容", .must⟩
theorem rule_fac3b17b4d69_46 (e : Evidence) :
    review check_fac3b17b4d69_46 e = .met ↔ complete check_fac3b17b4d69_46 e :=
  met_iff check_fac3b17b4d69_46 e
example : tests check_fac3b17b4d69_46 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文节选
第二十二条（节选）　村民小组应当设立组务公开栏，及时公布本组村民普遍关心的事项。
并列行动分别核对
-/
def check_496b186005d9_22 : Rule :=
  ⟨"村民小组应当", "设立组务公开栏", "", "及时公布本组村民普遍关心的事项", .must⟩
theorem rule_496b186005d9_22 (e : Evidence) :
    review check_496b186005d9_22 e = .met ↔ complete check_496b186005d9_22 e :=
  met_iff check_496b186005d9_22 e
example : tests check_496b186005d9_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第二十九条（节选）　民办学校依法享受政策优惠取得的建设用地，应当用于教育教学设施及其配套设施的建设，不得改变用途。
同案履行及禁止核对
-/
def check_047247a013ef_29 : Rule :=
  ⟨"民办学校依法享受政策优惠取得的建设用地，应当", "用于教育教学设施及其配套设施的建设", "不得", "改变用途", .mustNot⟩
theorem rule_047247a013ef_29 (e : Evidence) :
    review check_047247a013ef_29 e = .met ↔ complete check_047247a013ef_29 e :=
  met_iff check_047247a013ef_29 e
example : tests check_047247a013ef_29 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188
原文节选
第十一条（节选）　尚无条件建立科技馆的县（市），应当利用现有的科技、教育、文化等设施开展科普活动，设立科普画廊、橱窗等。
并列行动分别核对
-/
def check_af2c12cd3728_11 : Rule :=
  ⟨"尚无条件建立科技馆的县（市），应当", "利用现有的科技、教育、文化等设施开展科普活动", "", "设立科普画廊、橱窗等", .must⟩
theorem rule_af2c12cd3728_11 (e : Evidence) :
    review check_af2c12cd3728_11 e = .met ↔ complete check_af2c12cd3728_11 e :=
  met_iff check_af2c12cd3728_11 e
example : tests check_af2c12cd3728_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第八条（节选）　赡养人的配偶以及其他家庭成员应当支持、协助赡养人履行赡养义务，尊重、关心和照料老年人。
并列行动分别核对
-/
def check_d192356ce639_8 : Rule :=
  ⟨"赡养人的配偶以及其他家庭成员应当", "支持、协助赡养人履行赡养义务", "", "尊重、关心和照料老年人", .must⟩
theorem rule_d192356ce639_8 (e : Evidence) :
    review check_d192356ce639_8 e = .met ↔ complete check_d192356ce639_8 e :=
  met_iff check_d192356ce639_8 e
example : tests check_d192356ce639_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第九条（节选）　赡养人应当尊重老年人与配偶共同生活的意愿，不得强行分开赡养。
同案履行及禁止核对
-/
def check_d192356ce639_9 : Rule :=
  ⟨"赡养人应当", "尊重老年人与配偶共同生活的意愿", "不得", "强行分开赡养", .mustNot⟩
theorem rule_d192356ce639_9 (e : Evidence) :
    review check_d192356ce639_9 e = .met ↔ complete check_d192356ce639_9 e :=
  met_iff check_d192356ce639_9 e
example : tests check_d192356ce639_9 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第十二条（节选）　赡养人以及其他家庭成员应当尊重老年人的婚姻自由，不得以任何方式干涉。
同案履行及禁止核对
-/
def check_d192356ce639_12 : Rule :=
  ⟨"赡养人以及其他家庭成员应当", "尊重老年人的婚姻自由", "不得", "以任何方式干涉", .mustNot⟩
theorem rule_d192356ce639_12 (e : Evidence) :
    review check_d192356ce639_12 e = .met ↔ complete check_d192356ce639_12 e :=
  met_iff check_d192356ce639_12 e
example : tests check_d192356ce639_12 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第十三条（节选）　任何组织和个人发现受伤、受困、病饿、迷途的重点保护野生动物，应当采取相应的保护和救护措施，并及时报告和送交当地野生动物保护主管部门。
同案两步履行核对
-/
def check_d9f667b498b0_13 : Rule :=
  ⟨"任何组织和个人发现受伤、受困、病饿、迷途的重点保护野生动物，应当", "采取相应的保护和救护措施", "并", "及时报告和送交当地野生动物保护主管部门", .must⟩
theorem rule_d9f667b498b0_13 (e : Evidence) :
    review check_d9f667b498b0_13 e = .met ↔ complete check_d9f667b498b0_13 e :=
  met_iff check_d9f667b498b0_13 e
example : tests check_d9f667b498b0_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省家庭暴力预防和处置办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017858da49bd7907
原文节选
第二十三条（节选）　国家机关、社会团体、企业事业单位和其他组织以及个人在预防和处置家庭暴力工作中，应当尊重受害人真实意愿，保护当事人隐私。
并列行动分别核对
-/
def check_81c2dab4fc19_23 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和其他组织以及个人在预防和处置家庭暴力工作中，应当", "尊重受害人真实意愿", "", "保护当事人隐私", .must⟩
theorem rule_81c2dab4fc19_23 (e : Evidence) :
    review check_81c2dab4fc19_23 e = .met ↔ complete check_81c2dab4fc19_23 e :=
  met_iff check_81c2dab4fc19_23 e
example : tests check_81c2dab4fc19_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第十六条（节选）　律师查阅、摘抄、复制所承办案件的诉讼文书、技术性鉴定材料和案件所指控的犯罪事实的材料，人民法院、人民检察院应当准许，并提供必要的场所和条件。
同案两步履行核对
-/
def check_772230c88c82_16 : Rule :=
  ⟨"律师查阅、摘抄、复制所承办案件的诉讼文书、技术性鉴定材料和案件所指控的犯罪事实的材料，人民法院、人民检察院应当", "准许", "并", "提供必要的场所和条件", .must⟩
theorem rule_772230c88c82_16 (e : Evidence) :
    review check_772230c88c82_16 e = .met ↔ complete check_772230c88c82_16 e :=
  met_iff check_772230c88c82_16 e
example : tests check_772230c88c82_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第四条（节选）　从事技术贸易活动，必须遵守有关法律、法规，遵循自愿平等、公平竞争、互利有偿、诚实信用、协商一致的原则。
并列行动分别核对
-/
def check_6dd7ebcc7278_4 : Rule :=
  ⟨"从事技术贸易活动，必须", "遵守有关法律、法规", "", "遵循自愿平等、公平竞争、互利有偿、诚实信用、协商一致的原则", .must⟩
theorem rule_6dd7ebcc7278_4 (e : Evidence) :
    review check_6dd7ebcc7278_4 e = .met ↔ complete check_6dd7ebcc7278_4 e :=
  met_iff check_6dd7ebcc7278_4 e
example : tests check_6dd7ebcc7278_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第二十一条（节选）　经营、发布技术广告，经营者和发布者应当查验广告内容是否与有关的技术文件、技术鉴定证书等证明材料一致，不得设计、制作、代理和发布内容不实、证明文件不全的技术广告。
同案履行及禁止核对
-/
def check_6dd7ebcc7278_21 : Rule :=
  ⟨"经营、发布技术广告，经营者和发布者应当", "查验广告内容是否与有关的技术文件、技术鉴定证书等证明材料一致", "不得", "设计、制作、代理和发布内容不实、证明文件不全的技术广告", .mustNot⟩
theorem rule_6dd7ebcc7278_21 (e : Evidence) :
    review check_6dd7ebcc7278_21 e = .met ↔ complete check_6dd7ebcc7278_21 e :=
  met_iff check_6dd7ebcc7278_21 e
example : tests check_6dd7ebcc7278_21 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第三十条（节选）　单位所得的技术贸易价款应纳入财务管理，非技术性的收入，应当分项计算，不得将非技术性收入计入技术性收入。
同案履行及禁止核对
-/
def check_6dd7ebcc7278_30 : Rule :=
  ⟨"单位所得的技术贸易价款应纳入财务管理，非技术性的收入，应当", "分项计算", "不得", "将非技术性收入计入技术性收入", .mustNot⟩
theorem rule_6dd7ebcc7278_30 (e : Evidence) :
    review check_6dd7ebcc7278_30 e = .met ↔ complete check_6dd7ebcc7278_30 e :=
  met_iff check_6dd7ebcc7278_30 e
example : tests check_6dd7ebcc7278_30 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第八条（节选）　机关、团体、企业事业单位和其他组织应当确定档案机构或者档案工作人员负责管理本单位的档案，并对所属单位的档案工作实行监督和指导。
同案两步履行核对
-/
def check_41982529919a_8 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织应当", "确定档案机构或者档案工作人员负责管理本单位的档案", "并", "对所属单位的档案工作实行监督和指导", .must⟩
theorem rule_41982529919a_8 (e : Evidence) :
    review check_41982529919a_8 e = .met ↔ complete check_41982529919a_8 e :=
  met_iff check_41982529919a_8 e
example : tests check_41982529919a_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文节选
第二十一条（节选）　对具有重要历史文化和生态价值的泉域，县级以上人民政府有关部门应当开展泉域文化的发掘、整理、研究和利用工作，保护泉域文化和自然遗产。
并列行动分别核对
-/
def check_24e5e4512db4_21 : Rule :=
  ⟨"对具有重要历史文化和生态价值的泉域，县级以上人民政府有关部门应当", "开展泉域文化的发掘、整理、研究和利用工作", "", "保护泉域文化和自然遗产", .must⟩
theorem rule_24e5e4512db4_21 (e : Evidence) :
    review check_24e5e4512db4_21 e = .met ↔ complete check_24e5e4512db4_21 e :=
  met_iff check_24e5e4512db4_21 e
example : tests check_24e5e4512db4_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第十条（节选）　消费者同意经营者上门推销商品或者服务的，经营者应当出示授权文件和表明身份的证件，并以书面等有效方式向消费者告知推销商品的功能、特性、型号、价格、售后服务和经营地址等内容。
同案两步履行核对
-/
def check_1e40c6ff9d63_10 : Rule :=
  ⟨"消费者同意经营者上门推销商品或者服务的，经营者应当", "出示授权文件和表明身份的证件", "并", "以书面等有效方式向消费者告知推销商品的功能、特性、型号、价格、售后服务和经营地址等内容", .must⟩
theorem rule_1e40c6ff9d63_10 (e : Evidence) :
    review check_1e40c6ff9d63_10 e = .met ↔ complete check_1e40c6ff9d63_10 e :=
  met_iff check_1e40c6ff9d63_10 e
example : tests check_1e40c6ff9d63_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第三十七条（节选）　产生含挥发性有机物废气的生产和服务活动，应当在密闭空间或者设备中进行，并按照有关规定安装和使用污染防治设施。
同案两步履行核对
-/
def check_56943767deaf_37 : Rule :=
  ⟨"产生含挥发性有机物废气的生产和服务活动，应当", "在密闭空间或者设备中进行", "并", "按照有关规定安装和使用污染防治设施", .must⟩
theorem rule_56943767deaf_37 (e : Evidence) :
    review check_56943767deaf_37 e = .met ↔ complete check_56943767deaf_37 e :=
  met_iff check_56943767deaf_37 e
example : tests check_56943767deaf_37 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文节选
第二十四条（节选）　县级以上人民政府农业农村主管部门发现畜禽定点屠宰厂（场）不再具备本条例规定条件的，应当责令停业整顿，并限期整改；
同案两步履行核对
-/
def check_0bf1c96b9d2f_24 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门发现畜禽定点屠宰厂（场）不再具备本条例规定条件的，应当", "责令停业整顿", "并", "限期整改", .must⟩
theorem rule_0bf1c96b9d2f_24 (e : Evidence) :
    review check_0bf1c96b9d2f_24 e = .met ↔ complete check_0bf1c96b9d2f_24 e :=
  met_iff check_0bf1c96b9d2f_24 e
example : tests check_0bf1c96b9d2f_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第三十四条（节选）　省、设区的市人民政府每年应当安排一定数额的科技创新券，支持科技型中小企业购买创新服务、开展技术合作等。
并列行动分别核对
-/
def check_e0be0ffad8fe_34 : Rule :=
  ⟨"省、设区的市人民政府每年应当", "安排一定数额的科技创新券", "", "支持科技型中小企业购买创新服务、开展技术合作等", .must⟩
theorem rule_e0be0ffad8fe_34 (e : Evidence) :
    review check_e0be0ffad8fe_34 e = .met ↔ complete check_e0be0ffad8fe_34 e :=
  met_iff check_e0be0ffad8fe_34 e
example : tests check_e0be0ffad8fe_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第十七条（节选）　应急避难场所应当设置明显标志，并向社会公布。
同案两步履行核对
-/
def check_3b529a425401_17 : Rule :=
  ⟨"应急避难场所应当", "设置明显标志", "并", "向社会公布", .must⟩
theorem rule_3b529a425401_17 (e : Evidence) :
    review check_3b529a425401_17 e = .met ↔ complete check_3b529a425401_17 e :=
  met_iff check_3b529a425401_17 e
example : tests check_3b529a425401_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第二十九条（节选）　接受投诉、举报的部门或者红十字会应当在职责范围内及时调查处理，并将调查处理结果反馈投诉人、举报人。
同案两步履行核对
-/
def check_ff18f64d3188_29 : Rule :=
  ⟨"接受投诉、举报的部门或者红十字会应当", "在职责范围内及时调查处理", "并", "将调查处理结果反馈投诉人、举报人", .must⟩
theorem rule_ff18f64d3188_29 (e : Evidence) :
    review check_ff18f64d3188_29 e = .met ↔ complete check_ff18f64d3188_29 e :=
  met_iff check_ff18f64d3188_29 e
example : tests check_ff18f64d3188_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第十八条（节选）　房地产开发企业销售商品房，应当向购买人明示绿色建筑等级、绿色技术措施以及相关设备设施运行保护要求、保修期限等信息，并在商品房买卖合同、质量保证书和使用说明书中载明。
同案两步履行核对
-/
def check_604cbc00275b_18 : Rule :=
  ⟨"房地产开发企业销售商品房，应当", "向购买人明示绿色建筑等级、绿色技术措施以及相关设备设施运行保护要求、保修期限等信息", "并", "在商品房买卖合同、质量保证书和使用说明书中载明", .must⟩
theorem rule_604cbc00275b_18 (e : Evidence) :
    review check_604cbc00275b_18 e = .met ↔ complete check_604cbc00275b_18 e :=
  met_iff check_604cbc00275b_18 e
example : tests check_604cbc00275b_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省预防和制止餐饮浪费规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1
原文节选
第十四条（节选）　职工食堂、教育机构食堂和餐饮服务经营者，应当按照有关规定将餐厨垃圾交由有资质的企业或者自行资源化处理，不得随意处置。
同案履行及禁止核对
-/
def check_d1ab33cc2c2b_14 : Rule :=
  ⟨"职工食堂、教育机构食堂和餐饮服务经营者，应当", "按照有关规定将餐厨垃圾交由有资质的企业或者自行资源化处理", "不得", "随意处置", .mustNot⟩
theorem rule_d1ab33cc2c2b_14 (e : Evidence) :
    review check_d1ab33cc2c2b_14 e = .met ↔ complete check_d1ab33cc2c2b_14 e :=
  met_iff check_d1ab33cc2c2b_14 e
example : tests check_d1ab33cc2c2b_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省预防和制止餐饮浪费规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1
原文节选
第十七条（节选）　工会、共产主义青年团、妇女联合会等群团组织，应当利用工人文化宫、青少年活动中心、妇女之家等平台，开展预防和制止餐饮浪费宣传教育活动。
并列行动分别核对
-/
def check_d1ab33cc2c2b_17 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会等群团组织，应当", "利用工人文化宫、青少年活动中心、妇女之家等平台", "", "开展预防和制止餐饮浪费宣传教育活动", .must⟩
theorem rule_d1ab33cc2c2b_17 (e : Evidence) :
    review check_d1ab33cc2c2b_17 e = .met ↔ complete check_d1ab33cc2c2b_17 e :=
  met_iff check_d1ab33cc2c2b_17 e
example : tests check_d1ab33cc2c2b_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第四十一条（节选）　对刑满释放的未成年人，未成年犯管教所应当提前通知其父母或者其他监护人按时将其接回，并协助落实安置帮教措施；
同案两步履行核对
-/
def check_e2e5ce352c7f_41 : Rule :=
  ⟨"对刑满释放的未成年人，未成年犯管教所应当", "提前通知其父母或者其他监护人按时将其接回", "并", "协助落实安置帮教措施", .must⟩
theorem rule_e2e5ce352c7f_41 (e : Evidence) :
    review check_e2e5ce352c7f_41 e = .met ↔ complete check_e2e5ce352c7f_41 e :=
  met_iff check_e2e5ce352c7f_41 e
example : tests check_e2e5ce352c7f_41 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山西省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
原文节选
第四十五条（节选）　煤炭、火电、钢铁、焦化、化工、有色金属等行业应当开展清洁生产，依法实施强制性清洁生产审核。
并列行动分别核对
-/
def check_e0ce3311300c_45 : Rule :=
  ⟨"煤炭、火电、钢铁、焦化、化工、有色金属等行业应当", "开展清洁生产", "", "依法实施强制性清洁生产审核", .must⟩
theorem rule_e0ce3311300c_45 (e : Evidence) :
    review check_e0ce3311300c_45 e = .met ↔ complete check_e0ce3311300c_45 e :=
  met_iff check_e0ce3311300c_45 e
example : tests check_e0ce3311300c_45 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
