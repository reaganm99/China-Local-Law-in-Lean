import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第十六条（节选）　市、区县工业和信息化部门应当指导企业技术改造项目依法办理核准或者备案手续，并对企业技术改造项目实施全生命周期管理服务。
同案两步履行核对
-/
def check_0a7fa5f7b162_16 : Rule :=
  ⟨"市、区县工业和信息化部门应当", "指导企业技术改造项目依法办理核准或者备案手续", "并", "对企业技术改造项目实施全生命周期管理服务", .must⟩
theorem rule_0a7fa5f7b162_16 (e : Evidence) :
    review check_0a7fa5f7b162_16 e = .met ↔ complete check_0a7fa5f7b162_16 e :=
  met_iff check_0a7fa5f7b162_16 e
example : tests check_0a7fa5f7b162_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第十条（节选）　新建、改建、扩建学校、幼儿园、医院、景区、汽车站、火车站、飞机场、码头以及其他客流集中的公共场所，应当在项目用地范围内规划落客区，并与主体工程同时交付使用。
同案两步履行核对
-/
def check_097c51d32d21_10 : Rule :=
  ⟨"新建、改建、扩建学校、幼儿园、医院、景区、汽车站、火车站、飞机场、码头以及其他客流集中的公共场所，应当", "在项目用地范围内规划落客区", "并", "与主体工程同时交付使用", .must⟩
theorem rule_097c51d32d21_10 (e : Evidence) :
    review check_097c51d32d21_10 e = .met ↔ complete check_097c51d32d21_10 e :=
  met_iff check_097c51d32d21_10 e
example : tests check_097c51d32d21_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第八十五条（节选）　对超越资质进行设计或者未按照规划条件、建设工程规划设计要求设计的单位，城乡规划主管部门、城市管理行政执法部门应当将其纳入诚信档案不良记录，同时告知有关资质管理部门依法处理。
同案两步履行核对
-/
def check_e171b07aa5df_85 : Rule :=
  ⟨"对超越资质进行设计或者未按照规划条件、建设工程规划设计要求设计的单位，城乡规划主管部门、城市管理行政执法部门应当", "将其纳入诚信档案不良记录", "同时", "告知有关资质管理部门依法处理", .must⟩
theorem rule_e171b07aa5df_85 (e : Evidence) :
    review check_e171b07aa5df_85 e = .met ↔ complete check_e171b07aa5df_85 e :=
  met_iff check_e171b07aa5df_85 e
example : tests check_e171b07aa5df_85 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第三十三条（节选）　招聘信息、房屋租赁、失物招领等信息广告应当张贴在指定位置，不得随意张贴。
同案履行及禁止核对
-/
def check_62465ef20e47_33 : Rule :=
  ⟨"招聘信息、房屋租赁、失物招领等信息广告应当", "张贴在指定位置", "不得", "随意张贴", .mustNot⟩
theorem rule_62465ef20e47_33 (e : Evidence) :
    review check_62465ef20e47_33 e = .met ↔ complete check_62465ef20e47_33 e :=
  met_iff check_62465ef20e47_33 e
example : tests check_62465ef20e47_33 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第三十六条（节选）　城市更新范围内无审批手续、审批手续不全或者现状与原审批不符的建筑，区县人民政府应当组织有关部门进行调查、认定，并依法予以处理。
同案两步履行核对
-/
def check_ee104240cedd_36 : Rule :=
  ⟨"城市更新范围内无审批手续、审批手续不全或者现状与原审批不符的建筑，区县人民政府应当", "组织有关部门进行调查、认定", "并", "依法予以处理", .must⟩
theorem rule_ee104240cedd_36 (e : Evidence) :
    review check_ee104240cedd_36 e = .met ↔ complete check_ee104240cedd_36 e :=
  met_iff check_ee104240cedd_36 e
example : tests check_ee104240cedd_36 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第十一条（节选）　在城市供热主管网到达的地区进行房地产开发的单位，应当配套建设用热设施，并代热用户向供热主管部门缴纳城市供热工程建设资金。
同案两步履行核对
-/
def check_85792f03d51e_11 : Rule :=
  ⟨"在城市供热主管网到达的地区进行房地产开发的单位，应当", "配套建设用热设施", "并", "代热用户向供热主管部门缴纳城市供热工程建设资金", .must⟩
theorem rule_85792f03d51e_11 (e : Evidence) :
    review check_85792f03d51e_11 e = .met ↔ complete check_85792f03d51e_11 e :=
  met_iff check_85792f03d51e_11 e
example : tests check_85792f03d51e_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
原文节选
第十条（节选）　场所内陈列物应当符合本宗教教义教规，不得含有损害国家利益和社会公共利益的内容。
同案履行及禁止核对
-/
def check_4ffb1ac4cf33_10 : Rule :=
  ⟨"场所内陈列物应当", "符合本宗教教义教规", "不得", "含有损害国家利益和社会公共利益的内容", .mustNot⟩
theorem rule_4ffb1ac4cf33_10 (e : Evidence) :
    review check_4ffb1ac4cf33_10 e = .met ↔ complete check_4ffb1ac4cf33_10 e :=
  met_iff check_4ffb1ac4cf33_10 e
example : tests check_4ffb1ac4cf33_10 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第六十九条（节选）　单位或者个人造成城市功能照明设施损坏的,应当采取保护措施，并立即报告维护管理单位。
同案两步履行核对
-/
def check_1d68ba7b3e30_69 : Rule :=
  ⟨"单位或者个人造成城市功能照明设施损坏的,应当", "采取保护措施", "并", "立即报告维护管理单位", .must⟩
theorem rule_1d68ba7b3e30_69 (e : Evidence) :
    review check_1d68ba7b3e30_69 e = .met ↔ complete check_1d68ba7b3e30_69 e :=
  met_iff check_1d68ba7b3e30_69 e
example : tests check_1d68ba7b3e30_69 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第九条（节选）　专项规划应当划定户外广告的禁设区、限设区和展示区，实施分区管理。
并列行动分别核对
-/
def check_3dd15d4afca7_9 : Rule :=
  ⟨"专项规划应当", "划定户外广告的禁设区、限设区和展示区", "", "实施分区管理", .must⟩
theorem rule_3dd15d4afca7_9 (e : Evidence) :
    review check_3dd15d4afca7_9 e = .met ↔ complete check_3dd15d4afca7_9 e :=
  met_iff check_3dd15d4afca7_9 e
example : tests check_3dd15d4afca7_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第二十条（节选）　房屋登记机构应当在房屋登记簿上予以记载，并在补发的证书或者登记证明上注明补发。
同案两步履行核对
-/
def check_94a182d77e32_20 : Rule :=
  ⟨"房屋登记机构应当", "在房屋登记簿上予以记载", "并", "在补发的证书或者登记证明上注明补发", .must⟩
theorem rule_94a182d77e32_20 (e : Evidence) :
    review check_94a182d77e32_20 e = .met ↔ complete check_94a182d77e32_20 e :=
  met_iff check_94a182d77e32_20 e
example : tests check_94a182d77e32_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第六十条（节选）　对符合设立条件的最高额抵押权登记申请，房屋登记机构应当将抵押人、抵押权人和债务人的姓名或者名称、最高债权额、债权确定的期间、登记时间记载于房屋登记簿，并明确记载其为最高额抵押权。
同案两步履行核对
-/
def check_94a182d77e32_60 : Rule :=
  ⟨"对符合设立条件的最高额抵押权登记申请，房屋登记机构应当", "将抵押人、抵押权人和债务人的姓名或者名称、最高债权额、债权确定的期间、登记时间记载于房屋登记簿", "并", "明确记载其为最高额抵押权", .must⟩
theorem rule_94a182d77e32_60 (e : Evidence) :
    review check_94a182d77e32_60 e = .met ↔ complete check_94a182d77e32_60 e :=
  met_iff check_94a182d77e32_60 e
example : tests check_94a182d77e32_60 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第六条（节选）　国家所有和集体所有的林地，应当用于发展林业生产，不得擅自改变用途。
同案履行及禁止核对
-/
def check_600cb1eb0c98_6 : Rule :=
  ⟨"国家所有和集体所有的林地，应当", "用于发展林业生产", "不得", "擅自改变用途", .mustNot⟩
theorem rule_600cb1eb0c98_6 (e : Evidence) :
    review check_600cb1eb0c98_6 e = .met ↔ complete check_600cb1eb0c98_6 e :=
  met_iff check_600cb1eb0c98_6 e
example : tests check_600cb1eb0c98_6 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第三十四条（节选）　取水单位或者个人应当安装符合国家技术标准的计量设施，并保证计量设施正常运行。
同案两步履行核对
-/
def check_c2dd07cbd482_34 : Rule :=
  ⟨"取水单位或者个人应当", "安装符合国家技术标准的计量设施", "并", "保证计量设施正常运行", .must⟩
theorem rule_c2dd07cbd482_34 (e : Evidence) :
    review check_c2dd07cbd482_34 e = .met ↔ complete check_c2dd07cbd482_34 e :=
  met_iff check_c2dd07cbd482_34 e
example : tests check_c2dd07cbd482_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第三十五条（节选）　取水单位或者个人应当按照取水许可证的规定取水，并按规定缴纳水资源税。
同案两步履行核对
-/
def check_c2dd07cbd482_35 : Rule :=
  ⟨"取水单位或者个人应当", "按照取水许可证的规定取水", "并", "按规定缴纳水资源税", .must⟩
theorem rule_c2dd07cbd482_35 (e : Evidence) :
    review check_c2dd07cbd482_35 e = .met ↔ complete check_c2dd07cbd482_35 e :=
  met_iff check_c2dd07cbd482_35 e
example : tests check_c2dd07cbd482_35 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第二十二条（节选）　全市研究开发经费占全市国内生产总值的比例应当高于百分之一点五，并逐步增加到百分之二以上。
同案两步履行核对
-/
def check_a73b39daba73_22 : Rule :=
  ⟨"全市研究开发经费占全市国内生产总值的比例应当", "高于百分之一点五", "并", "逐步增加到百分之二以上", .must⟩
theorem rule_a73b39daba73_22 (e : Evidence) :
    review check_a73b39daba73_22 e = .met ↔ complete check_a73b39daba73_22 e :=
  met_iff check_a73b39daba73_22 e
example : tests check_a73b39daba73_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第十九条（节选）　农业灌溉应当完善计量设施，逐步实行计量收费。
并列行动分别核对
-/
def check_284707f7a9b2_19 : Rule :=
  ⟨"农业灌溉应当", "完善计量设施", "", "逐步实行计量收费", .must⟩
theorem rule_284707f7a9b2_19 (e : Evidence) :
    review check_284707f7a9b2_19 e = .met ↔ complete check_284707f7a9b2_19 e :=
  met_iff check_284707f7a9b2_19 e
example : tests check_284707f7a9b2_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第十六条（节选）　城市道路应当保障自行车交通、步行交通的通行空间，合理设置非机动车道、人行道和自行车停放区。
并列行动分别核对
-/
def check_4e3e1f2a03cc_16 : Rule :=
  ⟨"城市道路应当", "保障自行车交通、步行交通的通行空间", "", "合理设置非机动车道、人行道和自行车停放区", .must⟩
theorem rule_4e3e1f2a03cc_16 (e : Evidence) :
    review check_4e3e1f2a03cc_16 e = .met ↔ complete check_4e3e1f2a03cc_16 e :=
  met_iff check_4e3e1f2a03cc_16 e
example : tests check_4e3e1f2a03cc_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第十九条（节选）　新闻媒体应当开展急救知识与技能公益宣传，倡导自救互救理念。
并列行动分别核对
-/
def check_cbf5d8cc7190_19 : Rule :=
  ⟨"新闻媒体应当", "开展急救知识与技能公益宣传", "", "倡导自救互救理念", .must⟩
theorem rule_cbf5d8cc7190_19 (e : Evidence) :
    review check_cbf5d8cc7190_19 e = .met ↔ complete check_cbf5d8cc7190_19 e :=
  met_iff check_cbf5d8cc7190_19 e
example : tests check_cbf5d8cc7190_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
