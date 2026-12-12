import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第十五条（节选）　高等院校、科研机构等利用财政性资金设立的项目所形成的专利成果，由高等院校、科研机构等享有专利权的，自授权公告之日起满三年无正当理由未实施，且发明人、设计人也未申请实施的，高等院校、科研机构等应当将其纳入公开实施清单，并合理确定专利公开实施的方式和费用标准。
同案两步履行核对
-/
def check_c490ba76abd3_15 : Rule :=
  ⟨"高等院校、科研机构等利用财政性资金设立的项目所形成的专利成果，由高等院校、科研机构等享有专利权的，自授权公告之日起满三年无正当理由未实施，且发明人、设计人也未申请实施的，高等院校、科研机构等应当", "将其纳入公开实施清单", "并", "合理确定专利公开实施的方式和费用标准", .must⟩
theorem rule_c490ba76abd3_15 (e : Evidence) :
    review check_c490ba76abd3_15 e = .met ↔ complete check_c490ba76abd3_15 e :=
  met_iff check_c490ba76abd3_15 e
example : tests check_c490ba76abd3_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第十条（节选）　代表提交建议、批评和意见，应当使用统一印制的代表建议、批评和意见专用纸，并将建议、批评和意见文本纸质件及其电子件交代表团或者代表联系组记录、核对后提交。
同案两步履行核对
-/
def check_4dde4c1cf394_10 : Rule :=
  ⟨"代表提交建议、批评和意见，应当", "使用统一印制的代表建议、批评和意见专用纸", "并", "将建议、批评和意见文本纸质件及其电子件交代表团或者代表联系组记录、核对后提交", .must⟩
theorem rule_4dde4c1cf394_10 (e : Evidence) :
    review check_4dde4c1cf394_10 e = .met ↔ complete check_4dde4c1cf394_10 e :=
  met_iff check_4dde4c1cf394_10 e
example : tests check_4dde4c1cf394_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第五十条（节选）　候选人的提名人应当书面向市人民代表大会会议介绍候选人的基本情况和提名理由，并对代表提出的问题作必要的口头或者书面说明。
同案两步履行核对
-/
def check_d51fe30272d4_50 : Rule :=
  ⟨"候选人的提名人应当", "书面向市人民代表大会会议介绍候选人的基本情况和提名理由", "并", "对代表提出的问题作必要的口头或者书面说明", .must⟩
theorem rule_d51fe30272d4_50 (e : Evidence) :
    review check_d51fe30272d4_50 e = .met ↔ complete check_d51fe30272d4_50 e :=
  met_iff check_d51fe30272d4_50 e
example : tests check_d51fe30272d4_50 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第七十七条（节选）　市人民代表大会会议通过的地方性法规、决议、决定、选举结果，发布的公告，以及国民经济与社会发展计划、规划、预算审查结果报告等，应当及时在市人大常委会公报上公布，并在重庆人大网、《重庆日报》上刊载。
同案两步履行核对
-/
def check_d51fe30272d4_77 : Rule :=
  ⟨"市人民代表大会会议通过的地方性法规、决议、决定、选举结果，发布的公告，以及国民经济与社会发展计划、规划、预算审查结果报告等，应当", "及时在市人大常委会公报上公布", "并", "在重庆人大网、《重庆日报》上刊载", .must⟩
theorem rule_d51fe30272d4_77 (e : Evidence) :
    review check_d51fe30272d4_77 e = .met ↔ complete check_d51fe30272d4_77 e :=
  met_iff check_d51fe30272d4_77 e
example : tests check_d51fe30272d4_77 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第十七条（节选）　公园建设施工应当按批准的设计方案进行，不得任意改变。
同案履行及禁止核对
-/
def check_52d3e02b61e6_17 : Rule :=
  ⟨"公园建设施工应当", "按批准的设计方案进行", "不得", "任意改变", .mustNot⟩
theorem rule_52d3e02b61e6_17 (e : Evidence) :
    review check_52d3e02b61e6_17 e = .met ↔ complete check_52d3e02b61e6_17 e :=
  met_iff check_52d3e02b61e6_17 e
example : tests check_52d3e02b61e6_17 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第二十二条（节选）　办案机关和需要经常委托鉴定的单位应当加强鉴定委托的内部管理，统一规范司法鉴定机构选择、委托协议签订、鉴定材料移交等程序。
并列行动分别核对
-/
def check_7ec003e486ca_22 : Rule :=
  ⟨"办案机关和需要经常委托鉴定的单位应当", "加强鉴定委托的内部管理", "", "统一规范司法鉴定机构选择、委托协议签订、鉴定材料移交等程序", .must⟩
theorem rule_7ec003e486ca_22 (e : Evidence) :
    review check_7ec003e486ca_22 e = .met ↔ complete check_7ec003e486ca_22 e :=
  met_iff check_7ec003e486ca_22 e
example : tests check_7ec003e486ca_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第二十条（节选）　任免案提出后至人大常委会会议表决前，有公民、法人或者其他组织举报被提名人存在重大错误或者违法违纪问题的，提名人应当尽快调查核实，并向人大常委会主任会议或人大常委会提出书面报告。
同案两步履行核对
-/
def check_d247b3f1c772_20 : Rule :=
  ⟨"任免案提出后至人大常委会会议表决前，有公民、法人或者其他组织举报被提名人存在重大错误或者违法违纪问题的，提名人应当", "尽快调查核实", "并", "向人大常委会主任会议或人大常委会提出书面报告", .must⟩
theorem rule_d247b3f1c772_20 (e : Evidence) :
    review check_d247b3f1c772_20 e = .met ↔ complete check_d247b3f1c772_20 e :=
  met_iff check_d247b3f1c772_20 e
example : tests check_d247b3f1c772_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第三十二条（节选）　依照本条例第三十一条规定按照农用地管理的，不再办理农用地转用手续，区县（自治县）人民政府在依法申请征收土地时，应当编制和提交农用地管护利用方案，并在征收后组织实施。
同案两步履行核对
-/
def check_22e4e7aa1373_32 : Rule :=
  ⟨"依照本条例第三十一条规定按照农用地管理的，不再办理农用地转用手续，区县（自治县）人民政府在依法申请征收土地时，应当", "编制和提交农用地管护利用方案", "并", "在征收后组织实施", .must⟩
theorem rule_22e4e7aa1373_32 (e : Evidence) :
    review check_22e4e7aa1373_32 e = .met ↔ complete check_22e4e7aa1373_32 e :=
  met_iff check_22e4e7aa1373_32 e
example : tests check_22e4e7aa1373_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第八十八条（节选）　负责组织查处的主管部门、乡（镇）人民政府或者综合执法机构对本条例第七十四条所列违法建筑，应当责令停止建设，并依照有关法律、法规进行查处。
同案两步履行核对
-/
def check_be7bfb6ca5d0_88 : Rule :=
  ⟨"负责组织查处的主管部门、乡（镇）人民政府或者综合执法机构对本条例第七十四条所列违法建筑，应当", "责令停止建设", "并", "依照有关法律、法规进行查处", .must⟩
theorem rule_be7bfb6ca5d0_88 (e : Evidence) :
    review check_be7bfb6ca5d0_88 e = .met ↔ complete check_be7bfb6ca5d0_88 e :=
  met_iff check_be7bfb6ca5d0_88 e
example : tests check_be7bfb6ca5d0_88 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第十七条（节选）　被检查者应当配合，不得拒绝、阻挠和拖延。
同案履行及禁止核对
-/
def check_01c5111672d9_17 : Rule :=
  ⟨"被检查者应当", "配合", "不得", "拒绝、阻挠和拖延", .mustNot⟩
theorem rule_01c5111672d9_17 (e : Evidence) :
    review check_01c5111672d9_17 e = .met ↔ complete check_01c5111672d9_17 e :=
  met_iff check_01c5111672d9_17 e
example : tests check_01c5111672d9_17 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第十四条（节选）　社区应当建有综合性文化服务中心，并根据需要建设社区书屋。
同案两步履行核对
-/
def check_e5e70d0fa486_14 : Rule :=
  ⟨"社区应当", "建有综合性文化服务中心", "并", "根据需要建设社区书屋", .must⟩
theorem rule_e5e70d0fa486_14 (e : Evidence) :
    review check_e5e70d0fa486_14 e = .met ↔ complete check_e5e70d0fa486_14 e :=
  met_iff check_e5e70d0fa486_14 e
example : tests check_e5e70d0fa486_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第二十三条（节选）　村民小组应当执行村民会议、村民代表会议、村民小组会议的决定，接受村民委员会的指导。
并列行动分别核对
-/
def check_ec5f7c1f0bbc_23 : Rule :=
  ⟨"村民小组应当", "执行村民会议、村民代表会议、村民小组会议的决定", "", "接受村民委员会的指导", .must⟩
theorem rule_ec5f7c1f0bbc_23 (e : Evidence) :
    review check_ec5f7c1f0bbc_23 e = .met ↔ complete check_ec5f7c1f0bbc_23 e :=
  met_iff check_ec5f7c1f0bbc_23 e
example : tests check_ec5f7c1f0bbc_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第二十七条（节选）　其户籍所在地未成年人救助保护机构应当对其父母或者其他监护人提供家庭教育指导，并将其履行家庭教育义务的情况纳入监护评估内容。
同案两步履行核对
-/
def check_c88e19429304_27 : Rule :=
  ⟨"其户籍所在地未成年人救助保护机构应当", "对其父母或者其他监护人提供家庭教育指导", "并", "将其履行家庭教育义务的情况纳入监护评估内容", .must⟩
theorem rule_c88e19429304_27 (e : Evidence) :
    review check_c88e19429304_27 e = .met ↔ complete check_c88e19429304_27 e :=
  met_iff check_c88e19429304_27 e
example : tests check_c88e19429304_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第四十二条（节选）　罢免要求应当书面提出，并列明罢免理由。
同案两步履行核对
-/
def check_5dc78122069b_42 : Rule :=
  ⟨"罢免要求应当", "书面提出", "并", "列明罢免理由", .must⟩
theorem rule_5dc78122069b_42 (e : Evidence) :
    review check_5dc78122069b_42 e = .met ↔ complete check_5dc78122069b_42 e :=
  met_iff check_5dc78122069b_42 e
example : tests check_5dc78122069b_42 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第四十四条（节选）　县级以上人民政府或有关部门，在接到工会处理申请三十日内应当依法作出处理，并将处理结果书面通知工会。
同案两步履行核对
-/
def check_bbaa37f8d789_44 : Rule :=
  ⟨"县级以上人民政府或有关部门，在接到工会处理申请三十日内应当", "依法作出处理", "并", "将处理结果书面通知工会", .must⟩
theorem rule_bbaa37f8d789_44 (e : Evidence) :
    review check_bbaa37f8d789_44 e = .met ↔ complete check_bbaa37f8d789_44 e :=
  met_iff check_bbaa37f8d789_44 e
example : tests check_bbaa37f8d789_44 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第二十一条（节选）　建筑企业因出现法定情况，确实不能完成承包的建筑工程或者不能完全履行合同的，应当依法与建设单位协商变更或者解除合同，并依法承担相应的法律责任。
同案两步履行核对
-/
def check_9502480e74c6_21 : Rule :=
  ⟨"建筑企业因出现法定情况，确实不能完成承包的建筑工程或者不能完全履行合同的，应当", "依法与建设单位协商变更或者解除合同", "并", "依法承担相应的法律责任", .must⟩
theorem rule_9502480e74c6_21 (e : Evidence) :
    review check_9502480e74c6_21 e = .met ↔ complete check_9502480e74c6_21 e :=
  met_iff check_9502480e74c6_21 e
example : tests check_9502480e74c6_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第二十二条（节选）　市、区县（自治县）人民政府及其住房城乡建设主管部门应当积极培育建筑业市场，发展与建筑活动相关的监理、代理、信息、咨询等服务业。
并列行动分别核对
-/
def check_9502480e74c6_22 : Rule :=
  ⟨"市、区县（自治县）人民政府及其住房城乡建设主管部门应当", "积极培育建筑业市场", "", "发展与建筑活动相关的监理、代理、信息、咨询等服务业", .must⟩
theorem rule_9502480e74c6_22 (e : Evidence) :
    review check_9502480e74c6_22 e = .met ↔ complete check_9502480e74c6_22 e :=
  met_iff check_9502480e74c6_22 e
example : tests check_9502480e74c6_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第二十九条（节选）　建筑工程项目应当执行国家和本市的建设工程计价依据和计价规则，合理确定和有效控制工程造价。
并列行动分别核对
-/
def check_9502480e74c6_29 : Rule :=
  ⟨"建筑工程项目应当", "执行国家和本市的建设工程计价依据和计价规则", "", "合理确定和有效控制工程造价", .must⟩
theorem rule_9502480e74c6_29 (e : Evidence) :
    review check_9502480e74c6_29 e = .met ↔ complete check_9502480e74c6_29 e :=
  met_iff check_9502480e74c6_29 e
example : tests check_9502480e74c6_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市惩治拐卖妇女儿童条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313
原文节选
第十六条（节选）　对被解救的妇女、儿童，其配偶、父母或其他监护人必须接收，并履行法定义务。
同案两步履行核对
-/
def check_bf225a005086_16 : Rule :=
  ⟨"对被解救的妇女、儿童，其配偶、父母或其他监护人必须", "接收", "并", "履行法定义务", .must⟩
theorem rule_bf225a005086_16 (e : Evidence) :
    review check_bf225a005086_16 e = .met ↔ complete check_bf225a005086_16 e :=
  met_iff check_bf225a005086_16 e
example : tests check_bf225a005086_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文节选
第二十九条（节选）　专项督导或者综合督导结束，教育督导机构应当向本级人民政府提交督导报告，并将督导报告报上一级人民政府教育督导机构备案。
同案两步履行核对
-/
def check_c2f43f6bf354_29 : Rule :=
  ⟨"专项督导或者综合督导结束，教育督导机构应当", "向本级人民政府提交督导报告", "并", "将督导报告报上一级人民政府教育督导机构备案", .must⟩
theorem rule_c2f43f6bf354_29 (e : Evidence) :
    review check_c2f43f6bf354_29 e = .met ↔ complete check_c2f43f6bf354_29 e :=
  met_iff check_c2f43f6bf354_29 e
example : tests check_c2f43f6bf354_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第三条（节选）　旅游业发展应当遵循社会效益、经济效益和生态效益相统一的原则，倡导健康、文明、环保旅游。
并列行动分别核对
-/
def check_f9de6045d20c_3 : Rule :=
  ⟨"旅游业发展应当", "遵循社会效益、经济效益和生态效益相统一的原则", "", "倡导健康、文明、环保旅游", .must⟩
theorem rule_f9de6045d20c_3 (e : Evidence) :
    review check_f9de6045d20c_3 e = .met ↔ complete check_f9de6045d20c_3 e :=
  met_iff check_f9de6045d20c_3 e
example : tests check_f9de6045d20c_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第二十六条（节选）　利用民族文化资源、历史文化风貌区、优秀历史建筑以及其他历史人文资源开发旅游项目，应当保持其特有的民族特色、传统格局和历史风貌，不得擅自改建、迁移、拆除。
同案履行及禁止核对
-/
def check_f9de6045d20c_26 : Rule :=
  ⟨"利用民族文化资源、历史文化风貌区、优秀历史建筑以及其他历史人文资源开发旅游项目，应当", "保持其特有的民族特色、传统格局和历史风貌", "不得", "擅自改建、迁移、拆除", .mustNot⟩
theorem rule_f9de6045d20c_26 (e : Evidence) :
    review check_f9de6045d20c_26 e = .met ↔ complete check_f9de6045d20c_26 e :=
  met_iff check_f9de6045d20c_26 e
example : tests check_f9de6045d20c_26 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第二十九条（节选）　旅游者应当履行法定和约定义务，遵守社会公德和旅游文明行为规范。
并列行动分别核对
-/
def check_f9de6045d20c_29 : Rule :=
  ⟨"旅游者应当", "履行法定和约定义务", "", "遵守社会公德和旅游文明行为规范", .must⟩
theorem rule_f9de6045d20c_29 (e : Evidence) :
    review check_f9de6045d20c_29 e = .met ↔ complete check_f9de6045d20c_29 e :=
  met_iff check_f9de6045d20c_29 e
example : tests check_f9de6045d20c_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第四十四条（节选）　罢免要求应当书面提出，并列明罢免理由。
同案两步履行核对
-/
def check_8932e57a0540_44 : Rule :=
  ⟨"罢免要求应当", "书面提出", "并", "列明罢免理由", .must⟩
theorem rule_8932e57a0540_44 (e : Evidence) :
    review check_8932e57a0540_44 e = .met ↔ complete check_8932e57a0540_44 e :=
  met_iff check_8932e57a0540_44 e
example : tests check_8932e57a0540_44 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第二十条（节选）　检查者应当出示有关证件，并为被检查者保守检查中获取的商业秘密、个人隐私和个人信息。
同案两步履行核对
-/
def check_a2ce1adef102_20 : Rule :=
  ⟨"检查者应当", "出示有关证件", "并", "为被检查者保守检查中获取的商业秘密、个人隐私和个人信息", .must⟩
theorem rule_a2ce1adef102_20 (e : Evidence) :
    review check_a2ce1adef102_20 e = .met ↔ complete check_a2ce1adef102_20 e :=
  met_iff check_a2ce1adef102_20 e
example : tests check_a2ce1adef102_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第七条（节选）　新建、扩建以及改建调整原有功能的水工程，所在江河、湖泊的流域和区域有关综合规划、防洪规划尚未编制或者批复的，建设单位应当就水工程是否符合流域治理、开发、保护的要求或者防洪的要求编制专题论证报告，并申请办理水工程建设规划同意书。
同案两步履行核对
-/
def check_53a67d8c3adb_7 : Rule :=
  ⟨"新建、扩建以及改建调整原有功能的水工程，所在江河、湖泊的流域和区域有关综合规划、防洪规划尚未编制或者批复的，建设单位应当", "就水工程是否符合流域治理、开发、保护的要求或者防洪的要求编制专题论证报告", "并", "申请办理水工程建设规划同意书", .must⟩
theorem rule_53a67d8c3adb_7 (e : Evidence) :
    review check_53a67d8c3adb_7 e = .met ↔ complete check_53a67d8c3adb_7 e :=
  met_iff check_53a67d8c3adb_7 e
example : tests check_53a67d8c3adb_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第二十三条（节选）　开发利用河道，确需占用河道行洪断面的，开发利用单位应当采取措施恢复或者扩大河道原有行洪断面，不得抬高河道水位。
同案履行及禁止核对
-/
def check_d67616795869_23 : Rule :=
  ⟨"开发利用河道，确需占用河道行洪断面的，开发利用单位应当", "采取措施恢复或者扩大河道原有行洪断面", "不得", "抬高河道水位", .mustNot⟩
theorem rule_d67616795869_23 (e : Evidence) :
    review check_d67616795869_23 e = .met ↔ complete check_d67616795869_23 e :=
  met_iff check_d67616795869_23 e
example : tests check_d67616795869_23 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第二十八条（节选）　从事客运业的经营者，应当按规定收费，不得拒载、绕道、中途停运或者违背旅客意愿中途让旅客换乘其他车辆。
同案履行及禁止核对
-/
def check_04601ef9c3f2_28 : Rule :=
  ⟨"从事客运业的经营者，应当", "按规定收费", "不得", "拒载、绕道、中途停运或者违背旅客意愿中途让旅客换乘其他车辆", .mustNot⟩
theorem rule_04601ef9c3f2_28 (e : Evidence) :
    review check_04601ef9c3f2_28 e = .met ↔ complete check_04601ef9c3f2_28 e :=
  met_iff check_04601ef9c3f2_28 e
example : tests check_04601ef9c3f2_28 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第三十条（节选）　从事文化娱乐业的经营者，应当依法从事生产经营活动，不得生产、销售暴力、淫秽和其他违禁商品或者提供色情等不健康服务。
同案履行及禁止核对
-/
def check_04601ef9c3f2_30 : Rule :=
  ⟨"从事文化娱乐业的经营者，应当", "依法从事生产经营活动", "不得", "生产、销售暴力、淫秽和其他违禁商品或者提供色情等不健康服务", .mustNot⟩
theorem rule_04601ef9c3f2_30 (e : Evidence) :
    review check_04601ef9c3f2_30 e = .met ↔ complete check_04601ef9c3f2_30 e :=
  met_iff check_04601ef9c3f2_30 e
example : tests check_04601ef9c3f2_30 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第二十八条（节选）　使用锅炉应当符合环境保护标准或者要求，不得使用未依法提供建设项目环境影响评价批复文件或者大气污染物排放不符合强制性要求的锅炉。
同案履行及禁止核对
-/
def check_27101f8a98b3_28 : Rule :=
  ⟨"使用锅炉应当", "符合环境保护标准或者要求", "不得", "使用未依法提供建设项目环境影响评价批复文件或者大气污染物排放不符合强制性要求的锅炉", .mustNot⟩
theorem rule_27101f8a98b3_28 (e : Evidence) :
    review check_27101f8a98b3_28 e = .met ↔ complete check_27101f8a98b3_28 e :=
  met_iff check_27101f8a98b3_28 e
example : tests check_27101f8a98b3_28 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第十七条（节选）　市发展改革部门收到建议后，应当征求各区县（自治县）、各有关部门与相关市场主体、行业协会、法律服务机构、专家学者和社会公众的意见，并报经市人民政府核准后纳入或者调整补充目录。
同案两步履行核对
-/
def check_380fb232551f_17 : Rule :=
  ⟨"市发展改革部门收到建议后，应当", "征求各区县（自治县）、各有关部门与相关市场主体、行业协会、法律服务机构、专家学者和社会公众的意见", "并", "报经市人民政府核准后纳入或者调整补充目录", .must⟩
theorem rule_380fb232551f_17 (e : Evidence) :
    review check_380fb232551f_17 e = .met ↔ complete check_380fb232551f_17 e :=
  met_iff check_380fb232551f_17 e
example : tests check_380fb232551f_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第三十五条（节选）　市发展改革部门收到建议后，应当征求各区县（自治县）、各有关部门与相关市场主体、行业协会、法律服务机构、专家学者和社会公众的意见，并报经市人民政府核准后纳入或者调整补充清单。
同案两步履行核对
-/
def check_380fb232551f_35 : Rule :=
  ⟨"市发展改革部门收到建议后，应当", "征求各区县（自治县）、各有关部门与相关市场主体、行业协会、法律服务机构、专家学者和社会公众的意见", "并", "报经市人民政府核准后纳入或者调整补充清单", .must⟩
theorem rule_380fb232551f_35 (e : Evidence) :
    review check_380fb232551f_35 e = .met ↔ complete check_380fb232551f_35 e :=
  met_iff check_380fb232551f_35 e
example : tests check_380fb232551f_35 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第十条（节选）　广播、电影、电视、报刊、网络等应当开展维护老年人合法权益的宣传，引导全社会树立尊重、关心、帮助老年人的社会风尚。
并列行动分别核对
-/
def check_829fc067c267_10 : Rule :=
  ⟨"广播、电影、电视、报刊、网络等应当", "开展维护老年人合法权益的宣传", "", "引导全社会树立尊重、关心、帮助老年人的社会风尚", .must⟩
theorem rule_829fc067c267_10 (e : Evidence) :
    review check_829fc067c267_10 e = .met ↔ complete check_829fc067c267_10 e :=
  met_iff check_829fc067c267_10 e
example : tests check_829fc067c267_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第十九条（节选）　赡养人以及其他家庭成员应当尊重老年夫妇共同生活的权利，不得强行或者变相让老年夫妇分居生活。
同案履行及禁止核对
-/
def check_829fc067c267_19 : Rule :=
  ⟨"赡养人以及其他家庭成员应当", "尊重老年夫妇共同生活的权利", "不得", "强行或者变相让老年夫妇分居生活", .mustNot⟩
theorem rule_829fc067c267_19 (e : Evidence) :
    review check_829fc067c267_19 e = .met ↔ complete check_829fc067c267_19 e :=
  met_iff check_829fc067c267_19 e
example : tests check_829fc067c267_19 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第十九条（节选）　计量检定印、证，应当按国家有关规定制作、使用，不得伪造、盗用、非法买卖计量检定印、证。
同案履行及禁止核对
-/
def check_450c84cac489_19 : Rule :=
  ⟨"计量检定印、证，应当", "按国家有关规定制作、使用", "不得", "伪造、盗用、非法买卖计量检定印、证", .mustNot⟩
theorem rule_450c84cac489_19 (e : Evidence) :
    review check_450c84cac489_19 e = .met ↔ complete check_450c84cac489_19 e :=
  met_iff check_450c84cac489_19 e
example : tests check_450c84cac489_19 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第五十五条（节选）　因一方过错导致集体合同未履行或者未完全履行的，有过错的一方应当继续履行集体合同，并承担由此给对方造成的经济损失。
同案两步履行核对
-/
def check_eb6d09f35f2d_55 : Rule :=
  ⟨"因一方过错导致集体合同未履行或者未完全履行的，有过错的一方应当", "继续履行集体合同", "并", "承担由此给对方造成的经济损失", .must⟩
theorem rule_eb6d09f35f2d_55 (e : Evidence) :
    review check_eb6d09f35f2d_55 e = .met ↔ complete check_eb6d09f35f2d_55 e :=
  met_iff check_eb6d09f35f2d_55 e
example : tests check_eb6d09f35f2d_55 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
