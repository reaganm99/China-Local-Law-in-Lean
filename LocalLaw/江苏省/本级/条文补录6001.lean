import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第十二条（节选）　自贸试验区应当为中央和国家机关驻苏单位履行职责和落实国家支持自贸试验区先行先试政策提供便利和协助，并创造条件使自贸试验区成为中央和国家机关驻苏单位推进改革试验的重要平台。
同案两步履行核对
-/
def check_3add263d9e0c_12 : Rule :=
  ⟨"自贸试验区应当", "为中央和国家机关驻苏单位履行职责和落实国家支持自贸试验区先行先试政策提供便利和协助", "并", "创造条件使自贸试验区成为中央和国家机关驻苏单位推进改革试验的重要平台", .must⟩
theorem rule_3add263d9e0c_12 (e : Evidence) :
    review check_3add263d9e0c_12 e = .met ↔ complete check_3add263d9e0c_12 e :=
  met_iff check_3add263d9e0c_12 e
example : tests check_3add263d9e0c_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第十八条（节选）　在学校内施工作业、参观访问或者开展其他活动的单位和个人，应当遵守学校的安全制度，服从学校的安全管理。
并列行动分别核对
-/
def check_14effadbe613_18 : Rule :=
  ⟨"在学校内施工作业、参观访问或者开展其他活动的单位和个人，应当", "遵守学校的安全制度", "", "服从学校的安全管理", .must⟩
theorem rule_14effadbe613_18 (e : Evidence) :
    review check_14effadbe613_18 e = .met ↔ complete check_14effadbe613_18 e :=
  met_iff check_14effadbe613_18 e
example : tests check_14effadbe613_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第二十五条（节选）　按照有关法律、法规规定，行政许可事项调整由下级行政机关办理的，承接行政许可事项的行政机关应当制定方案，做好承接工作。
并列行动分别核对
-/
def check_7f9882335c0b_25 : Rule :=
  ⟨"按照有关法律、法规规定，行政许可事项调整由下级行政机关办理的，承接行政许可事项的行政机关应当", "制定方案", "", "做好承接工作", .must⟩
theorem rule_7f9882335c0b_25 (e : Evidence) :
    review check_7f9882335c0b_25 e = .met ↔ complete check_7f9882335c0b_25 e :=
  met_iff check_7f9882335c0b_25 e
example : tests check_7f9882335c0b_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第三条（节选）　科技成果转化活动应当遵守法律法规，维护国家利益；
并列行动分别核对
-/
def check_dffa907e08c8_3 : Rule :=
  ⟨"科技成果转化活动应当", "遵守法律法规", "", "维护国家利益", .must⟩
theorem rule_dffa907e08c8_3 (e : Evidence) :
    review check_dffa907e08c8_3 e = .met ↔ complete check_dffa907e08c8_3 e :=
  met_iff check_dffa907e08c8_3 e
example : tests check_dffa907e08c8_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第三条（节选）　港澳投资者应当遵守法律、法规，不得损害国家利益和社会公共利益。
同案履行及禁止核对
-/
def check_9387840c209b_3 : Rule :=
  ⟨"港澳投资者应当", "遵守法律、法规", "不得", "损害国家利益和社会公共利益", .mustNot⟩
theorem rule_9387840c209b_3 (e : Evidence) :
    review check_9387840c209b_3 e = .met ↔ complete check_9387840c209b_3 e :=
  met_iff check_9387840c209b_3 e
example : tests check_9387840c209b_3 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第四十四条（节选）　公共图书馆应当妥善保护读者的个人信息、借阅信息以及其他可能涉及读者隐私的信息，不得出售或者以其他方式非法向他人提供。
同案履行及禁止核对
-/
def check_4e288de2f90d_44 : Rule :=
  ⟨"公共图书馆应当", "妥善保护读者的个人信息、借阅信息以及其他可能涉及读者隐私的信息", "不得", "出售或者以其他方式非法向他人提供", .mustNot⟩
theorem rule_4e288de2f90d_44 (e : Evidence) :
    review check_4e288de2f90d_44 e = .met ↔ complete check_4e288de2f90d_44 e :=
  met_iff check_4e288de2f90d_44 e
example : tests check_4e288de2f90d_44 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第七条（节选）　农村集体经济组织设立大会应当通过章程，并根据章程选举产生其组织机构。
同案两步履行核对
-/
def check_59d375b99fa9_7 : Rule :=
  ⟨"农村集体经济组织设立大会应当", "通过章程", "并", "根据章程选举产生其组织机构", .must⟩
theorem rule_59d375b99fa9_7 (e : Evidence) :
    review check_59d375b99fa9_7 e = .met ↔ complete check_59d375b99fa9_7 e :=
  met_iff check_59d375b99fa9_7 e
example : tests check_59d375b99fa9_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第二十七条（节选）　在历史文化名城、名镇和历史文化保护区内，建设项目的性质、布局、高度、体量、建筑风格、色调等，应当服从保护规划确定的保护要求，并与周围环境、风貌相协调。
同案两步履行核对
-/
def check_2890a8c09f0c_27 : Rule :=
  ⟨"在历史文化名城、名镇和历史文化保护区内，建设项目的性质、布局、高度、体量、建筑风格、色调等，应当", "服从保护规划确定的保护要求", "并", "与周围环境、风貌相协调", .must⟩
theorem rule_2890a8c09f0c_27 (e : Evidence) :
    review check_2890a8c09f0c_27 e = .met ↔ complete check_2890a8c09f0c_27 e :=
  met_iff check_2890a8c09f0c_27 e
example : tests check_2890a8c09f0c_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第三十五条（节选）　依托救助管理机构、福利机构设立的临时庇护场所，应当与救助、福利场所分设，不得将家庭暴力受害人与其他救助人员混合安置。
同案履行及禁止核对
-/
def check_dd8c7fba045f_35 : Rule :=
  ⟨"依托救助管理机构、福利机构设立的临时庇护场所，应当", "与救助、福利场所分设", "不得", "将家庭暴力受害人与其他救助人员混合安置", .mustNot⟩
theorem rule_dd8c7fba045f_35 (e : Evidence) :
    review check_dd8c7fba045f_35 e = .met ↔ complete check_dd8c7fba045f_35 e :=
  met_iff check_dd8c7fba045f_35 e
example : tests check_dd8c7fba045f_35 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第五十六条（节选）　由选民直接选举县、乡两级人民代表大会代表的结果，应当于该选区投票结束的当日或者次日向本选区的选民宣布，并上报本级选举委员会审核。
同案两步履行核对
-/
def check_85a0262c198f_56 : Rule :=
  ⟨"由选民直接选举县、乡两级人民代表大会代表的结果，应当", "于该选区投票结束的当日或者次日向本选区的选民宣布", "并", "上报本级选举委员会审核", .must⟩
theorem rule_85a0262c198f_56 (e : Evidence) :
    review check_85a0262c198f_56 e = .met ↔ complete check_85a0262c198f_56 e :=
  met_iff check_85a0262c198f_56 e
example : tests check_85a0262c198f_56 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第十条（节选）　哲学社会科学工作者在哲学社会科学活动中，应当遵守学术规范、恪守学术道德，履行社会责任；
并列行动分别核对
-/
def check_2d0a2d9c3018_10 : Rule :=
  ⟨"哲学社会科学工作者在哲学社会科学活动中，应当", "遵守学术规范、恪守学术道德", "", "履行社会责任", .must⟩
theorem rule_2d0a2d9c3018_10 (e : Evidence) :
    review check_2d0a2d9c3018_10 e = .met ↔ complete check_2d0a2d9c3018_10 e :=
  met_iff check_2d0a2d9c3018_10 e
example : tests check_2d0a2d9c3018_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第十七条（节选）　地下空间开发利用规划应当对地下的交通设施、人防设施、公共服务设施、市政管网、需保护的文物及其他地下建筑物、构筑物等进行统筹安排，并与地面相关设施合理衔接。
同案两步履行核对
-/
def check_29cc7912d1b1_17 : Rule :=
  ⟨"地下空间开发利用规划应当", "对地下的交通设施、人防设施、公共服务设施、市政管网、需保护的文物及其他地下建筑物、构筑物等进行统筹安排", "并", "与地面相关设施合理衔接", .must⟩
theorem rule_29cc7912d1b1_17 (e : Evidence) :
    review check_29cc7912d1b1_17 e = .met ↔ complete check_29cc7912d1b1_17 e :=
  met_iff check_29cc7912d1b1_17 e
example : tests check_29cc7912d1b1_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第三十四条（节选）　从事房地产咨询、价格评估、经纪等中介服务业务的机构，应当依法设立，不得与行政机关和其他国家机关存在隶属关系或者其他利益关系。
同案履行及禁止核对
-/
def check_6f9de4c4238f_34 : Rule :=
  ⟨"从事房地产咨询、价格评估、经纪等中介服务业务的机构，应当", "依法设立", "不得", "与行政机关和其他国家机关存在隶属关系或者其他利益关系", .mustNot⟩
theorem rule_6f9de4c4238f_34 (e : Evidence) :
    review check_6f9de4c4238f_34 e = .met ↔ complete check_6f9de4c4238f_34 e :=
  met_iff check_6f9de4c4238f_34 e
example : tests check_6f9de4c4238f_34 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第三十四条（节选）　教育部门应当安排因见义勇为死亡或者致残人员的适龄子女进入公办幼儿园或者非营利性民办幼儿园，并减免保育教育费用；
同案两步履行核对
-/
def check_2e4bcff4c1f2_34 : Rule :=
  ⟨"教育部门应当", "安排因见义勇为死亡或者致残人员的适龄子女进入公办幼儿园或者非营利性民办幼儿园", "并", "减免保育教育费用", .must⟩
theorem rule_2e4bcff4c1f2_34 (e : Evidence) :
    review check_2e4bcff4c1f2_34 e = .met ↔ complete check_2e4bcff4c1f2_34 e :=
  met_iff check_2e4bcff4c1f2_34 e
example : tests check_2e4bcff4c1f2_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第四十三条（节选）　征收补偿安置或者征用补偿协议应当将享有相关权益的妇女列入，并记载权益内容。
同案两步履行核对
-/
def check_d09616cdb5f5_43 : Rule :=
  ⟨"征收补偿安置或者征用补偿协议应当", "将享有相关权益的妇女列入", "并", "记载权益内容", .must⟩
theorem rule_d09616cdb5f5_43 (e : Evidence) :
    review check_d09616cdb5f5_43 e = .met ↔ complete check_d09616cdb5f5_43 e :=
  met_iff check_d09616cdb5f5_43 e
example : tests check_d09616cdb5f5_43 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a
原文节选
第三十八条（节选）　新闻媒体应当宣传报道学生体育活动和促进学生体质健康工作的先进典型、成功经验，引导全社会树立科学的教育观、人才观、健康观。
并列行动分别核对
-/
def check_13606added3b_38 : Rule :=
  ⟨"新闻媒体应当", "宣传报道学生体育活动和促进学生体质健康工作的先进典型、成功经验", "", "引导全社会树立科学的教育观、人才观、健康观", .must⟩
theorem rule_13606added3b_38 (e : Evidence) :
    review check_13606added3b_38 e = .met ↔ complete check_13606added3b_38 e :=
  met_iff check_13606added3b_38 e
example : tests check_13606added3b_38 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第十条（节选）　租赁归侨、侨眷的私有房屋，应当依法签订和履行租赁合同，并到所在地房产管理部门登记备案。
同案两步履行核对
-/
def check_1b8f62231854_10 : Rule :=
  ⟨"租赁归侨、侨眷的私有房屋，应当", "依法签订和履行租赁合同", "并", "到所在地房产管理部门登记备案", .must⟩
theorem rule_1b8f62231854_10 (e : Evidence) :
    review check_1b8f62231854_10 e = .met ↔ complete check_1b8f62231854_10 e :=
  met_iff check_1b8f62231854_10 e
example : tests check_1b8f62231854_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第三十九条（节选）　广播、电视、报刊、互联网等新闻媒体应当开展家庭教育公益性宣传，鼓励、支持移动通信运营商免费发送促进家庭教育的公益信息。
并列行动分别核对
-/
def check_fe8beeab724c_39 : Rule :=
  ⟨"广播、电视、报刊、互联网等新闻媒体应当", "开展家庭教育公益性宣传", "", "鼓励、支持移动通信运营商免费发送促进家庭教育的公益信息", .must⟩
theorem rule_fe8beeab724c_39 (e : Evidence) :
    review check_fe8beeab724c_39 e = .met ↔ complete check_fe8beeab724c_39 e :=
  met_iff check_fe8beeab724c_39 e
example : tests check_fe8beeab724c_39 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第四条（节选）　台湾同胞在本省投资、学习、就业、创业、生活应当遵守法律、法规，不得损害国家利益和社会公共利益。
同案履行及禁止核对
-/
def check_d012392b9e7c_4 : Rule :=
  ⟨"台湾同胞在本省投资、学习、就业、创业、生活应当", "遵守法律、法规", "不得", "损害国家利益和社会公共利益", .mustNot⟩
theorem rule_d012392b9e7c_4 (e : Evidence) :
    review check_d012392b9e7c_4 e = .met ↔ complete check_d012392b9e7c_4 e :=
  met_iff check_d012392b9e7c_4 e
example : tests check_d012392b9e7c_4 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第四条（节选）　工资分配应当遵循按劳分配的原则，实行同工同酬；
并列行动分别核对
-/
def check_3a48a7636af6_4 : Rule :=
  ⟨"工资分配应当", "遵循按劳分配的原则", "", "实行同工同酬", .must⟩
theorem rule_3a48a7636af6_4 (e : Evidence) :
    review check_3a48a7636af6_4 e = .met ↔ complete check_3a48a7636af6_4 e :=
  met_iff check_3a48a7636af6_4 e
example : tests check_3a48a7636af6_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第二十四条（节选）　对无线电管理部门依法实施的监督检查，有关单位和个人应当予以配合，不得拒绝、阻碍。
同案履行及禁止核对
-/
def check_e2af60b177f9_24 : Rule :=
  ⟨"对无线电管理部门依法实施的监督检查，有关单位和个人应当", "予以配合", "不得", "拒绝、阻碍", .mustNot⟩
theorem rule_e2af60b177f9_24 (e : Evidence) :
    review check_e2af60b177f9_24 e = .met ↔ complete check_e2af60b177f9_24 e :=
  met_iff check_e2af60b177f9_24 e
example : tests check_e2af60b177f9_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第四十四条（节选）　教育、文化和旅游、新闻出版等部门和残疾人联合会应当扶持残疾人文化事业，鼓励、帮助残疾人从事文学艺术等创造性劳动。
并列行动分别核对
-/
def check_fa87354493a0_44 : Rule :=
  ⟨"教育、文化和旅游、新闻出版等部门和残疾人联合会应当", "扶持残疾人文化事业", "", "鼓励、帮助残疾人从事文学艺术等创造性劳动", .must⟩
theorem rule_fa87354493a0_44 (e : Evidence) :
    review check_fa87354493a0_44 e = .met ↔ complete check_fa87354493a0_44 e :=
  met_iff check_fa87354493a0_44 e
example : tests check_fa87354493a0_44 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第十五条（节选）　港口的经营者，应当在车辆出入口、仓库、堆场、装卸区、船舶停靠区等重点部位设置视频监控设备，并配备专门人员对出入港口的人员、车辆和物品进行查验。
同案两步履行核对
-/
def check_0ff3dfd51d73_15 : Rule :=
  ⟨"港口的经营者，应当", "在车辆出入口、仓库、堆场、装卸区、船舶停靠区等重点部位设置视频监控设备", "并", "配备专门人员对出入港口的人员、车辆和物品进行查验", .must⟩
theorem rule_0ff3dfd51d73_15 (e : Evidence) :
    review check_0ff3dfd51d73_15 e = .met ↔ complete check_0ff3dfd51d73_15 e :=
  met_iff check_0ff3dfd51d73_15 e
example : tests check_0ff3dfd51d73_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第三十五条（节选）　新区建设和旧城区改建的排水设施应当实行雨水、污水分流，并与建设项目同步建设。
同案两步履行核对
-/
def check_68c7c935e7ba_35 : Rule :=
  ⟨"新区建设和旧城区改建的排水设施应当", "实行雨水、污水分流", "并", "与建设项目同步建设", .must⟩
theorem rule_68c7c935e7ba_35 (e : Evidence) :
    review check_68c7c935e7ba_35 e = .met ↔ complete check_68c7c935e7ba_35 e :=
  met_iff check_68c7c935e7ba_35 e
example : tests check_68c7c935e7ba_35 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第八条（节选）　航道发展规划技术等级应当适度超前，并在航道规划中明确。
同案两步履行核对
-/
def check_cea0c0e1bcaa_8 : Rule :=
  ⟨"航道发展规划技术等级应当", "适度超前", "并", "在航道规划中明确", .must⟩
theorem rule_cea0c0e1bcaa_8 (e : Evidence) :
    review check_cea0c0e1bcaa_8 e = .met ↔ complete check_cea0c0e1bcaa_8 e :=
  met_iff check_cea0c0e1bcaa_8 e
example : tests check_cea0c0e1bcaa_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第十三条（节选）　航道工程建设、港口设施建设应当遵循国家基本建设程序，遵守法律、法规关于建设工程质量管理、安全管理和生态环境保护、文物保护等规定。
并列行动分别核对
-/
def check_cea0c0e1bcaa_13 : Rule :=
  ⟨"航道工程建设、港口设施建设应当", "遵循国家基本建设程序", "", "遵守法律、法规关于建设工程质量管理、安全管理和生态环境保护、文物保护等规定", .must⟩
theorem rule_cea0c0e1bcaa_13 (e : Evidence) :
    review check_cea0c0e1bcaa_13 e = .met ↔ complete check_cea0c0e1bcaa_13 e :=
  met_iff check_cea0c0e1bcaa_13 e
example : tests check_cea0c0e1bcaa_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第二十四条（节选）　通行船舶应当遵守限定航速规定，不得超速行驶。
同案履行及禁止核对
-/
def check_8acff79b0580_24 : Rule :=
  ⟨"通行船舶应当", "遵守限定航速规定", "不得", "超速行驶", .mustNot⟩
theorem rule_8acff79b0580_24 (e : Evidence) :
    review check_8acff79b0580_24 e = .met ↔ complete check_8acff79b0580_24 e :=
  met_iff check_8acff79b0580_24 e
example : tests check_8acff79b0580_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第三十四条（节选）　河道管理范围内经批准建设的工程设施，建设单位或者个人应当保持防汛通道（包括堤顶道路）畅通，不得阻断。
同案履行及禁止核对
-/
def check_8acff79b0580_34 : Rule :=
  ⟨"河道管理范围内经批准建设的工程设施，建设单位或者个人应当", "保持防汛通道（包括堤顶道路）畅通", "不得", "阻断", .mustNot⟩
theorem rule_8acff79b0580_34 (e : Evidence) :
    review check_8acff79b0580_34 e = .met ↔ complete check_8acff79b0580_34 e :=
  met_iff check_8acff79b0580_34 e
example : tests check_8acff79b0580_34 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第十七条（节选）　水利、能源、交通、通信、市政、资源开发和其他领域的工程测量活动，应当按照国家有关的工程测量技术规范进行，并接受测绘地理信息主管部门的监督管理。
同案两步履行核对
-/
def check_c6c452e0011e_17 : Rule :=
  ⟨"水利、能源、交通、通信、市政、资源开发和其他领域的工程测量活动，应当", "按照国家有关的工程测量技术规范进行", "并", "接受测绘地理信息主管部门的监督管理", .must⟩
theorem rule_c6c452e0011e_17 (e : Evidence) :
    review check_c6c452e0011e_17 e = .met ↔ complete check_c6c452e0011e_17 e :=
  met_iff check_c6c452e0011e_17 e
example : tests check_c6c452e0011e_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
原文节选
第三十条（节选）　在沿海港口进行港内作业的船舶或者在港内停泊三十日以上的船舶，应当对其污水排放设施采取铅封措施，并接受海事管理机构或者渔业渔政主管部门的监督管理。
同案两步履行核对
-/
def check_aed9ba28e3b9_30 : Rule :=
  ⟨"在沿海港口进行港内作业的船舶或者在港内停泊三十日以上的船舶，应当", "对其污水排放设施采取铅封措施", "并", "接受海事管理机构或者渔业渔政主管部门的监督管理", .must⟩
theorem rule_aed9ba28e3b9_30 (e : Evidence) :
    review check_aed9ba28e3b9_30 e = .met ↔ complete check_aed9ba28e3b9_30 e :=
  met_iff check_aed9ba28e3b9_30 e
example : tests check_aed9ba28e3b9_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第三条（节选）　经营者与消费者进行交易，应当遵循自愿、平等、公平、诚实信用的原则，不得违背公序良俗。
同案履行及禁止核对
-/
def check_5105daa0642a_3 : Rule :=
  ⟨"经营者与消费者进行交易，应当", "遵循自愿、平等、公平、诚实信用的原则", "不得", "违背公序良俗", .mustNot⟩
theorem rule_5105daa0642a_3 (e : Evidence) :
    review check_5105daa0642a_3 e = .met ↔ complete check_5105daa0642a_3 e :=
  met_iff check_5105daa0642a_3 e
example : tests check_5105daa0642a_3 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第十一条（节选）　经营者提供商品或者服务，应当用清晰、明白的语言或者文字向消费者作出真实、全面的介绍和说明，并就消费者的询问作出真实、明确的答复。
同案两步履行核对
-/
def check_5105daa0642a_11 : Rule :=
  ⟨"经营者提供商品或者服务，应当", "用清晰、明白的语言或者文字向消费者作出真实、全面的介绍和说明", "并", "就消费者的询问作出真实、明确的答复", .must⟩
theorem rule_5105daa0642a_11 (e : Evidence) :
    review check_5105daa0642a_11 e = .met ↔ complete check_5105daa0642a_11 e :=
  met_iff check_5105daa0642a_11 e
example : tests check_5105daa0642a_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第三十条（节选）　网络交易平台提供者应当对进入平台销售商品或者提供服务的经营者进行身份信息审查和登记，并在经营者从事经营活动的主页面显著位置标明。
同案两步履行核对
-/
def check_5105daa0642a_30 : Rule :=
  ⟨"网络交易平台提供者应当", "对进入平台销售商品或者提供服务的经营者进行身份信息审查和登记", "并", "在经营者从事经营活动的主页面显著位置标明", .must⟩
theorem rule_5105daa0642a_30 (e : Evidence) :
    review check_5105daa0642a_30 e = .met ↔ complete check_5105daa0642a_30 e :=
  met_iff check_5105daa0642a_30 e
example : tests check_5105daa0642a_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第六十条（节选）　鉴定、检测机构对消费者委托进行的商品或者服务质量鉴定、检测，具备鉴定、检测条件的，应当受理，不得拒绝。
同案履行及禁止核对
-/
def check_5105daa0642a_60 : Rule :=
  ⟨"鉴定、检测机构对消费者委托进行的商品或者服务质量鉴定、检测，具备鉴定、检测条件的，应当", "受理", "不得", "拒绝", .mustNot⟩
theorem rule_5105daa0642a_60 (e : Evidence) :
    review check_5105daa0642a_60 e = .met ↔ complete check_5105daa0642a_60 e :=
  met_iff check_5105daa0642a_60 e
example : tests check_5105daa0642a_60 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第三十四条（节选）　渔业船舶证书和船员证件应当随船携带，不得伪造、变造、买卖、租借、冒用。
同案履行及禁止核对
-/
def check_8b440ac3f355_34 : Rule :=
  ⟨"渔业船舶证书和船员证件应当", "随船携带", "不得", "伪造、变造、买卖、租借、冒用", .mustNot⟩
theorem rule_8b440ac3f355_34 (e : Evidence) :
    review check_8b440ac3f355_34 e = .met ↔ complete check_8b440ac3f355_34 e :=
  met_iff check_8b440ac3f355_34 e
example : tests check_8b440ac3f355_34 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第五十六条（节选）　负有监督管理职责的部门依法对燃气经营者进行燃气安全监督检查时，对于不符合安全生产的国家强制性标准的燃气设施、设备、器材应当予以查封或者扣押，并依法作出处理决定。
同案两步履行核对
-/
def check_bd58f25bb91e_56 : Rule :=
  ⟨"负有监督管理职责的部门依法对燃气经营者进行燃气安全监督检查时，对于不符合安全生产的国家强制性标准的燃气设施、设备、器材应当", "予以查封或者扣押", "并", "依法作出处理决定", .must⟩
theorem rule_bd58f25bb91e_56 (e : Evidence) :
    review check_bd58f25bb91e_56 e = .met ↔ complete check_bd58f25bb91e_56 e :=
  met_iff check_bd58f25bb91e_56 e
example : tests check_bd58f25bb91e_56 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第五十三条（节选）　物业管理区域内，供水、供电、供气、供热等专业经营单位应当按照最终用户使用的计量器具显示的量值向最终用户收取费用，不得转嫁户外管线或者其他设施的能源损耗和损失。
同案履行及禁止核对
-/
def check_4ba1afce5484_53 : Rule :=
  ⟨"物业管理区域内，供水、供电、供气、供热等专业经营单位应当", "按照最终用户使用的计量器具显示的量值向最终用户收取费用", "不得", "转嫁户外管线或者其他设施的能源损耗和损失", .mustNot⟩
theorem rule_4ba1afce5484_53 (e : Evidence) :
    review check_4ba1afce5484_53 e = .met ↔ complete check_4ba1afce5484_53 e :=
  met_iff check_4ba1afce5484_53 e
example : tests check_4ba1afce5484_53 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省生产经营单位安全风险管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e69170190729eeef53bcc
原文节选
第六条（节选）　制定或者调整目录应当进行评估论证，并充分听取生产经营单位的意见建议。
同案两步履行核对
-/
def check_b926d136596c_6 : Rule :=
  ⟨"制定或者调整目录应当", "进行评估论证", "并", "充分听取生产经营单位的意见建议", .must⟩
theorem rule_b926d136596c_6 (e : Evidence) :
    review check_b926d136596c_6 e = .met ↔ complete check_b926d136596c_6 e :=
  met_iff check_b926d136596c_6 e
example : tests check_b926d136596c_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第十二条（节选）　生态公益林的建设应当利用原有地形、地貌、水系、植被，并符合国家有关技术标准；
同案两步履行核对
-/
def check_d0f5e6a79d4f_12 : Rule :=
  ⟨"生态公益林的建设应当", "利用原有地形、地貌、水系、植被", "并", "符合国家有关技术标准", .must⟩
theorem rule_d0f5e6a79d4f_12 (e : Evidence) :
    review check_d0f5e6a79d4f_12 e = .met ↔ complete check_d0f5e6a79d4f_12 e :=
  met_iff check_d0f5e6a79d4f_12 e
example : tests check_d0f5e6a79d4f_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文节选
第二十四条（节选）　省社科联应当建立和完善全省社会科学普及示范基地建设标准和管理规范，指导社会科学普及示范基地的建设和管理。
并列行动分别核对
-/
def check_7c737ddaa256_24 : Rule :=
  ⟨"省社科联应当", "建立和完善全省社会科学普及示范基地建设标准和管理规范", "", "指导社会科学普及示范基地的建设和管理", .must⟩
theorem rule_7c737ddaa256_24 (e : Evidence) :
    review check_7c737ddaa256_24 e = .met ↔ complete check_7c737ddaa256_24 e :=
  met_iff check_7c737ddaa256_24 e
example : tests check_7c737ddaa256_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第二十五条（节选）　体育场馆应当结合各项体育活动，并利用广告屏、牌等设施增加有关科普宣传内容。
同案两步履行核对
-/
def check_612dcd9a0340_25 : Rule :=
  ⟨"体育场馆应当", "结合各项体育活动", "并", "利用广告屏、牌等设施增加有关科普宣传内容", .must⟩
theorem rule_612dcd9a0340_25 (e : Evidence) :
    review check_612dcd9a0340_25 e = .met ↔ complete check_612dcd9a0340_25 e :=
  met_iff check_612dcd9a0340_25 e
example : tests check_612dcd9a0340_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第二十四条（节选）　入库的地方政府储备粮应当达到收购、轮换计划规定的质量等级，并符合国家和省规定的质量及有关安全标准。
同案两步履行核对
-/
def check_41ab8e815aa6_24 : Rule :=
  ⟨"入库的地方政府储备粮应当", "达到收购、轮换计划规定的质量等级", "并", "符合国家和省规定的质量及有关安全标准", .must⟩
theorem rule_41ab8e815aa6_24 (e : Evidence) :
    review check_41ab8e815aa6_24 e = .met ↔ complete check_41ab8e815aa6_24 e :=
  met_iff check_41ab8e815aa6_24 e
example : tests check_41ab8e815aa6_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第五十条（节选）　审计结果应当向理事会和监事会报告，并向社会公布。
同案两步履行核对
-/
def check_b65dfe32da79_50 : Rule :=
  ⟨"审计结果应当", "向理事会和监事会报告", "并", "向社会公布", .must⟩
theorem rule_b65dfe32da79_50 (e : Evidence) :
    review check_b65dfe32da79_50 e = .met ↔ complete check_b65dfe32da79_50 e :=
  met_iff check_b65dfe32da79_50 e
example : tests check_b65dfe32da79_50 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第十七条（节选）　依法在不可移动红色物质资源建设控制地带内进行工程建设，应当确保建设规模、体量、风格、色调与不可移动红色物质资源的历史风貌相协调，不得破坏不可移动红色物质资源历史风貌。
同案履行及禁止核对
-/
def check_0b778cd6cc46_17 : Rule :=
  ⟨"依法在不可移动红色物质资源建设控制地带内进行工程建设，应当", "确保建设规模、体量、风格、色调与不可移动红色物质资源的历史风貌相协调", "不得", "破坏不可移动红色物质资源历史风貌", .mustNot⟩
theorem rule_0b778cd6cc46_17 (e : Evidence) :
    review check_0b778cd6cc46_17 e = .met ↔ complete check_0b778cd6cc46_17 e :=
  met_iff check_0b778cd6cc46_17 e
example : tests check_0b778cd6cc46_17 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第九条（节选）　编制城市、镇总体规划应当遵循绿色生态发展原则，落实生态环保、能源综合利用、水资源综合利用、土地节约集约利用、固体废弃物综合利用、绿色交通等要求。
并列行动分别核对
-/
def check_8714c60de370_9 : Rule :=
  ⟨"编制城市、镇总体规划应当", "遵循绿色生态发展原则", "", "落实生态环保、能源综合利用、水资源综合利用、土地节约集约利用、固体废弃物综合利用、绿色交通等要求", .must⟩
theorem rule_8714c60de370_9 (e : Evidence) :
    review check_8714c60de370_9 e = .met ↔ complete check_8714c60de370_9 e :=
  met_iff check_8714c60de370_9 e
example : tests check_8714c60de370_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第三十六条（节选）　已建成综合管廊的区域，电力、通信、供水等相关管线应当进入，不得另行建设。
同案履行及禁止核对
-/
def check_8714c60de370_36 : Rule :=
  ⟨"已建成综合管廊的区域，电力、通信、供水等相关管线应当", "进入", "不得", "另行建设", .mustNot⟩
theorem rule_8714c60de370_36 (e : Evidence) :
    review check_8714c60de370_36 e = .met ↔ complete check_8714c60de370_36 e :=
  met_iff check_8714c60de370_36 e
example : tests check_8714c60de370_36 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第七条（节选）　报刊、广播、电视、网络等媒体应当开展敬老、养老、助老宣传，引导全社会树立尊重、关心、帮助老年人的社会风尚。
并列行动分别核对
-/
def check_a0eebf2a4b94_7 : Rule :=
  ⟨"报刊、广播、电视、网络等媒体应当", "开展敬老、养老、助老宣传", "", "引导全社会树立尊重、关心、帮助老年人的社会风尚", .must⟩
theorem rule_a0eebf2a4b94_7 (e : Evidence) :
    review check_a0eebf2a4b94_7 e = .met ↔ complete check_a0eebf2a4b94_7 e :=
  met_iff check_a0eebf2a4b94_7 e
example : tests check_a0eebf2a4b94_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文节选
第二十四条（节选）　工业集聚区应当推广串联用水、中水回用和再生水利用等节水技术，建设节水型工业集聚区。
并列行动分别核对
-/
def check_9398348b5efe_24 : Rule :=
  ⟨"工业集聚区应当", "推广串联用水、中水回用和再生水利用等节水技术", "", "建设节水型工业集聚区", .must⟩
theorem rule_9398348b5efe_24 (e : Evidence) :
    review check_9398348b5efe_24 e = .met ↔ complete check_9398348b5efe_24 e :=
  met_iff check_9398348b5efe_24 e
example : tests check_9398348b5efe_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第九十条（节选）　行政机关实施行政给付应当设立账册进行登记，并按照有关规定接受审计监督。
同案两步履行核对
-/
def check_9058c6e11002_90 : Rule :=
  ⟨"行政机关实施行政给付应当", "设立账册进行登记", "并", "按照有关规定接受审计监督", .must⟩
theorem rule_9058c6e11002_90 (e : Evidence) :
    review check_9058c6e11002_90 e = .met ↔ complete check_9058c6e11002_90 e :=
  met_iff check_9058c6e11002_90 e
example : tests check_9058c6e11002_90 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第十三条（节选）　省人民政府、沿线地区各级人民政府应当严格执行国家有关产业结构调整指导目录，依法推进淘汰严重污染环境、破坏生态等的技术、工艺、设备、材料、产品。
并列行动分别核对
-/
def check_0da37261e464_13 : Rule :=
  ⟨"省人民政府、沿线地区各级人民政府应当", "严格执行国家有关产业结构调整指导目录", "", "依法推进淘汰严重污染环境、破坏生态等的技术、工艺、设备、材料、产品", .must⟩
theorem rule_0da37261e464_13 (e : Evidence) :
    review check_0da37261e464_13 e = .met ↔ complete check_0da37261e464_13 e :=
  met_iff check_0da37261e464_13 e
example : tests check_0da37261e464_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第四十五条（节选）　经营快递业务的企业应当为接入邮政管理部门的信息管理系统预留相应的数据接口，并按照规定与邮政管理部门的信息管理系统联网。
同案两步履行核对
-/
def check_9bfbcb0f3f29_45 : Rule :=
  ⟨"经营快递业务的企业应当", "为接入邮政管理部门的信息管理系统预留相应的数据接口", "并", "按照规定与邮政管理部门的信息管理系统联网", .must⟩
theorem rule_9bfbcb0f3f29_45 (e : Evidence) :
    review check_9bfbcb0f3f29_45 e = .met ↔ complete check_9bfbcb0f3f29_45 e :=
  met_iff check_9bfbcb0f3f29_45 e
example : tests check_9bfbcb0f3f29_45 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第十条（节选）　港口、码头、装卸站、水上服务区和从事船舶洗舱、修造、拆解、打捞等作业活动的单位，应当按照规定配备相应的污染防治设施设备和器材，并保持良好的技术状态。
同案两步履行核对
-/
def check_f7c43b52ef60_10 : Rule :=
  ⟨"港口、码头、装卸站、水上服务区和从事船舶洗舱、修造、拆解、打捞等作业活动的单位，应当", "按照规定配备相应的污染防治设施设备和器材", "并", "保持良好的技术状态", .must⟩
theorem rule_f7c43b52ef60_10 (e : Evidence) :
    review check_f7c43b52ef60_10 e = .met ↔ complete check_f7c43b52ef60_10 e :=
  met_iff check_f7c43b52ef60_10 e
example : tests check_f7c43b52ef60_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第三十一条（节选）　地方应当为部队提供有关后勤保障，并负责供给常规性的抢险工具。
同案两步履行核对
-/
def check_3744af96fb70_31 : Rule :=
  ⟨"地方应当", "为部队提供有关后勤保障", "并", "负责供给常规性的抢险工具", .must⟩
theorem rule_3744af96fb70_31 (e : Evidence) :
    review check_3744af96fb70_31 e = .met ↔ complete check_3744af96fb70_31 e :=
  met_iff check_3744af96fb70_31 e
example : tests check_3744af96fb70_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文节选
第二十七条（节选）　县级以上地方人民政府及其财政部门对有规定用途的非税收入应当专款专用，不得挪作他用。
同案履行及禁止核对
-/
def check_77baf3d05e85_27 : Rule :=
  ⟨"县级以上地方人民政府及其财政部门对有规定用途的非税收入应当", "专款专用", "不得", "挪作他用", .mustNot⟩
theorem rule_77baf3d05e85_27 (e : Evidence) :
    review check_77baf3d05e85_27 e = .met ↔ complete check_77baf3d05e85_27 e :=
  met_iff check_77baf3d05e85_27 e
example : tests check_77baf3d05e85_27 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文节选
第八条（节选）　风景名胜区规划应当纳入当地国土空间规划，并与国民经济和社会发展规划相协调。
同案两步履行核对
-/
def check_2f536304f663_8 : Rule :=
  ⟨"风景名胜区规划应当", "纳入当地国土空间规划", "并", "与国民经济和社会发展规划相协调", .must⟩
theorem rule_2f536304f663_8 (e : Evidence) :
    review check_2f536304f663_8 e = .met ↔ complete check_2f536304f663_8 e :=
  met_iff check_2f536304f663_8 e
example : tests check_2f536304f663_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《江苏省高速公路灭火与应急救援条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a24f8ed671438
原文节选
第八条（节选）　高速公路消防救援队应当配置与消防应急救援调度指挥中心联系的有线或者无线通信设备，并保持畅通。
同案两步履行核对
-/
def check_aef4f1b806b2_8 : Rule :=
  ⟨"高速公路消防救援队应当", "配置与消防应急救援调度指挥中心联系的有线或者无线通信设备", "并", "保持畅通", .must⟩
theorem rule_aef4f1b806b2_8 (e : Evidence) :
    review check_aef4f1b806b2_8 e = .met ↔ complete check_aef4f1b806b2_8 e :=
  met_iff check_aef4f1b806b2_8 e
example : tests check_aef4f1b806b2_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
