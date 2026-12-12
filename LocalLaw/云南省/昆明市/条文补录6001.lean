import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文节选
第十一条（节选）　分散、分批开发的新建小区应当按规划留足中小学、幼儿园建设用地，并配套建设。
同案两步履行核对
-/
def check_2bcc2f292a39_11 : Rule :=
  ⟨"分散、分批开发的新建小区应当", "按规划留足中小学、幼儿园建设用地", "并", "配套建设", .must⟩
theorem rule_2bcc2f292a39_11 (e : Evidence) :
    review check_2bcc2f292a39_11 e = .met ↔ complete check_2bcc2f292a39_11 e :=
  met_iff check_2bcc2f292a39_11 e
example : tests check_2bcc2f292a39_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
原文节选
第二十三条（节选）　学校教学建筑，环境噪声，教室和宿舍的采光、通风、照明等环境质量，以及文体活动器材、课桌椅的设置，应当符合国家有关标准，并合理控制班级的学生人数。
同案两步履行核对
-/
def check_72f7661f52a4_23 : Rule :=
  ⟨"学校教学建筑，环境噪声，教室和宿舍的采光、通风、照明等环境质量，以及文体活动器材、课桌椅的设置，应当", "符合国家有关标准", "并", "合理控制班级的学生人数", .must⟩
theorem rule_72f7661f52a4_23 (e : Evidence) :
    review check_72f7661f52a4_23 e = .met ↔ complete check_72f7661f52a4_23 e :=
  met_iff check_72f7661f52a4_23 e
example : tests check_72f7661f52a4_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《昆明市人民代表大会代表议案处理程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a58e26d40
原文节选
第十六条（节选）　市人民政府、市中级人民法院、市人民检察院以及其他有关机关实施市人民代表大会关于议案的相关决议或者决定，以及常委会关于议案的相关决议、决定或者审议意见，应当制定实施方案，并书面报告常委会。
同案两步履行核对
-/
def check_d6e0292b4402_16 : Rule :=
  ⟨"市人民政府、市中级人民法院、市人民检察院以及其他有关机关实施市人民代表大会关于议案的相关决议或者决定，以及常委会关于议案的相关决议、决定或者审议意见，应当", "制定实施方案", "并", "书面报告常委会", .must⟩
theorem rule_d6e0292b4402_16 (e : Evidence) :
    review check_d6e0292b4402_16 e = .met ↔ complete check_d6e0292b4402_16 e :=
  met_iff check_d6e0292b4402_16 e
example : tests check_d6e0292b4402_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第五十条（节选）　常务委员会或者有关委员会应当健全立法专家顾问制度，完善立法专家结构和管理办法。
并列行动分别核对
-/
def check_ad2f08168a05_50 : Rule :=
  ⟨"常务委员会或者有关委员会应当", "健全立法专家顾问制度", "", "完善立法专家结构和管理办法", .must⟩
theorem rule_ad2f08168a05_50 (e : Evidence) :
    review check_ad2f08168a05_50 e = .met ↔ complete check_ad2f08168a05_50 e :=
  met_iff check_ad2f08168a05_50 e
example : tests check_ad2f08168a05_50 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第十三条（节选）　新城区开发、旧城区改造、居住小区建设和体育场馆、飞机场、火车站、城市轨道交通车站、长途汽车站、码头，以及大型商业中心、大型文化娱乐场所、旅游景点等工程项目的规划、建设，应当按照规划要求和相关标准配套建设相应的公共汽车客运服务设施，并与主体工程同步设计、同步建设、同步交付使用。
同案两步履行核对
-/
def check_d63762267307_13 : Rule :=
  ⟨"新城区开发、旧城区改造、居住小区建设和体育场馆、飞机场、火车站、城市轨道交通车站、长途汽车站、码头，以及大型商业中心、大型文化娱乐场所、旅游景点等工程项目的规划、建设，应当", "按照规划要求和相关标准配套建设相应的公共汽车客运服务设施", "并", "与主体工程同步设计、同步建设、同步交付使用", .must⟩
theorem rule_d63762267307_13 (e : Evidence) :
    review check_d63762267307_13 e = .met ↔ complete check_d63762267307_13 e :=
  met_iff check_d63762267307_13 e
example : tests check_d63762267307_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第十六条（节选）　从事公共汽车客运应当依法取得相关客运运营许可，并按照本条例规定取得公共汽车客运线路运营许可。
同案两步履行核对
-/
def check_d63762267307_16 : Rule :=
  ⟨"从事公共汽车客运应当", "依法取得相关客运运营许可", "并", "按照本条例规定取得公共汽车客运线路运营许可", .must⟩
theorem rule_d63762267307_16 (e : Evidence) :
    review check_d63762267307_16 e = .met ↔ complete check_d63762267307_16 e :=
  met_iff check_d63762267307_16 e
example : tests check_d63762267307_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第二十六条（节选）　建设单位或者个人申请规划许可，应当提交有关材料，并对其申报材料的真实性、准确性和合法性负责。
同案两步履行核对
-/
def check_56aa018d56cd_26 : Rule :=
  ⟨"建设单位或者个人申请规划许可，应当", "提交有关材料", "并", "对其申报材料的真实性、准确性和合法性负责", .must⟩
theorem rule_56aa018d56cd_26 (e : Evidence) :
    review check_56aa018d56cd_26 e = .met ↔ complete check_56aa018d56cd_26 e :=
  met_iff check_56aa018d56cd_26 e
example : tests check_56aa018d56cd_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第十五条（节选）　城市地下管线工程应当按照规划要求和技术规范设计横向过街管和接户管，并与主管道同步实施。
同案两步履行核对
-/
def check_7ada2b8e38d2_15 : Rule :=
  ⟨"城市地下管线工程应当", "按照规划要求和技术规范设计横向过街管和接户管", "并", "与主管道同步实施", .must⟩
theorem rule_7ada2b8e38d2_15 (e : Evidence) :
    review check_7ada2b8e38d2_15 e = .met ↔ complete check_7ada2b8e38d2_15 e :=
  met_iff check_7ada2b8e38d2_15 e
example : tests check_7ada2b8e38d2_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第九条（节选）　城市轨道交通线网规划和城市轨道交通建设规划应当纳入城乡总体规划，并与土地利用总体规划相衔接。
同案两步履行核对
-/
def check_9fe057337e06_9 : Rule :=
  ⟨"城市轨道交通线网规划和城市轨道交通建设规划应当", "纳入城乡总体规划", "并", "与土地利用总体规划相衔接", .must⟩
theorem rule_9fe057337e06_9 (e : Evidence) :
    review check_9fe057337e06_9 e = .met ↔ complete check_9fe057337e06_9 e :=
  met_iff check_9fe057337e06_9 e
example : tests check_9fe057337e06_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第三十七条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当采取密闭或者其他措施防止物料遗撒造成扬尘污染，并按照规定的路线和时间行驶。
同案两步履行核对
-/
def check_2de1d706e95b_37 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当", "采取密闭或者其他措施防止物料遗撒造成扬尘污染", "并", "按照规定的路线和时间行驶", .must⟩
theorem rule_2de1d706e95b_37 (e : Evidence) :
    review check_2de1d706e95b_37 e = .met ↔ complete check_2de1d706e95b_37 e :=
  met_iff check_2de1d706e95b_37 e
example : tests check_2de1d706e95b_37 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文节选
第十七条（节选）　工会劳动法律监督员依法履行职责，用人单位应当予以配合，不得拒绝、阻挠、刁难。
同案履行及禁止核对
-/
def check_34dc228e38ec_17 : Rule :=
  ⟨"工会劳动法律监督员依法履行职责，用人单位应当", "予以配合", "不得", "拒绝、阻挠、刁难", .mustNot⟩
theorem rule_34dc228e38ec_17 (e : Evidence) :
    review check_34dc228e38ec_17 e = .met ↔ complete check_34dc228e38ec_17 e :=
  met_iff check_34dc228e38ec_17 e
example : tests check_34dc228e38ec_17 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第九条（节选）　工资应当以货币形式支付，不得以实物、有价证券等其他形式替代货币支付。
同案履行及禁止核对
-/
def check_3aa9a383fe68_9 : Rule :=
  ⟨"工资应当", "以货币形式支付", "不得", "以实物、有价证券等其他形式替代货币支付", .mustNot⟩
theorem rule_3aa9a383fe68_9 (e : Evidence) :
    review check_3aa9a383fe68_9 e = .met ↔ complete check_3aa9a383fe68_9 e :=
  met_iff check_3aa9a383fe68_9 e
example : tests check_3aa9a383fe68_9 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第十五条（节选）　经批准迁移的不可移动文物，迁移过程中应当保证文物的完整，不得中止迁移。
同案履行及禁止核对
-/
def check_1205c19a06f3_15 : Rule :=
  ⟨"经批准迁移的不可移动文物，迁移过程中应当", "保证文物的完整", "不得", "中止迁移", .mustNot⟩
theorem rule_1205c19a06f3_15 (e : Evidence) :
    review check_1205c19a06f3_15 e = .met ↔ complete check_1205c19a06f3_15 e :=
  met_iff check_1205c19a06f3_15 e
example : tests check_1205c19a06f3_15 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第十五条（节选）　国家机关、社会团体、企业事业单位和其他组织及其工作人员在公务活动中形成的档案资料，应当依法进行收集、整理，并在规定期限内移交本单位档案机构集中管理。
同案两步履行核对
-/
def check_89fe06818301_15 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和其他组织及其工作人员在公务活动中形成的档案资料，应当", "依法进行收集、整理", "并", "在规定期限内移交本单位档案机构集中管理", .must⟩
theorem rule_89fe06818301_15 (e : Evidence) :
    review check_89fe06818301_15 e = .met ↔ complete check_89fe06818301_15 e :=
  met_iff check_89fe06818301_15 e
example : tests check_89fe06818301_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第二十七条（节选）　农村生活垃圾处理应当推行户分类、村收集、乡（镇）转运、县（市、区）处置的模式，并参照上述规定分类收集、分类运输。
同案两步履行核对
-/
def check_8e05d4791ce3_27 : Rule :=
  ⟨"农村生活垃圾处理应当", "推行户分类、村收集、乡（镇）转运、县（市、区）处置的模式", "并", "参照上述规定分类收集、分类运输", .must⟩
theorem rule_8e05d4791ce3_27 (e : Evidence) :
    review check_8e05d4791ce3_27 e = .met ↔ complete check_8e05d4791ce3_27 e :=
  met_iff check_8e05d4791ce3_27 e
example : tests check_8e05d4791ce3_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第三十条（节选）　在石林风景名胜区游览区进行经营活动，应当在石林风景名胜区管理机构指定的地点经营，不得游动叫卖和强行兜售商品。
同案履行及禁止核对
-/
def check_55771e4f3040_30 : Rule :=
  ⟨"在石林风景名胜区游览区进行经营活动，应当", "在石林风景名胜区管理机构指定的地点经营", "不得", "游动叫卖和强行兜售商品", .mustNot⟩
theorem rule_55771e4f3040_30 (e : Evidence) :
    review check_55771e4f3040_30 e = .met ↔ complete check_55771e4f3040_30 e :=
  met_iff check_55771e4f3040_30 e
example : tests check_55771e4f3040_30 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第三十四条（节选）　营运客车应当按指定的时间、路线行驶，不得在道路上停车等候、沿街揽客或者在站点外上下乘客。
同案履行及禁止核对
-/
def check_fbea430a187b_34 : Rule :=
  ⟨"营运客车应当", "按指定的时间、路线行驶", "不得", "在道路上停车等候、沿街揽客或者在站点外上下乘客", .mustNot⟩
theorem rule_fbea430a187b_34 (e : Evidence) :
    review check_fbea430a187b_34 e = .met ↔ complete check_fbea430a187b_34 e :=
  met_iff check_fbea430a187b_34 e
example : tests check_fbea430a187b_34 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第四十二条（节选）　电动自行车应当在停车场或者规定地点停放，不得妨碍其他车辆和行人通行。
同案履行及禁止核对
-/
def check_fbea430a187b_42 : Rule :=
  ⟨"电动自行车应当", "在停车场或者规定地点停放", "不得", "妨碍其他车辆和行人通行", .mustNot⟩
theorem rule_fbea430a187b_42 (e : Evidence) :
    review check_fbea430a187b_42 e = .met ↔ complete check_fbea430a187b_42 e :=
  met_iff check_fbea430a187b_42 e
example : tests check_fbea430a187b_42 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第五十四条（节选）　发生仅造成财产损失的交通事故，当事人对事故事实及成因无争议的，应当在采取照相等方式固定现场证据后立即撤离现场，不得影响道路畅通。
同案履行及禁止核对
-/
def check_fbea430a187b_54 : Rule :=
  ⟨"发生仅造成财产损失的交通事故，当事人对事故事实及成因无争议的，应当", "在采取照相等方式固定现场证据后立即撤离现场", "不得", "影响道路畅通", .mustNot⟩
theorem rule_fbea430a187b_54 (e : Evidence) :
    review check_fbea430a187b_54 e = .met ↔ complete check_fbea430a187b_54 e :=
  met_iff check_fbea430a187b_54 e
example : tests check_fbea430a187b_54 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
