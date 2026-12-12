import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《南京市中山陵园风景区保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff
原文节选
第八条（节选）　风景区详细规划和各景区设计，任何单位和个人必须严格遵守，不得擅自改变。
同案履行及禁止核对
-/
def check_df2e58e35d50_8 : Rule :=
  ⟨"风景区详细规划和各景区设计，任何单位和个人必须", "严格遵守", "不得", "擅自改变", .mustNot⟩
theorem rule_df2e58e35d50_8 (e : Evidence) :
    review check_df2e58e35d50_8 e = .met ↔ complete check_df2e58e35d50_8 e :=
  met_iff check_df2e58e35d50_8 e
example : tests check_df2e58e35d50_8 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第十条（节选）　市人民代表大会全体会议应当听取市人民政府关于计划草案和预算草案的报告，并进行审议。
同案两步履行核对
-/
def check_553514854e2c_10 : Rule :=
  ⟨"市人民代表大会全体会议应当", "听取市人民政府关于计划草案和预算草案的报告", "并", "进行审议", .must⟩
theorem rule_553514854e2c_10 (e : Evidence) :
    review check_553514854e2c_10 e = .met ↔ complete check_553514854e2c_10 e :=
  met_iff check_553514854e2c_10 e
example : tests check_553514854e2c_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6ec91c210c65
原文节选
第十五条（节选）　对市人大常委会重大事项决议、决定的执行情况或者审议意见研究处理的情况，市人民代表大会及其常务委员会有关工作机构应当进行检查，并将检查情况向主任会议报告。
同案两步履行核对
-/
def check_e6828a162da1_15 : Rule :=
  ⟨"对市人大常委会重大事项决议、决定的执行情况或者审议意见研究处理的情况，市人民代表大会及其常务委员会有关工作机构应当", "进行检查", "并", "将检查情况向主任会议报告", .must⟩
theorem rule_e6828a162da1_15 (e : Evidence) :
    review check_e6828a162da1_15 e = .met ↔ complete check_e6828a162da1_15 e :=
  met_iff check_e6828a162da1_15 e
example : tests check_e6828a162da1_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第三十四条（节选）　管理中心应当加强内部制度建设，建立审贷分离、分级审批贷款、财务交叉复核和内部审计等制度。
并列行动分别核对
-/
def check_3bb4f3e4859a_34 : Rule :=
  ⟨"管理中心应当", "加强内部制度建设", "", "建立审贷分离、分级审批贷款、财务交叉复核和内部审计等制度", .must⟩
theorem rule_3bb4f3e4859a_34 (e : Evidence) :
    review check_3bb4f3e4859a_34 e = .met ↔ complete check_3bb4f3e4859a_34 e :=
  met_iff check_3bb4f3e4859a_34 e
example : tests check_3bb4f3e4859a_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第六条（节选）　广播、电视、报刊等新闻媒体应当加强对技术转移活动的宣传，推动技术转移活动的开展。
并列行动分别核对
-/
def check_69fd8b4c0f87_6 : Rule :=
  ⟨"广播、电视、报刊等新闻媒体应当", "加强对技术转移活动的宣传", "", "推动技术转移活动的开展", .must⟩
theorem rule_69fd8b4c0f87_6 (e : Evidence) :
    review check_69fd8b4c0f87_6 e = .met ↔ complete check_69fd8b4c0f87_6 e :=
  met_iff check_69fd8b4c0f87_6 e
example : tests check_69fd8b4c0f87_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文节选
第三十二条（节选）　镇人民政府（街道办事处）应当加强对乡道、村道建设和养护工作的监督检查，协助县（区）公路管理机构做好农村公路的路政管理工作。
并列行动分别核对
-/
def check_a7603b28a18e_32 : Rule :=
  ⟨"镇人民政府（街道办事处）应当", "加强对乡道、村道建设和养护工作的监督检查", "", "协助县（区）公路管理机构做好农村公路的路政管理工作", .must⟩
theorem rule_a7603b28a18e_32 (e : Evidence) :
    review check_a7603b28a18e_32 e = .met ↔ complete check_a7603b28a18e_32 e :=
  met_iff check_a7603b28a18e_32 e
example : tests check_a7603b28a18e_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文节选
第二十六条（节选）　按照国家规定应当加施标识而没有标识的动物，不得销售和收购。
同案履行及禁止核对
-/
def check_7d869faea8dd_26 : Rule :=
  ⟨"按照国家规定应当", "加施标识而没有标识的动物", "不得", "销售和收购", .mustNot⟩
theorem rule_7d869faea8dd_26 (e : Evidence) :
    review check_7d869faea8dd_26 e = .met ↔ complete check_7d869faea8dd_26 e :=
  met_iff check_7d869faea8dd_26 e
example : tests check_7d869faea8dd_26 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第三十三条（节选）　农村土地综合整治项目选择应当充分尊重项目所在地集体经济组织意见，并依法进行公示。
同案两步履行核对
-/
def check_569a40208a01_33 : Rule :=
  ⟨"农村土地综合整治项目选择应当", "充分尊重项目所在地集体经济组织意见", "并", "依法进行公示", .must⟩
theorem rule_569a40208a01_33 (e : Evidence) :
    review check_569a40208a01_33 e = .met ↔ complete check_569a40208a01_33 e :=
  met_iff check_569a40208a01_33 e
example : tests check_569a40208a01_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第三条（节选）　作为南京大屠杀死难者国家公祭活动举办地，本市应当加强对国家公祭活动的保障，组织开展各种形式的悼念活动和国家公祭主题教育、宣传等工作。
并列行动分别核对
-/
def check_b818cb4a569f_3 : Rule :=
  ⟨"作为南京大屠杀死难者国家公祭活动举办地，本市应当", "加强对国家公祭活动的保障", "", "组织开展各种形式的悼念活动和国家公祭主题教育、宣传等工作", .must⟩
theorem rule_b818cb4a569f_3 (e : Evidence) :
    review check_b818cb4a569f_3 e = .met ↔ complete check_b818cb4a569f_3 e :=
  met_iff check_b818cb4a569f_3 e
example : tests check_b818cb4a569f_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第九条（节选）　城市绿地系统规划应当在批准前十日内公示，并采取召开论证会或者听证会等形式公开征求意见。
同案两步履行核对
-/
def check_6b6011b9f5ed_9 : Rule :=
  ⟨"城市绿地系统规划应当", "在批准前十日内公示", "并", "采取召开论证会或者听证会等形式公开征求意见", .must⟩
theorem rule_6b6011b9f5ed_9 (e : Evidence) :
    review check_6b6011b9f5ed_9 e = .met ↔ complete check_6b6011b9f5ed_9 e :=
  met_iff check_6b6011b9f5ed_9 e
example : tests check_6b6011b9f5ed_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文节选
第七条（节选）　技术交易活动，应当遵循自愿、平等、互利有偿和诚实信用的原则，维护国家利益和社会公共利益。
并列行动分别核对
-/
def check_6746d94ace10_7 : Rule :=
  ⟨"技术交易活动，应当", "遵循自愿、平等、互利有偿和诚实信用的原则", "", "维护国家利益和社会公共利益", .must⟩
theorem rule_6746d94ace10_7 (e : Evidence) :
    review check_6746d94ace10_7 e = .met ↔ complete check_6746d94ace10_7 e :=
  met_iff check_6746d94ace10_7 e
example : tests check_6746d94ace10_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第三十一条（节选）　市、区人民政府和江北新区管理机构及其有关部门，应当将教育督导报告和评估报告、监测结果作为对被督导单位及其相关负责人考核、奖惩的重要依据，并作为制定教育政策、作出教育决策和安排教育项目的重要参考。
同案两步履行核对
-/
def check_b2eec7f81bf0_31 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构及其有关部门，应当", "将教育督导报告和评估报告、监测结果作为对被督导单位及其相关负责人考核、奖惩的重要依据", "并", "作为制定教育政策、作出教育决策和安排教育项目的重要参考", .must⟩
theorem rule_b2eec7f81bf0_31 (e : Evidence) :
    review check_b2eec7f81bf0_31 e = .met ↔ complete check_b2eec7f81bf0_31 e :=
  met_iff check_b2eec7f81bf0_31 e
example : tests check_b2eec7f81bf0_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第十八条（节选）　非本市户籍未成年人遭受其监护人侵害的，或者监护人失踪、死亡以及被拘留、逮捕、强制戒毒的，市、区未成年人保护委员会办公室应当协调相关未成年人保护委员会成员单位联系其户籍地相关部门，处理未成年人的生活、教育问题。
并列行动分别核对
-/
def check_5e2eff7eb2ce_18 : Rule :=
  ⟨"非本市户籍未成年人遭受其监护人侵害的，或者监护人失踪、死亡以及被拘留、逮捕、强制戒毒的，市、区未成年人保护委员会办公室应当", "协调相关未成年人保护委员会成员单位联系其户籍地相关部门", "", "处理未成年人的生活、教育问题", .must⟩
theorem rule_5e2eff7eb2ce_18 (e : Evidence) :
    review check_5e2eff7eb2ce_18 e = .met ↔ complete check_5e2eff7eb2ce_18 e :=
  met_iff check_5e2eff7eb2ce_18 e
example : tests check_5e2eff7eb2ce_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第九条（节选）　市、区人民政府和江北新区管理机构应当遵循源头预防的原则，依法建立覆盖全人群和全生命周期的残疾预防服务体系。
并列行动分别核对
-/
def check_b6dd69a2af10_9 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构应当", "遵循源头预防的原则", "", "依法建立覆盖全人群和全生命周期的残疾预防服务体系", .must⟩
theorem rule_b6dd69a2af10_9 (e : Evidence) :
    review check_b6dd69a2af10_9 e = .met ↔ complete check_b6dd69a2af10_9 e :=
  met_iff check_b6dd69a2af10_9 e
example : tests check_b6dd69a2af10_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第三十四条（节选）　教育、文化和旅游等行政主管部门和残疾人联合会应当扶持残疾人文化事业，鼓励、帮助残疾人从事文学艺术等创造性劳动。
并列行动分别核对
-/
def check_b6dd69a2af10_34 : Rule :=
  ⟨"教育、文化和旅游等行政主管部门和残疾人联合会应当", "扶持残疾人文化事业", "", "鼓励、帮助残疾人从事文学艺术等创造性劳动", .must⟩
theorem rule_b6dd69a2af10_34 (e : Evidence) :
    review check_b6dd69a2af10_34 e = .met ↔ complete check_b6dd69a2af10_34 e :=
  met_iff check_b6dd69a2af10_34 e
example : tests check_b6dd69a2af10_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第四十六条（节选）　城镇新建、改建、扩建的无障碍设施工程应当与主体工程同步设计、同步施工、同步验收投入使用，并与周边的无障碍设施相衔接。
同案两步履行核对
-/
def check_b6dd69a2af10_46 : Rule :=
  ⟨"城镇新建、改建、扩建的无障碍设施工程应当", "与主体工程同步设计、同步施工、同步验收投入使用", "并", "与周边的无障碍设施相衔接", .must⟩
theorem rule_b6dd69a2af10_46 (e : Evidence) :
    review check_b6dd69a2af10_46 e = .met ↔ complete check_b6dd69a2af10_46 e :=
  met_iff check_b6dd69a2af10_46 e
example : tests check_b6dd69a2af10_46 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第五十二条（节选）　组织选举工作应当为残疾人参加选举提供便利，并为有需求的残疾人提供盲文、大字等无障碍信息交流服务或者人工咨询服务。
同案两步履行核对
-/
def check_b6dd69a2af10_52 : Rule :=
  ⟨"组织选举工作应当", "为残疾人参加选举提供便利", "并", "为有需求的残疾人提供盲文、大字等无障碍信息交流服务或者人工咨询服务", .must⟩
theorem rule_b6dd69a2af10_52 (e : Evidence) :
    review check_b6dd69a2af10_52 e = .met ↔ complete check_b6dd69a2af10_52 e :=
  met_iff check_b6dd69a2af10_52 e
example : tests check_b6dd69a2af10_52 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第二十七条（节选）　建筑节能检测机构出具的检测报告应当真实完整，不得出具虚假报告。
同案履行及禁止核对
-/
def check_4ac63fd6c002_27 : Rule :=
  ⟨"建筑节能检测机构出具的检测报告应当", "真实完整", "不得", "出具虚假报告", .mustNot⟩
theorem rule_4ac63fd6c002_27 (e : Evidence) :
    review check_4ac63fd6c002_27 e = .met ↔ complete check_4ac63fd6c002_27 e :=
  met_iff check_4ac63fd6c002_27 e
example : tests check_4ac63fd6c002_27 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文节选
第十条（节选）　景区内的建设项目应当符合景区详细规划和景区设计，并依法报经批准。
同案两步履行核对
-/
def check_9cf3b30dee67_10 : Rule :=
  ⟨"景区内的建设项目应当", "符合景区详细规划和景区设计", "并", "依法报经批准", .must⟩
theorem rule_9cf3b30dee67_10 (e : Evidence) :
    review check_9cf3b30dee67_10 e = .met ↔ complete check_9cf3b30dee67_10 e :=
  met_iff check_9cf3b30dee67_10 e
example : tests check_9cf3b30dee67_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第十三条（节选）　新安装的乘客电梯，建设单位应当配备具有运行参数采集、网络远程传输等功能的电梯运行监测装置，并接入智慧电梯平台。
同案两步履行核对
-/
def check_f55a0c3ff2b0_13 : Rule :=
  ⟨"新安装的乘客电梯，建设单位应当", "配备具有运行参数采集、网络远程传输等功能的电梯运行监测装置", "并", "接入智慧电梯平台", .must⟩
theorem rule_f55a0c3ff2b0_13 (e : Evidence) :
    review check_f55a0c3ff2b0_13 e = .met ↔ complete check_f55a0c3ff2b0_13 e :=
  met_iff check_f55a0c3ff2b0_13 e
example : tests check_f55a0c3ff2b0_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第七条（节选）　社会治理工作应当尊重人民群众的主体地位，保障公众知情权、参与权、表达权、监督权。
并列行动分别核对
-/
def check_5567adcc145b_7 : Rule :=
  ⟨"社会治理工作应当", "尊重人民群众的主体地位", "", "保障公众知情权、参与权、表达权、监督权", .must⟩
theorem rule_5567adcc145b_7 (e : Evidence) :
    review check_5567adcc145b_7 e = .met ↔ complete check_5567adcc145b_7 e :=
  met_iff check_5567adcc145b_7 e
example : tests check_5567adcc145b_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第九条（节选）　社会科学界联合会应当协助政府推动社会科学知识普及工作，加强对社会科学知识普及工作的组织和指导。
并列行动分别核对
-/
def check_f49981c16bb1_9 : Rule :=
  ⟨"社会科学界联合会应当", "协助政府推动社会科学知识普及工作", "", "加强对社会科学知识普及工作的组织和指导", .must⟩
theorem rule_f49981c16bb1_9 (e : Evidence) :
    review check_f49981c16bb1_9 e = .met ↔ complete check_f49981c16bb1_9 e :=
  met_iff check_f49981c16bb1_9 e
example : tests check_f49981c16bb1_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第二十八条（节选）　新建和已建的桥梁及其他与通航有关的设施，建设单位或者管理单位应当履行管理和维护责任，管理维护费用列入资金预算。
并列行动分别核对
-/
def check_24d951f38b16_28 : Rule :=
  ⟨"新建和已建的桥梁及其他与通航有关的设施，建设单位或者管理单位应当", "履行管理和维护责任", "", "管理维护费用列入资金预算", .must⟩
theorem rule_24d951f38b16_28 (e : Evidence) :
    review check_24d951f38b16_28 e = .met ↔ complete check_24d951f38b16_28 e :=
  met_iff check_24d951f38b16_28 e
example : tests check_24d951f38b16_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第二十条（节选）　经营快递业务的企业应当规范经营活动，维护用户合法权益。
并列行动分别核对
-/
def check_263f170233a2_20 : Rule :=
  ⟨"经营快递业务的企业应当", "规范经营活动", "", "维护用户合法权益", .must⟩
theorem rule_263f170233a2_20 (e : Evidence) :
    review check_263f170233a2_20 e = .met ↔ complete check_263f170233a2_20 e :=
  met_iff check_263f170233a2_20 e
example : tests check_263f170233a2_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第四条（节选）　长江桥梁隧道的建设和管理应当遵循统筹规划、安全第一、保障通行、保护环境、建设管理养护并重的原则，推广运用大数据、物联网等智能科技手段管理长江桥梁隧道。
并列行动分别核对
-/
def check_0bd80b8b2bd0_4 : Rule :=
  ⟨"长江桥梁隧道的建设和管理应当", "遵循统筹规划、安全第一、保障通行、保护环境、建设管理养护并重的原则", "", "推广运用大数据、物联网等智能科技手段管理长江桥梁隧道", .must⟩
theorem rule_0bd80b8b2bd0_4 (e : Evidence) :
    review check_0bd80b8b2bd0_4 e = .met ↔ complete check_0bd80b8b2bd0_4 e :=
  met_iff check_0bd80b8b2bd0_4 e
example : tests check_0bd80b8b2bd0_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
原文节选
第四条（节选）　开展预防职务犯罪工作，应当遵守法律、法规，维护国家机关、人民团体、企业事业单位的正常工作、生产、经营秩序。
并列行动分别核对
-/
def check_05ec6cf29c2d_4 : Rule :=
  ⟨"开展预防职务犯罪工作，应当", "遵守法律、法规", "", "维护国家机关、人民团体、企业事业单位的正常工作、生产、经营秩序", .must⟩
theorem rule_05ec6cf29c2d_4 (e : Evidence) :
    review check_05ec6cf29c2d_4 e = .met ↔ complete check_05ec6cf29c2d_4 e :=
  met_iff check_05ec6cf29c2d_4 e
example : tests check_05ec6cf29c2d_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
原文节选
第五条（节选）　预防职务犯罪应当以有效防范国家工作人员特别是担任领导职务人员的职务犯罪为重点，同时积极引导、支持、帮助非国有公司、非国有控股公司、非国有企业事业单位、社会团体防止非国家工作人员贿赂、职务侵占及挪用资金等犯罪的发生。
同案两步履行核对
-/
def check_05ec6cf29c2d_5 : Rule :=
  ⟨"预防职务犯罪应当", "以有效防范国家工作人员特别是担任领导职务人员的职务犯罪为重点", "同时", "积极引导、支持、帮助非国有公司、非国有控股公司、非国有企业事业单位、社会团体防止非国家工作人员贿赂、职务侵占及挪用资金等犯罪的发生", .must⟩
theorem rule_05ec6cf29c2d_5 (e : Evidence) :
    review check_05ec6cf29c2d_5 e = .met ↔ complete check_05ec6cf29c2d_5 e :=
  met_iff check_05ec6cf29c2d_5 e
example : tests check_05ec6cf29c2d_5 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
