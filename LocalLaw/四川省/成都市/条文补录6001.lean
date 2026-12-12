import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《成都市人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822b8de64b2
原文节选
第二十条（节选）　研究处理情况报告应当说明研究处理的方案、过程、内容以及其他需要说明的问题，并事先送市人大有关专门委员会或者常委会工作机构征求意见。
同案两步履行核对
-/
def check_f1fee392650e_20 : Rule :=
  ⟨"研究处理情况报告应当", "说明研究处理的方案、过程、内容以及其他需要说明的问题", "并", "事先送市人大有关专门委员会或者常委会工作机构征求意见", .must⟩
theorem rule_f1fee392650e_20 (e : Evidence) :
    review check_f1fee392650e_20 e = .met ↔ complete check_f1fee392650e_20 e :=
  met_iff check_f1fee392650e_20 e
example : tests check_f1fee392650e_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《成都市促进律师业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15303fa5f2e91
原文节选
第二十条（节选）　律师、律师事务所应当规范接受委托、收取费用，不得以诋毁其他律师事务所、律师或者支付介绍费等不正当手段承揽业务。
同案履行及禁止核对
-/
def check_ec88b77a0d40_20 : Rule :=
  ⟨"律师、律师事务所应当", "规范接受委托、收取费用", "不得", "以诋毁其他律师事务所、律师或者支付介绍费等不正当手段承揽业务", .mustNot⟩
theorem rule_ec88b77a0d40_20 (e : Evidence) :
    review check_ec88b77a0d40_20 e = .met ↔ complete check_ec88b77a0d40_20 e :=
  met_iff check_ec88b77a0d40_20 e
example : tests check_ec88b77a0d40_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第二十四条（节选）　犬只经营活动应当在符合规定的场所进行，不得违法占用公共场地。
同案履行及禁止核对
-/
def check_ee8c05b55d4d_24 : Rule :=
  ⟨"犬只经营活动应当", "在符合规定的场所进行", "不得", "违法占用公共场地", .mustNot⟩
theorem rule_ee8c05b55d4d_24 (e : Evidence) :
    review check_ee8c05b55d4d_24 e = .met ↔ complete check_ee8c05b55d4d_24 e :=
  met_iff check_ee8c05b55d4d_24 e
example : tests check_ee8c05b55d4d_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第三条（节选）　养老服务的发展应当遵循政府主导、社会参与、市场运作、统筹发展、保障基本、适度普惠的原则，并与本市经济社会发展水平相适应。
同案两步履行核对
-/
def check_f429f881d0e9_3 : Rule :=
  ⟨"养老服务的发展应当", "遵循政府主导、社会参与、市场运作、统筹发展、保障基本、适度普惠的原则", "并", "与本市经济社会发展水平相适应", .must⟩
theorem rule_f429f881d0e9_3 (e : Evidence) :
    review check_f429f881d0e9_3 e = .met ↔ complete check_f429f881d0e9_3 e :=
  met_iff check_f429f881d0e9_3 e
example : tests check_f429f881d0e9_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文节选
第二十九条（节选）　历史地名保护应当纳入地名规划，并与历史文化名城、名镇、名村保护规划相衔接。
同案两步履行核对
-/
def check_9d4a7a2729ee_29 : Rule :=
  ⟨"历史地名保护应当", "纳入地名规划", "并", "与历史文化名城、名镇、名村保护规划相衔接", .must⟩
theorem rule_9d4a7a2729ee_29 (e : Evidence) :
    review check_9d4a7a2729ee_29 e = .met ↔ complete check_9d4a7a2729ee_29 e :=
  met_iff check_9d4a7a2729ee_29 e
example : tests check_9d4a7a2729ee_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第二十二条（节选）　在本市行驶的机动车和使用的非道路移动机械、船舶，应当达到本市执行的大气污染物排放标准，不得排放黑烟或者其他明显可视污染物。
同案履行及禁止核对
-/
def check_e5d34c41c2db_22 : Rule :=
  ⟨"在本市行驶的机动车和使用的非道路移动机械、船舶，应当", "达到本市执行的大气污染物排放标准", "不得", "排放黑烟或者其他明显可视污染物", .mustNot⟩
theorem rule_e5d34c41c2db_22 (e : Evidence) :
    review check_e5d34c41c2db_22 e = .met ↔ complete check_e5d34c41c2db_22 e :=
  met_iff check_e5d34c41c2db_22 e
example : tests check_e5d34c41c2db_22 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第二十六条（节选）　从事客运出租汽车经营服务的驾驶员，应当按照本条例规定取得客运出租汽车驾驶员从业资格证（以下简称驾驶员从业资格证），并办理从业资格注册或者报备手续。
同案两步履行核对
-/
def check_113683b3c590_26 : Rule :=
  ⟨"从事客运出租汽车经营服务的驾驶员，应当", "按照本条例规定取得客运出租汽车驾驶员从业资格证（以下简称驾驶员从业资格证）", "并", "办理从业资格注册或者报备手续", .must⟩
theorem rule_113683b3c590_26 (e : Evidence) :
    review check_113683b3c590_26 e = .met ↔ complete check_113683b3c590_26 e :=
  met_iff check_113683b3c590_26 e
example : tests check_113683b3c590_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第四十九条（节选）　经营者、驾驶员及有关从业人员应当遵守国家网络数据和信息安全有关规定，不得窃取、泄露、出售或者非法向他人提供乘客信息。
同案履行及禁止核对
-/
def check_113683b3c590_49 : Rule :=
  ⟨"经营者、驾驶员及有关从业人员应当", "遵守国家网络数据和信息安全有关规定", "不得", "窃取、泄露、出售或者非法向他人提供乘客信息", .mustNot⟩
theorem rule_113683b3c590_49 (e : Evidence) :
    review check_113683b3c590_49 e = .met ↔ complete check_113683b3c590_49 e :=
  met_iff check_113683b3c590_49 e
example : tests check_113683b3c590_49 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第二十九条（节选）　市和区(市)县人民政府应当建立职业技能实训基地，向社会提供示范性技能训练和职业技能鉴定服务。
并列行动分别核对
-/
def check_b038cac912cf_29 : Rule :=
  ⟨"市和区(市)县人民政府应当", "建立职业技能实训基地", "", "向社会提供示范性技能训练和职业技能鉴定服务", .must⟩
theorem rule_b038cac912cf_29 (e : Evidence) :
    review check_b038cac912cf_29 e = .met ↔ complete check_b038cac912cf_29 e :=
  met_iff check_b038cac912cf_29 e
example : tests check_b038cac912cf_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第十八条（节选）　建（构）筑物屋顶，临街的阳台、窗台、观景台、外走廊应当保持整洁，不得堆放、吊挂影响市容的物品。
同案履行及禁止核对
-/
def check_20990d653258_18 : Rule :=
  ⟨"建（构）筑物屋顶，临街的阳台、窗台、观景台、外走廊应当", "保持整洁", "不得", "堆放、吊挂影响市容的物品", .mustNot⟩
theorem rule_20990d653258_18 (e : Evidence) :
    review check_20990d653258_18 e = .met ↔ complete check_20990d653258_18 e :=
  met_iff check_20990d653258_18 e
example : tests check_20990d653258_18 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第十八条（节选）　施工现场的管理人员和技术工人应当按照规定取得岗位证书，并佩戴标明其岗位的工作卡。
同案两步履行核对
-/
def check_d299359a93b4_18 : Rule :=
  ⟨"施工现场的管理人员和技术工人应当", "按照规定取得岗位证书", "并", "佩戴标明其岗位的工作卡", .must⟩
theorem rule_d299359a93b4_18 (e : Evidence) :
    review check_d299359a93b4_18 e = .met ↔ complete check_d299359a93b4_18 e :=
  met_iff check_d299359a93b4_18 e
example : tests check_d299359a93b4_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第二十条（节选）　户外广告应当按照批准的位置、形式、规格、效果图进行设置，不得擅自变更。
同案履行及禁止核对
-/
def check_1d3a7abe210d_20 : Rule :=
  ⟨"户外广告应当", "按照批准的位置、形式、规格、效果图进行设置", "不得", "擅自变更", .mustNot⟩
theorem rule_1d3a7abe210d_20 (e : Evidence) :
    review check_1d3a7abe210d_20 e = .met ↔ complete check_1d3a7abe210d_20 e :=
  met_iff check_1d3a7abe210d_20 e
example : tests check_1d3a7abe210d_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第十六条（节选）　房屋使用安全责任人履行房屋使用安全管理义务，以及房屋使用安全管理部门或者街道办事处、镇人民政府履行房屋使用安全监督管理职责时，相关业主、使用人应当予以配合，不得拒绝或者阻挠。
同案履行及禁止核对
-/
def check_fdf4e9e1e583_16 : Rule :=
  ⟨"房屋使用安全责任人履行房屋使用安全管理义务，以及房屋使用安全管理部门或者街道办事处、镇人民政府履行房屋使用安全监督管理职责时，相关业主、使用人应当", "予以配合", "不得", "拒绝或者阻挠", .mustNot⟩
theorem rule_fdf4e9e1e583_16 (e : Evidence) :
    review check_fdf4e9e1e583_16 e = .met ↔ complete check_fdf4e9e1e583_16 e :=
  met_iff check_fdf4e9e1e583_16 e
example : tests check_fdf4e9e1e583_16 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第三十三条（节选）　在本市从事房屋安全鉴定活动的机构应当具备相应的资质、专业技术人员、检测仪器设备、办公场地和注册资金，并能够独立承担民事责任。
同案两步履行核对
-/
def check_fdf4e9e1e583_33 : Rule :=
  ⟨"在本市从事房屋安全鉴定活动的机构应当", "具备相应的资质、专业技术人员、检测仪器设备、办公场地和注册资金", "并", "能够独立承担民事责任", .must⟩
theorem rule_fdf4e9e1e583_33 (e : Evidence) :
    review check_fdf4e9e1e583_33 e = .met ↔ complete check_fdf4e9e1e583_33 e :=
  met_iff check_fdf4e9e1e583_33 e
example : tests check_fdf4e9e1e583_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第三十八条（节选）　寄宿制学校的学生有擅自外出、夜不归宿等非正常情形的，学校应当及时寻找，并告知其父母或者其他监护人。
同案两步履行核对
-/
def check_999769ae7558_38 : Rule :=
  ⟨"寄宿制学校的学生有擅自外出、夜不归宿等非正常情形的，学校应当", "及时寻找", "并", "告知其父母或者其他监护人", .must⟩
theorem rule_999769ae7558_38 (e : Evidence) :
    review check_999769ae7558_38 e = .met ↔ complete check_999769ae7558_38 e :=
  met_iff check_999769ae7558_38 e
example : tests check_999769ae7558_38 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第五十四条（节选）　水库、池塘等可能危害未成年人安全的设施的所有者、管理者或者使用者应当在显著位置设置安全警示标识，并采取必要的安全防护措施。
同案两步履行核对
-/
def check_999769ae7558_54 : Rule :=
  ⟨"水库、池塘等可能危害未成年人安全的设施的所有者、管理者或者使用者应当", "在显著位置设置安全警示标识", "并", "采取必要的安全防护措施", .must⟩
theorem rule_999769ae7558_54 (e : Evidence) :
    review check_999769ae7558_54 e = .met ↔ complete check_999769ae7558_54 e :=
  met_iff check_999769ae7558_54 e
example : tests check_999769ae7558_54 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《成都市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86
原文节选
第三十一条（节选）　取水单位或者个人应当按照水行政主管部门下达的取水计划取水，并依法交纳水资源费。
同案两步履行核对
-/
def check_a0564e1806c3_31 : Rule :=
  ⟨"取水单位或者个人应当", "按照水行政主管部门下达的取水计划取水", "并", "依法交纳水资源费", .must⟩
theorem rule_a0564e1806c3_31 (e : Evidence) :
    review check_a0564e1806c3_31 e = .met ↔ complete check_a0564e1806c3_31 e :=
  met_iff check_a0564e1806c3_31 e
example : tests check_a0564e1806c3_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第十八条（节选）　实行施工图设计文件自审承诺制的项目，建设、设计单位应当确保施工图设计文件符合绿色建筑执行要求，并予以书面承诺。
同案两步履行核对
-/
def check_f0914e60044f_18 : Rule :=
  ⟨"实行施工图设计文件自审承诺制的项目，建设、设计单位应当", "确保施工图设计文件符合绿色建筑执行要求", "并", "予以书面承诺", .must⟩
theorem rule_f0914e60044f_18 (e : Evidence) :
    review check_f0914e60044f_18 e = .met ↔ complete check_f0914e60044f_18 e :=
  met_iff check_f0914e60044f_18 e
example : tests check_f0914e60044f_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第五十八条（节选）　按照本条例规定受到处罚的单位或者个人，相关行业主管部门应当将其处罚情况作为不良行为予以记录，并依法依规采取失信惩戒措施。
同案两步履行核对
-/
def check_f0914e60044f_58 : Rule :=
  ⟨"按照本条例规定受到处罚的单位或者个人，相关行业主管部门应当", "将其处罚情况作为不良行为予以记录", "并", "依法依规采取失信惩戒措施", .must⟩
theorem rule_f0914e60044f_58 (e : Evidence) :
    review check_f0914e60044f_58 e = .met ↔ complete check_f0914e60044f_58 e :=
  met_iff check_f0914e60044f_58 e
example : tests check_f0914e60044f_58 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第三十五条（节选）　职业院校应当利用现有公共实训基地资源为企业职工技能培训和继续教育提供服务，并为合作企业优先推荐毕业生。
同案两步履行核对
-/
def check_76cf1a8fa0d1_35 : Rule :=
  ⟨"职业院校应当", "利用现有公共实训基地资源为企业职工技能培训和继续教育提供服务", "并", "为合作企业优先推荐毕业生", .must⟩
theorem rule_76cf1a8fa0d1_35 (e : Evidence) :
    review check_76cf1a8fa0d1_35 e = .met ↔ complete check_76cf1a8fa0d1_35 e :=
  met_iff check_76cf1a8fa0d1_35 e
example : tests check_76cf1a8fa0d1_35 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第二十三条（节选）　分散式饮用水水源保护范围边界应当设立警示标志，并参照集中式饮用水水源二级保护区的规定进行管理。
同案两步履行核对
-/
def check_316db6803b46_23 : Rule :=
  ⟨"分散式饮用水水源保护范围边界应当", "设立警示标志", "并", "参照集中式饮用水水源二级保护区的规定进行管理", .must⟩
theorem rule_316db6803b46_23 (e : Evidence) :
    review check_316db6803b46_23 e = .met ↔ complete check_316db6803b46_23 e :=
  met_iff check_316db6803b46_23 e
example : tests check_316db6803b46_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
