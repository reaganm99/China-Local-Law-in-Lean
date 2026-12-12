import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《山东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c465610541
原文节选
第十三条（节选）　有关行政主管部门或者行业组织应当通过招标投标等竞争方式选择本系统、本行业的继续教育施教机构，并对其教学活动情况进行评估和监督。
同案两步履行核对
-/
def check_b2caf5d37421_13 : Rule :=
  ⟨"有关行政主管部门或者行业组织应当", "通过招标投标等竞争方式选择本系统、本行业的继续教育施教机构", "并", "对其教学活动情况进行评估和监督", .must⟩
theorem rule_b2caf5d37421_13 (e : Evidence) :
    review check_b2caf5d37421_13 e = .met ↔ complete check_b2caf5d37421_13 e :=
  met_iff check_b2caf5d37421_13 e
example : tests check_b2caf5d37421_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省企业技术改造条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af07a6de2
原文节选
第二十一条（节选）　财政扶持资金应当专款专用，不得挪作他用。
同案履行及禁止核对
-/
def check_c5d6378a7c8d_21 : Rule :=
  ⟨"财政扶持资金应当", "专款专用", "不得", "挪作他用", .mustNot⟩
theorem rule_c5d6378a7c8d_21 (e : Evidence) :
    review check_c5d6378a7c8d_21 e = .met ↔ complete check_c5d6378a7c8d_21 e :=
  met_iff check_c5d6378a7c8d_21 e
example : tests check_c5d6378a7c8d_21 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第十一条（节选）　街道办事处应当利用辖区内自然环境和体育设施，引导、组织居民自愿开展体育健身、竞赛、表演等活动。
并列行动分别核对
-/
def check_3c17d88d1e05_11 : Rule :=
  ⟨"街道办事处应当", "利用辖区内自然环境和体育设施", "", "引导、组织居民自愿开展体育健身、竞赛、表演等活动", .must⟩
theorem rule_3c17d88d1e05_11 (e : Evidence) :
    review check_3c17d88d1e05_11 e = .met ↔ complete check_3c17d88d1e05_11 e :=
  met_iff check_3c17d88d1e05_11 e
example : tests check_3c17d88d1e05_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文节选
第七条（节选）　农业机械科研和推广所需经费，应当列入财政预算，并随着经济的发展逐年增加。
同案两步履行核对
-/
def check_cac238dd912a_7 : Rule :=
  ⟨"农业机械科研和推广所需经费，应当", "列入财政预算", "并", "随着经济的发展逐年增加", .must⟩
theorem rule_cac238dd912a_7 (e : Evidence) :
    review check_cac238dd912a_7 e = .met ↔ complete check_cac238dd912a_7 e :=
  met_iff check_cac238dd912a_7 e
example : tests check_cac238dd912a_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第四十九条（节选）　人工养殖的貂、狐、貉等非食用畜禽的胴体，应当进行无害化处理，不得作为食用农产品或者食品原料进行销售。
同案履行及禁止核对
-/
def check_f1aa2e44d4e4_49 : Rule :=
  ⟨"人工养殖的貂、狐、貉等非食用畜禽的胴体，应当", "进行无害化处理", "不得", "作为食用农产品或者食品原料进行销售", .mustNot⟩
theorem rule_f1aa2e44d4e4_49 (e : Evidence) :
    review check_f1aa2e44d4e4_49 e = .met ↔ complete check_f1aa2e44d4e4_49 e :=
  met_iff check_f1aa2e44d4e4_49 e
example : tests check_f1aa2e44d4e4_49 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第四条（节选）　家庭成员之间应当互相尊重、平等相待，不得实施家庭暴力。
同案履行及禁止核对
-/
def check_056e36bc6b07_4 : Rule :=
  ⟨"家庭成员之间应当", "互相尊重、平等相待", "不得", "实施家庭暴力", .mustNot⟩
theorem rule_056e36bc6b07_4 (e : Evidence) :
    review check_056e36bc6b07_4 e = .met ↔ complete check_056e36bc6b07_4 e :=
  met_iff check_056e36bc6b07_4 e
example : tests check_056e36bc6b07_4 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第四条（节选）　台湾同胞投资应当遵守法律、法规，不得损害国家利益、公共利益和他人合法权益。
同案履行及禁止核对
-/
def check_78a160f67446_4 : Rule :=
  ⟨"台湾同胞投资应当", "遵守法律、法规", "不得", "损害国家利益、公共利益和他人合法权益", .mustNot⟩
theorem rule_78a160f67446_4 (e : Evidence) :
    review check_78a160f67446_4 e = .met ↔ complete check_78a160f67446_4 e :=
  met_iff check_78a160f67446_4 e
example : tests check_78a160f67446_4 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第二十条（节选）　房地产开发企业和商品房承销机构发布商品房销售广告和宣传资料，内容必须真实、合法、准确，不得欺骗、误导公众。
同案履行及禁止核对
-/
def check_7ee3cbba4920_20 : Rule :=
  ⟨"房地产开发企业和商品房承销机构发布商品房销售广告和宣传资料，内容必须", "真实、合法、准确", "不得", "欺骗、误导公众", .mustNot⟩
theorem rule_7ee3cbba4920_20 (e : Evidence) :
    review check_7ee3cbba4920_20 e = .met ↔ complete check_7ee3cbba4920_20 e :=
  met_iff check_7ee3cbba4920_20 e
example : tests check_7ee3cbba4920_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第二十六条（节选）　住宅商品房应当按套销售，不得分割拆零销售；
同案履行及禁止核对
-/
def check_7ee3cbba4920_26 : Rule :=
  ⟨"住宅商品房应当", "按套销售", "不得", "分割拆零销售", .mustNot⟩
theorem rule_7ee3cbba4920_26 (e : Evidence) :
    review check_7ee3cbba4920_26 e = .met ↔ complete check_7ee3cbba4920_26 e :=
  met_iff check_7ee3cbba4920_26 e
example : tests check_7ee3cbba4920_26 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第二十八条（节选）　非经营性的公共建筑和公共设施，应当按照有关规定移交，不得对外销售。
同案履行及禁止核对
-/
def check_7ee3cbba4920_28 : Rule :=
  ⟨"非经营性的公共建筑和公共设施，应当", "按照有关规定移交", "不得", "对外销售", .mustNot⟩
theorem rule_7ee3cbba4920_28 (e : Evidence) :
    review check_7ee3cbba4920_28 e = .met ↔ complete check_7ee3cbba4920_28 e :=
  met_iff check_7ee3cbba4920_28 e
example : tests check_7ee3cbba4920_28 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省地震监测设施与地震观测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc73b10cc5
原文节选
第二十二条（节选）　地震监测设施需要委托所在地乡（镇）人民政府、社会团体、企业事业单位或者个人负责保护的，委托方与被委托方应当签订地震监测设施委托保护协议，并明确双方的权利和义务。
同案两步履行核对
-/
def check_ea48909bb21a_22 : Rule :=
  ⟨"地震监测设施需要委托所在地乡（镇）人民政府、社会团体、企业事业单位或者个人负责保护的，委托方与被委托方应当", "签订地震监测设施委托保护协议", "并", "明确双方的权利和义务", .must⟩
theorem rule_ea48909bb21a_22 (e : Evidence) :
    review check_ea48909bb21a_22 e = .met ↔ complete check_ea48909bb21a_22 e :=
  met_iff check_ea48909bb21a_22 e
example : tests check_ea48909bb21a_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第四十四条（节选）　征收补偿安置或者征用补偿协议应当将享有相关权益的妇女列入，并记载权益内容。
同案两步履行核对
-/
def check_4a21d4f72ac0_44 : Rule :=
  ⟨"征收补偿安置或者征用补偿协议应当", "将享有相关权益的妇女列入", "并", "记载权益内容", .must⟩
theorem rule_4a21d4f72ac0_44 (e : Evidence) :
    review check_4a21d4f72ac0_44 e = .met ↔ complete check_4a21d4f72ac0_44 e :=
  met_iff check_4a21d4f72ac0_44 e
example : tests check_4a21d4f72ac0_44 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第六十七条（节选）　广播、电视、报刊、网络等媒体应当积极普及正确的学前教育理念，引导公众理解和支持学前教育。
并列行动分别核对
-/
def check_1aa457435d95_67 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体应当", "积极普及正确的学前教育理念", "", "引导公众理解和支持学前教育", .must⟩
theorem rule_1aa457435d95_67 (e : Evidence) :
    review check_1aa457435d95_67 e = .met ↔ complete check_1aa457435d95_67 e :=
  met_iff check_1aa457435d95_67 e
example : tests check_1aa457435d95_67 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文节选
第二十五条（节选）　中小学校、未成年学生的父母或者其他监护人应当加强学生口腔卫生知识教育，指导学生养成良好的口腔卫生保健习惯。
并列行动分别核对
-/
def check_a63d5fe1ef8c_25 : Rule :=
  ⟨"中小学校、未成年学生的父母或者其他监护人应当", "加强学生口腔卫生知识教育", "", "指导学生养成良好的口腔卫生保健习惯", .must⟩
theorem rule_a63d5fe1ef8c_25 (e : Evidence) :
    review check_a63d5fe1ef8c_25 e = .met ↔ complete check_a63d5fe1ef8c_25 e :=
  met_iff check_a63d5fe1ef8c_25 e
example : tests check_a63d5fe1ef8c_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文节选
第四十七条（节选）　新闻媒体应当宣传报道学生体育活动和促进学生体质健康工作的先进典型、成功经验，引导全社会树立科学的教育观、人才观、健康观。
并列行动分别核对
-/
def check_a63d5fe1ef8c_47 : Rule :=
  ⟨"新闻媒体应当", "宣传报道学生体育活动和促进学生体质健康工作的先进典型、成功经验", "", "引导全社会树立科学的教育观、人才观、健康观", .must⟩
theorem rule_a63d5fe1ef8c_47 (e : Evidence) :
    review check_a63d5fe1ef8c_47 e = .met ↔ complete check_a63d5fe1ef8c_47 e :=
  met_iff check_a63d5fe1ef8c_47 e
example : tests check_a63d5fe1ef8c_47 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第二十七条（节选）　承包期内，承包方家庭成员分户并申请分别签订承包合同的，发包方应当分别签订，并依照法定程序办理农村土地承包经营权证或者林权证等证书的变更手续。
同案两步履行核对
-/
def check_8d42223c7d3d_27 : Rule :=
  ⟨"承包期内，承包方家庭成员分户并申请分别签订承包合同的，发包方应当", "分别签订", "并", "依照法定程序办理农村土地承包经营权证或者林权证等证书的变更手续", .must⟩
theorem rule_8d42223c7d3d_27 (e : Evidence) :
    review check_8d42223c7d3d_27 e = .met ↔ complete check_8d42223c7d3d_27 e :=
  met_iff check_8d42223c7d3d_27 e
example : tests check_8d42223c7d3d_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第四十条（节选）　用人单位安排残疾人就业，应当为其选择适合的岗位，并依法与其订立劳动合同、聘用合同或者服务协议。
同案两步履行核对
-/
def check_e6aa27b1e2a6_40 : Rule :=
  ⟨"用人单位安排残疾人就业，应当", "为其选择适合的岗位", "并", "依法与其订立劳动合同、聘用合同或者服务协议", .must⟩
theorem rule_e6aa27b1e2a6_40 (e : Evidence) :
    review check_e6aa27b1e2a6_40 e = .met ↔ complete check_e6aa27b1e2a6_40 e :=
  met_iff check_e6aa27b1e2a6_40 e
example : tests check_e6aa27b1e2a6_40 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第五十九条（节选）　城市主要交通道路应当配置具有无障碍设施的公共交通工具，设立盲文站牌；
并列行动分别核对
-/
def check_e6aa27b1e2a6_59 : Rule :=
  ⟨"城市主要交通道路应当", "配置具有无障碍设施的公共交通工具", "", "设立盲文站牌", .must⟩
theorem rule_e6aa27b1e2a6_59 (e : Evidence) :
    review check_e6aa27b1e2a6_59 e = .met ↔ complete check_e6aa27b1e2a6_59 e :=
  met_iff check_e6aa27b1e2a6_59 e
example : tests check_e6aa27b1e2a6_59 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第七条（节选）　血站执业以及中心血库开展采供血业务必须经执业验收及注册登记，并分别领取《血站执业许可证》或者《中心血库采供血许可证》。
同案两步履行核对
-/
def check_0a7041358959_7 : Rule :=
  ⟨"血站执业以及中心血库开展采供血业务必须", "经执业验收及注册登记", "并", "分别领取《血站执业许可证》或者《中心血库采供血许可证》", .must⟩
theorem rule_0a7041358959_7 (e : Evidence) :
    review check_0a7041358959_7 e = .met ↔ complete check_0a7041358959_7 e :=
  met_iff check_0a7041358959_7 e
example : tests check_0a7041358959_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第十六条（节选）　开采石油、天然气，其井口、油罐、压力容器等，必须有保证安全的设施，并定期进行检查监测。
同案两步履行核对
-/
def check_79f283f17670_16 : Rule :=
  ⟨"开采石油、天然气，其井口、油罐、压力容器等，必须", "有保证安全的设施", "并", "定期进行检查监测", .must⟩
theorem rule_79f283f17670_16 (e : Evidence) :
    review check_79f283f17670_16 e = .met ↔ complete check_79f283f17670_16 e :=
  met_iff check_79f283f17670_16 e
example : tests check_79f283f17670_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第三十六条（节选）　国道、省道沿线的加油站、停车场、客货运站场等，应当在出入口与公路交接处两端设置符合国家标准的黄色闪光警示装置或者反光警示桩，并设置减速设施。
同案两步履行核对
-/
def check_f8d99323e4e3_36 : Rule :=
  ⟨"国道、省道沿线的加油站、停车场、客货运站场等，应当", "在出入口与公路交接处两端设置符合国家标准的黄色闪光警示装置或者反光警示桩", "并", "设置减速设施", .must⟩
theorem rule_f8d99323e4e3_36 (e : Evidence) :
    review check_f8d99323e4e3_36 e = .met ↔ complete check_f8d99323e4e3_36 e :=
  met_iff check_f8d99323e4e3_36 e
example : tests check_f8d99323e4e3_36 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第五十一条（节选）　在未设有出租汽车临时停靠站的道路上，出租汽车临时停车上下乘客后，应当立即驶离，不得停车待客。
同案履行及禁止核对
-/
def check_f8d99323e4e3_51 : Rule :=
  ⟨"在未设有出租汽车临时停靠站的道路上，出租汽车临时停车上下乘客后，应当", "立即驶离", "不得", "停车待客", .mustNot⟩
theorem rule_f8d99323e4e3_51 (e : Evidence) :
    review check_f8d99323e4e3_51 e = .met ↔ complete check_f8d99323e4e3_51 e :=
  met_iff check_f8d99323e4e3_51 e
example : tests check_f8d99323e4e3_51 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第二十三条（节选）　对重要标志性建筑物、构筑物，影响城市景观和公共利益的建筑物、构筑物，以及重大的市政基础设施工程的设计方案，建设单位应当组织专家评审，并征求公众意见。
同案两步履行核对
-/
def check_a1f0a083c243_23 : Rule :=
  ⟨"对重要标志性建筑物、构筑物，影响城市景观和公共利益的建筑物、构筑物，以及重大的市政基础设施工程的设计方案，建设单位应当", "组织专家评审", "并", "征求公众意见", .must⟩
theorem rule_a1f0a083c243_23 (e : Evidence) :
    review check_a1f0a083c243_23 e = .met ↔ complete check_a1f0a083c243_23 e :=
  met_iff check_a1f0a083c243_23 e
example : tests check_a1f0a083c243_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512e163a062b8
原文节选
第十四条（节选）　开发区应当完善道路、能源、供水排水、消防等基础设施，加快建设互联网、物联网、云计算等新型基础设施。
并列行动分别核对
-/
def check_18d6218f977b_14 : Rule :=
  ⟨"开发区应当", "完善道路、能源、供水排水、消防等基础设施", "", "加快建设互联网、物联网、云计算等新型基础设施", .must⟩
theorem rule_18d6218f977b_14 (e : Evidence) :
    review check_18d6218f977b_14 e = .met ↔ complete check_18d6218f977b_14 e :=
  met_iff check_18d6218f977b_14 e
example : tests check_18d6218f977b_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第九条（节选）　全社会应当尊重志愿者及其提供的志愿服务，支持志愿服务活动。
并列行动分别核对
-/
def check_bc1e5508ad48_9 : Rule :=
  ⟨"全社会应当", "尊重志愿者及其提供的志愿服务", "", "支持志愿服务活动", .must⟩
theorem rule_bc1e5508ad48_9 (e : Evidence) :
    review check_bc1e5508ad48_9 e = .met ↔ complete check_bc1e5508ad48_9 e :=
  met_iff check_bc1e5508ad48_9 e
example : tests check_bc1e5508ad48_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第二十六条（节选）　慈善组织开展募捐活动，应当尊重和维护募捐对象的合法权益，不得通过虚构事实等方式欺骗、诱导募捐对象实施捐赠；
同案履行及禁止核对
-/
def check_5f75e283cdf8_26 : Rule :=
  ⟨"慈善组织开展募捐活动，应当", "尊重和维护募捐对象的合法权益", "不得", "通过虚构事实等方式欺骗、诱导募捐对象实施捐赠", .mustNot⟩
theorem rule_5f75e283cdf8_26 (e : Evidence) :
    review check_5f75e283cdf8_26 e = .met ↔ complete check_5f75e283cdf8_26 e :=
  met_iff check_5f75e283cdf8_26 e
example : tests check_5f75e283cdf8_26 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第九条（节选）　从事技术经纪活动的机构，应当有符合国家和省规定数量的具有技术经纪资格的专职人员，并按照规定办理相关手续。
同案两步履行核对
-/
def check_65ecae6791f3_9 : Rule :=
  ⟨"从事技术经纪活动的机构，应当", "有符合国家和省规定数量的具有技术经纪资格的专职人员", "并", "按照规定办理相关手续", .must⟩
theorem rule_65ecae6791f3_9 (e : Evidence) :
    review check_65ecae6791f3_9 e = .met ↔ complete check_65ecae6791f3_9 e :=
  met_iff check_65ecae6791f3_9 e
example : tests check_65ecae6791f3_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第六十四条（节选）　县级以上人民政府文物行政部门或者有关部门应当建立文物保护投诉举报制度，向社会公开投诉举报电话、信箱、地址等信息；
并列行动分别核对
-/
def check_bf4fbe9dcf81_64 : Rule :=
  ⟨"县级以上人民政府文物行政部门或者有关部门应当", "建立文物保护投诉举报制度", "", "向社会公开投诉举报电话、信箱、地址等信息", .must⟩
theorem rule_bf4fbe9dcf81_64 (e : Evidence) :
    review check_bf4fbe9dcf81_64 e = .met ↔ complete check_bf4fbe9dcf81_64 e :=
  met_iff check_bf4fbe9dcf81_64 e
example : tests check_bf4fbe9dcf81_64 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第三十四条（节选）　按照生态环境影响报告书、生态环境影响报告表和审批意见的要求，需要进行初期雨水收集的化工、电镀等企业事业单位和其他生产经营者，应当将初期雨水收集处理，不得直接向外环境排放。
同案履行及禁止核对
-/
def check_8979e7549857_34 : Rule :=
  ⟨"按照生态环境影响报告书、生态环境影响报告表和审批意见的要求，需要进行初期雨水收集的化工、电镀等企业事业单位和其他生产经营者，应当", "将初期雨水收集处理", "不得", "直接向外环境排放", .mustNot⟩
theorem rule_8979e7549857_34 (e : Evidence) :
    review check_8979e7549857_34 e = .met ↔ complete check_8979e7549857_34 e :=
  met_iff check_8979e7549857_34 e
example : tests check_8979e7549857_34 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第四十条（节选）　取用水单位或者个人应当向县级以上人民政府水行政主管部门提出申请，并提交国家和省规定的材料。
同案两步履行核对
-/
def check_c2914e3a6f34_40 : Rule :=
  ⟨"取用水单位或者个人应当", "向县级以上人民政府水行政主管部门提出申请", "并", "提交国家和省规定的材料", .must⟩
theorem rule_c2914e3a6f34_40 (e : Evidence) :
    review check_c2914e3a6f34_40 e = .met ↔ complete check_c2914e3a6f34_40 e :=
  met_iff check_c2914e3a6f34_40 e
example : tests check_c2914e3a6f34_40 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第四十一条（节选）　浮桥操作员应当熟悉浮桥架设、拆解、维护技术，并具备船舶和浮桥承压舟基本安全知识和操作技能。
同案两步履行核对
-/
def check_be691cf34257_41 : Rule :=
  ⟨"浮桥操作员应当", "熟悉浮桥架设、拆解、维护技术", "并", "具备船舶和浮桥承压舟基本安全知识和操作技能", .must⟩
theorem rule_be691cf34257_41 (e : Evidence) :
    review check_be691cf34257_41 e = .met ↔ complete check_be691cf34257_41 e :=
  met_iff check_be691cf34257_41 e
example : tests check_be691cf34257_41 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第二十九条（节选）　负责现场指挥的船舶应当按照海上搜救中心的指令承担现场组织、协调和指挥工作，并及时报告现场情况和搜寻救助进展情况。
同案两步履行核对
-/
def check_b778c354ebb3_29 : Rule :=
  ⟨"负责现场指挥的船舶应当", "按照海上搜救中心的指令承担现场组织、协调和指挥工作", "并", "及时报告现场情况和搜寻救助进展情况", .must⟩
theorem rule_b778c354ebb3_29 (e : Evidence) :
    review check_b778c354ebb3_29 e = .met ↔ complete check_b778c354ebb3_29 e :=
  met_iff check_b778c354ebb3_29 e
example : tests check_b778c354ebb3_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第三条（节选）　对消费者合法权益的保护应当方便消费者行使权利，并与经济社会发展水平相适应。
同案两步履行核对
-/
def check_4ff885f9e29d_3 : Rule :=
  ⟨"对消费者合法权益的保护应当", "方便消费者行使权利", "并", "与经济社会发展水平相适应", .must⟩
theorem rule_4ff885f9e29d_3 (e : Evidence) :
    review check_4ff885f9e29d_3 e = .met ↔ complete check_4ff885f9e29d_3 e :=
  met_iff check_4ff885f9e29d_3 e
example : tests check_4ff885f9e29d_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第十九条（节选）　商品交易市场的经营管理者、柜台出租者、场地出租者、展销会举办者、商业特许经营者，应当核验销售者或者服务者的营业执照、许可证件等资料，并监督其履行标明真实身份信息的义务。
同案两步履行核对
-/
def check_4ff885f9e29d_19 : Rule :=
  ⟨"商品交易市场的经营管理者、柜台出租者、场地出租者、展销会举办者、商业特许经营者，应当", "核验销售者或者服务者的营业执照、许可证件等资料", "并", "监督其履行标明真实身份信息的义务", .must⟩
theorem rule_4ff885f9e29d_19 (e : Evidence) :
    review check_4ff885f9e29d_19 e = .met ↔ complete check_4ff885f9e29d_19 e :=
  met_iff check_4ff885f9e29d_19 e
example : tests check_4ff885f9e29d_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第六十五条（节选）　重大火灾事故、较大火灾事故、造成人员死亡或者产生重大社会影响的一般火灾事故，县级以上人民政府应当依职权组织火灾事故调查处理，并依法及时向社会公布火灾事故调查报告。
同案两步履行核对
-/
def check_ca9dd422bfcd_65 : Rule :=
  ⟨"重大火灾事故、较大火灾事故、造成人员死亡或者产生重大社会影响的一般火灾事故，县级以上人民政府应当", "依职权组织火灾事故调查处理", "并", "依法及时向社会公布火灾事故调查报告", .must⟩
theorem rule_ca9dd422bfcd_65 (e : Evidence) :
    review check_ca9dd422bfcd_65 e = .met ↔ complete check_ca9dd422bfcd_65 e :=
  met_iff check_ca9dd422bfcd_65 e
example : tests check_ca9dd422bfcd_65 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第二十二条（节选）　商场、医院、广场、公园、机场、车站、码头、风景名胜区等公共场所经营或者管理单位，应当利用宣传栏、橱窗、电子屏幕等设施，宣传社会科学知识。
并列行动分别核对
-/
def check_43925676c8d7_22 : Rule :=
  ⟨"商场、医院、广场、公园、机场、车站、码头、风景名胜区等公共场所经营或者管理单位，应当", "利用宣传栏、橱窗、电子屏幕等设施", "", "宣传社会科学知识", .must⟩
theorem rule_43925676c8d7_22 (e : Evidence) :
    review check_43925676c8d7_22 e = .met ↔ complete check_43925676c8d7_22 e :=
  met_iff check_43925676c8d7_22 e
example : tests check_43925676c8d7_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第十三条（节选）　社区矫正机构和受委托的司法所应当配备具有社区矫正、法律、教育等专业知识的国家工作人员，依法开展对社区矫正对象的监督管理和教育帮扶等工作。
并列行动分别核对
-/
def check_510e976a94a3_13 : Rule :=
  ⟨"社区矫正机构和受委托的司法所应当", "配备具有社区矫正、法律、教育等专业知识的国家工作人员", "", "依法开展对社区矫正对象的监督管理和教育帮扶等工作", .must⟩
theorem rule_510e976a94a3_13 (e : Evidence) :
    review check_510e976a94a3_13 e = .met ↔ complete check_510e976a94a3_13 e :=
  met_iff check_510e976a94a3_13 e
example : tests check_510e976a94a3_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a2250181938c320608b1
原文节选
第七条（节选）　设区的市、县（市、区）应当按照行政区域建立科学技术协会，并为其设立独立的机构、财务、人员和办公场所。
同案两步履行核对
-/
def check_cdb8732df41e_7 : Rule :=
  ⟨"设区的市、县（市、区）应当", "按照行政区域建立科学技术协会", "并", "为其设立独立的机构、财务、人员和办公场所", .must⟩
theorem rule_cdb8732df41e_7 (e : Evidence) :
    review check_cdb8732df41e_7 e = .met ↔ complete check_cdb8732df41e_7 e :=
  met_iff check_cdb8732df41e_7 e
example : tests check_cdb8732df41e_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第八十四条（节选）　突发事件发生地的社会公众应当执行当地人民政府的决定、命令，自觉维护社会秩序。
并列行动分别核对
-/
def check_b3e14f148fa0_84 : Rule :=
  ⟨"突发事件发生地的社会公众应当", "执行当地人民政府的决定、命令", "", "自觉维护社会秩序", .must⟩
theorem rule_b3e14f148fa0_84 (e : Evidence) :
    review check_b3e14f148fa0_84 e = .met ↔ complete check_b3e14f148fa0_84 e :=
  met_iff check_b3e14f148fa0_84 e
example : tests check_b3e14f148fa0_84 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第十三条（节选）　公共图书馆、科技馆、基层综合性文化服务中心等公共文化设施应当配备心理健康和精神卫生知识读物，加强心理健康和精神卫生宣传教育。
并列行动分别核对
-/
def check_2ea357cf28ea_13 : Rule :=
  ⟨"公共图书馆、科技馆、基层综合性文化服务中心等公共文化设施应当", "配备心理健康和精神卫生知识读物", "", "加强心理健康和精神卫生宣传教育", .must⟩
theorem rule_2ea357cf28ea_13 (e : Evidence) :
    review check_2ea357cf28ea_13 e = .met ↔ complete check_2ea357cf28ea_13 e :=
  met_iff check_2ea357cf28ea_13 e
example : tests check_2ea357cf28ea_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第十二条（节选）　各级红十字会应当开展多种形式的社会主义精神文明建设活动，普及红十字运动基本知识和有关法律、法规。
并列行动分别核对
-/
def check_4a2b9f1a077d_12 : Rule :=
  ⟨"各级红十字会应当", "开展多种形式的社会主义精神文明建设活动", "", "普及红十字运动基本知识和有关法律、法规", .must⟩
theorem rule_4a2b9f1a077d_12 (e : Evidence) :
    review check_4a2b9f1a077d_12 e = .met ↔ complete check_4a2b9f1a077d_12 e :=
  met_iff check_4a2b9f1a077d_12 e
example : tests check_4a2b9f1a077d_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第二十条（节选）　在红色文化保护单位的建设控制地带内进行工程建设，应当确保建设规模、体量、风格、色调与红色文化保护单位历史风貌相协调，不得破坏红色文化保护单位历史风貌。
同案履行及禁止核对
-/
def check_da4d6a09815e_20 : Rule :=
  ⟨"在红色文化保护单位的建设控制地带内进行工程建设，应当", "确保建设规模、体量、风格、色调与红色文化保护单位历史风貌相协调", "不得", "破坏红色文化保护单位历史风貌", .mustNot⟩
theorem rule_da4d6a09815e_20 (e : Evidence) :
    review check_da4d6a09815e_20 e = .met ↔ complete check_da4d6a09815e_20 e :=
  met_iff check_da4d6a09815e_20 e
example : tests check_da4d6a09815e_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第二十二条（节选）　子女以及其他亲属应当尊重老年人婚姻自由的权利，不得干涉老年人离婚、再婚及其婚后的生活。
同案履行及禁止核对
-/
def check_e3e16226b9ab_22 : Rule :=
  ⟨"子女以及其他亲属应当", "尊重老年人婚姻自由的权利", "不得", "干涉老年人离婚、再婚及其婚后的生活", .mustNot⟩
theorem rule_e3e16226b9ab_22 (e : Evidence) :
    review check_e3e16226b9ab_22 e = .met ↔ complete check_e3e16226b9ab_22 e :=
  met_iff check_e3e16226b9ab_22 e
example : tests check_e3e16226b9ab_22 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第五十六条（节选）　人民法院和有关部门，对侵犯老年人合法权益的申诉、控告和检举，应当依法及时受理，不得推诿、拖延。
同案履行及禁止核对
-/
def check_e3e16226b9ab_56 : Rule :=
  ⟨"人民法院和有关部门，对侵犯老年人合法权益的申诉、控告和检举，应当", "依法及时受理", "不得", "推诿、拖延", .mustNot⟩
theorem rule_e3e16226b9ab_56 (e : Evidence) :
    review check_e3e16226b9ab_56 e = .met ↔ complete check_e3e16226b9ab_56 e :=
  met_iff check_e3e16226b9ab_56 e
example : tests check_e3e16226b9ab_56 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第二十一条（节选）　从事报纸、期刊、图书、音像制品、电子出版物、计算机软件等出版物发行、出租的单位和个人，应当依照法律、法规的规定从事经营活动，不得批发、零售、出租侵权和盗版的出版物。
同案履行及禁止核对
-/
def check_db26ec271489_21 : Rule :=
  ⟨"从事报纸、期刊、图书、音像制品、电子出版物、计算机软件等出版物发行、出租的单位和个人，应当", "依照法律、法规的规定从事经营活动", "不得", "批发、零售、出租侵权和盗版的出版物", .mustNot⟩
theorem rule_db26ec271489_21 (e : Evidence) :
    review check_db26ec271489_21 e = .met ↔ complete check_db26ec271489_21 e :=
  met_iff check_db26ec271489_21 e
example : tests check_db26ec271489_21 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第二十七条（节选）　县级以上人民政府负责政府法制工作的部门在行政执法监督工作中，应当加强与检察机关、监察机关的协作配合，建立信息资源共享机制。
并列行动分别核对
-/
def check_127d0f78f220_27 : Rule :=
  ⟨"县级以上人民政府负责政府法制工作的部门在行政执法监督工作中，应当", "加强与检察机关、监察机关的协作配合", "", "建立信息资源共享机制", .must⟩
theorem rule_127d0f78f220_27 (e : Evidence) :
    review check_127d0f78f220_27 e = .met ↔ complete check_127d0f78f220_27 e :=
  met_iff check_127d0f78f220_27 e
example : tests check_127d0f78f220_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第二十条（节选）　以商品或者服务量值作为结算依据的，经营者应当标明法定计量单位，并配备和使用与其经营项目相适应的、符合国家规定的计量器具。
同案两步履行核对
-/
def check_aa7b921a7565_20 : Rule :=
  ⟨"以商品或者服务量值作为结算依据的，经营者应当", "标明法定计量单位", "并", "配备和使用与其经营项目相适应的、符合国家规定的计量器具", .must⟩
theorem rule_aa7b921a7565_20 (e : Evidence) :
    review check_aa7b921a7565_20 e = .met ↔ complete check_aa7b921a7565_20 e :=
  met_iff check_aa7b921a7565_20 e
example : tests check_aa7b921a7565_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第十八条（节选）　车辆无法继续行驶或者因班车、包车和旅游客运经营者及其驾乘人员的过错造成旅客漏乘、误乘的，经营者应当安排改乘或者退票，不得加收费用。
同案履行及禁止核对
-/
def check_9086c9792e3b_18 : Rule :=
  ⟨"车辆无法继续行驶或者因班车、包车和旅游客运经营者及其驾乘人员的过错造成旅客漏乘、误乘的，经营者应当", "安排改乘或者退票", "不得", "加收费用", .mustNot⟩
theorem rule_9086c9792e3b_18 (e : Evidence) :
    review check_9086c9792e3b_18 e = .met ↔ complete check_9086c9792e3b_18 e :=
  met_iff check_9086c9792e3b_18 e
example : tests check_9086c9792e3b_18 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第三十条（节选）　站场、厂矿等货物集散地以及其他道路运输装载场所的经营者，应当按照车辆装载标准的规定为车辆装载、配载货物，不得超标准装载、配载货物。
同案履行及禁止核对
-/
def check_9086c9792e3b_30 : Rule :=
  ⟨"站场、厂矿等货物集散地以及其他道路运输装载场所的经营者，应当", "按照车辆装载标准的规定为车辆装载、配载货物", "不得", "超标准装载、配载货物", .mustNot⟩
theorem rule_9086c9792e3b_30 (e : Evidence) :
    review check_9086c9792e3b_30 e = .met ↔ complete check_9086c9792e3b_30 e :=
  met_iff check_9086c9792e3b_30 e
example : tests check_9086c9792e3b_30 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第三十三条（节选）　港口、码头以及海水养殖、滨海旅游等使用海域或者海岸线的单位、个人，应当防止污染物、废弃物进入海域，并负责及时清除使用范围内的生活垃圾和固体漂浮物。
同案两步履行核对
-/
def check_14f0b1457cd0_33 : Rule :=
  ⟨"港口、码头以及海水养殖、滨海旅游等使用海域或者海岸线的单位、个人，应当", "防止污染物、废弃物进入海域", "并", "负责及时清除使用范围内的生活垃圾和固体漂浮物", .must⟩
theorem rule_14f0b1457cd0_33 (e : Evidence) :
    review check_14f0b1457cd0_33 e = .met ↔ complete check_14f0b1457cd0_33 e :=
  met_iff check_14f0b1457cd0_33 e
example : tests check_14f0b1457cd0_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第四十四条（节选）　西海岸新区应当制定并实施扶持政策，鼓励和支持国内外企业总部、区域总部、采购中心、研发中心、财务管理中心和结算中心等总部经济项目优先在西海岸新区落户。
并列行动分别核对
-/
def check_6408202c07ad_44 : Rule :=
  ⟨"西海岸新区应当", "制定并实施扶持政策", "", "鼓励和支持国内外企业总部、区域总部、采购中心、研发中心、财务管理中心和结算中心等总部经济项目优先在西海岸新区落户", .must⟩
theorem rule_6408202c07ad_44 (e : Evidence) :
    review check_6408202c07ad_44 e = .met ↔ complete check_6408202c07ad_44 e :=
  met_iff check_6408202c07ad_44 e
example : tests check_6408202c07ad_44 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第三十九条（节选）　经营者应当缴纳风景名胜资源有偿使用费，不得超出风景名胜区管理机构确定的地点和范围从事经营活动。
同案履行及禁止核对
-/
def check_9e65b85b63f3_39 : Rule :=
  ⟨"经营者应当", "缴纳风景名胜资源有偿使用费", "不得", "超出风景名胜区管理机构确定的地点和范围从事经营活动", .mustNot⟩
theorem rule_9e65b85b63f3_39 (e : Evidence) :
    review check_9e65b85b63f3_39 e = .met ↔ complete check_9e65b85b63f3_39 e :=
  met_iff check_9e65b85b63f3_39 e
example : tests check_9e65b85b63f3_39 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第十二条（节选）　县级以上人民政府负责食品生产经营许可或者登记、备案工作的部门，应当与同级食品安全监督管理等部门建立定期会商、信息共享和信息反馈机制，并根据需要依法组织开展现场核查。
同案两步履行核对
-/
def check_715ec9a2c2e1_12 : Rule :=
  ⟨"县级以上人民政府负责食品生产经营许可或者登记、备案工作的部门，应当", "与同级食品安全监督管理等部门建立定期会商、信息共享和信息反馈机制", "并", "根据需要依法组织开展现场核查", .must⟩
theorem rule_715ec9a2c2e1_12 (e : Evidence) :
    review check_715ec9a2c2e1_12 e = .met ↔ complete check_715ec9a2c2e1_12 e :=
  met_iff check_715ec9a2c2e1_12 e
example : tests check_715ec9a2c2e1_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第六十四条（节选）　黄河流域煤炭、火电、钢铁、焦化、化工、有色金属等行业应当开展清洁生产，依法实施强制性清洁生产审核。
并列行动分别核对
-/
def check_74cfe4940d55_64 : Rule :=
  ⟨"黄河流域煤炭、火电、钢铁、焦化、化工、有色金属等行业应当", "开展清洁生产", "", "依法实施强制性清洁生产审核", .must⟩
theorem rule_74cfe4940d55_64 (e : Evidence) :
    review check_74cfe4940d55_64 e = .met ↔ complete check_74cfe4940d55_64 e :=
  met_iff check_74cfe4940d55_64 e
example : tests check_74cfe4940d55_64 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第二十三条（节选）　施工场地应当文明整齐，不得乱堆乱放。
同案履行及禁止核对
-/
def check_d05e811d8f05_23 : Rule :=
  ⟨"施工场地应当", "文明整齐", "不得", "乱堆乱放", .mustNot⟩
theorem rule_d05e811d8f05_23 (e : Evidence) :
    review check_d05e811d8f05_23 e = .met ↔ complete check_d05e811d8f05_23 e :=
  met_iff check_d05e811d8f05_23 e
example : tests check_d05e811d8f05_23 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
