import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第四十七条（节选）　试验区改革创新需要暂时调整或者停止适用地方性法规或者政府规章的，可以向制定机关提出建议，
向字限定与同案行为核对
-/
def check_7fc69fc23cde_47 : Rule :=
  ⟨"试验区改革创新需要暂时调整或者停止适用地方性法规或者政府规章的，", true, .toward, "制定机关", "提出", "建议"⟩
theorem rule_7fc69fc23cde_47 (e : Evidence) :
    review check_7fc69fc23cde_47 e = .matched ↔ confirmed check_7fc69fc23cde_47 e :=
  matched_iff check_7fc69fc23cde_47 e
example : tests check_7fc69fc23cde_47 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第十七条（节选）　现居住地政府应当将流入人口纳入本地经费投入的总人口基数计算。
将字限定与同案行为核对
-/
def check_eb2e8e50a99c_17 : Rule :=
  ⟨"现居住地政府", false, .object, "流入人口", "纳入", "本地经费投入的总人口基数计算"⟩
theorem rule_eb2e8e50a99c_17 (e : Evidence) :
    review check_eb2e8e50a99c_17 e = .matched ↔ confirmed check_eb2e8e50a99c_17 e :=
  matched_iff check_eb2e8e50a99c_17 e
example : tests check_eb2e8e50a99c_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第二十条（节选）　当事人可以向人民调解委员会申请调解，
向字限定与同案行为核对
-/
def check_1ea037ef26d3_20 : Rule :=
  ⟨"当事人", true, .toward, "人民调解委员会", "申请", "调解"⟩
theorem rule_1ea037ef26d3_20 (e : Evidence) :
    review check_1ea037ef26d3_20 e = .matched ↔ confirmed check_1ea037ef26d3_20 e :=
  matched_iff check_1ea037ef26d3_20 e
example : tests check_1ea037ef26d3_20 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文节选
第七条（节选）　外商投资企业应当为本企业工会提供必要的活动条件。
为字限定与同案行为核对
-/
def check_1c670f310d5c_7 : Rule :=
  ⟨"外商投资企业", false, .forParty, "本企业工会", "提供", "必要的活动条件"⟩
theorem rule_1c670f310d5c_7 (e : Evidence) :
    review check_1c670f310d5c_7 e = .matched ↔ confirmed check_1c670f310d5c_7 e :=
  matched_iff check_1c670f310d5c_7 e
example : tests check_1c670f310d5c_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第十一条（节选）　执委会可以对协议的签署及其内容提出建议。
对字限定与同案行为核对
-/
def check_49cd1e9671ef_11 : Rule :=
  ⟨"执委会", true, .regarding, "协议的签署及其内容", "提出", "建议"⟩
theorem rule_49cd1e9671ef_11 (e : Evidence) :
    review check_49cd1e9671ef_11 e = .matched ↔ confirmed check_49cd1e9671ef_11 e :=
  matched_iff check_49cd1e9671ef_11 e
example : tests check_49cd1e9671ef_11 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第十二条（节选）　本省有关行政机关可以与上海市、浙江省有关行政机关建立区域合作机制，
与字限定与同案行为核对
-/
def check_49cd1e9671ef_12 : Rule :=
  ⟨"本省有关行政机关", true, .withParty, "上海市、浙江省有关行政机关", "建立", "区域合作机制"⟩
theorem rule_49cd1e9671ef_12 (e : Evidence) :
    review check_49cd1e9671ef_12 e = .matched ↔ confirmed check_49cd1e9671ef_12 e :=
  matched_iff check_49cd1e9671ef_12 e
example : tests check_49cd1e9671ef_12 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第三条（节选）　公共图书馆是社会主义公共文化服务体系的重要组成部分，应当将推动、引导、服务全民阅读作为重要任务，
将字限定与同案行为核对
-/
def check_4e288de2f90d_3 : Rule :=
  ⟨"公共图书馆是社会主义公共文化服务体系的重要组成部分，", false, .object, "推动、引导、服务全民阅读", "作为", "重要任务"⟩
theorem rule_4e288de2f90d_3 (e : Evidence) :
    review check_4e288de2f90d_3 e = .matched ↔ confirmed check_4e288de2f90d_3 e :=
  matched_iff check_4e288de2f90d_3 e
example : tests check_4e288de2f90d_3 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第六十四条（节选）　常务委员会对报请批准的地方性法规，应当对其合法性进行审查，
对字限定与同案行为核对
-/
def check_b6c8d2f959a6_64 : Rule :=
  ⟨"常务委员会对报请批准的地方性法规，", false, .regarding, "其合法性", "进行", "审查"⟩
theorem rule_b6c8d2f959a6_64 (e : Evidence) :
    review check_b6c8d2f959a6_64 e = .matched ↔ confirmed check_b6c8d2f959a6_64 e :=
  matched_iff check_b6c8d2f959a6_64 e
example : tests check_b6c8d2f959a6_64 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第二十三条（节选）　鉴定机构应当对鉴定材料进行检查，
对字限定与同案行为核对
-/
def check_8fa0cd95c18d_23 : Rule :=
  ⟨"鉴定机构", false, .regarding, "鉴定材料", "进行", "检查"⟩
theorem rule_8fa0cd95c18d_23 (e : Evidence) :
    review check_8fa0cd95c18d_23 e = .matched ↔ confirmed check_8fa0cd95c18d_23 e :=
  matched_iff check_8fa0cd95c18d_23 e
example : tests check_8fa0cd95c18d_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第十二条（节选）　人民代表大会换届后，新的一届人民政府的省长、市长、县长、区长，应当在两个月内提请本级人大常委会任命人民政府秘书长和政府组成部门的厅长、局长、主任。
在字限定与同案行为核对
-/
def check_b945cfbd49e3_12 : Rule :=
  ⟨"人民代表大会换届后，新的一届人民政府的省长、市长、县长、区长，", false, .setting, "两个月内", "提请", "本级人大常委会任命人民政府秘书长和政府组成部门的厅长、局长、主任"⟩
theorem rule_b945cfbd49e3_12 (e : Evidence) :
    review check_b945cfbd49e3_12 e = .matched ↔ confirmed check_b945cfbd49e3_12 e :=
  matched_iff check_b945cfbd49e3_12 e
example : tests check_b945cfbd49e3_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第二十七条（节选）　地方金融监督管理部门根据履行职责的需要，可以与地方金融组织法定代表人、实际控制人、控股股东、主要股东、董事、监事、高级管理人员等进行监督管理谈话，
与字限定与同案行为核对
-/
def check_76758f2bcbd7_27 : Rule :=
  ⟨"地方金融监督管理部门根据履行职责的需要，", true, .withParty, "地方金融组织法定代表人、实际控制人、控股股东、主要股东、董事、监事、高级管理人员等", "进行", "监督管理谈话"⟩
theorem rule_76758f2bcbd7_27 (e : Evidence) :
    review check_76758f2bcbd7_27 e = .matched ↔ confirmed check_76758f2bcbd7_27 e :=
  matched_iff check_76758f2bcbd7_27 e
example : tests check_76758f2bcbd7_27 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第二十五条（节选）　抵押已出租的房屋时，抵押人应当将房屋出租的事实告知抵押权人，
将字限定与同案行为核对
-/
def check_6f9de4c4238f_25 : Rule :=
  ⟨"抵押已出租的房屋时，抵押人", false, .object, "房屋出租的事实", "告知", "抵押权人"⟩
theorem rule_6f9de4c4238f_25 (e : Evidence) :
    review check_6f9de4c4238f_25 e = .matched ↔ confirmed check_6f9de4c4238f_25 e :=
  matched_iff check_6f9de4c4238f_25 e
example : tests check_6f9de4c4238f_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第二十九条（节选）　县级以上地方人民政府每年应当对评定为烈士的见义勇为人员的遗属等进行慰问。
对字限定与同案行为核对
-/
def check_2e4bcff4c1f2_29 : Rule :=
  ⟨"县级以上地方人民政府每年", false, .regarding, "评定为烈士的见义勇为人员的遗属等", "进行", "慰问"⟩
theorem rule_2e4bcff4c1f2_29 (e : Evidence) :
    review check_2e4bcff4c1f2_29 e = .matched ↔ confirmed check_2e4bcff4c1f2_29 e :=
  matched_iff check_2e4bcff4c1f2_29 e
example : tests check_2e4bcff4c1f2_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文节选
第十六条（节选）　劳动法律监督组织应当对用人单位遵守劳动法律法规的情况实施经常性监督，
对字限定与同案行为核对
-/
def check_9ceba6c05c3d_16 : Rule :=
  ⟨"劳动法律监督组织", false, .regarding, "用人单位遵守劳动法律法规的情况", "实施", "经常性监督"⟩
theorem rule_9ceba6c05c3d_16 (e : Evidence) :
    review check_9ceba6c05c3d_16 e = .matched ↔ confirmed check_9ceba6c05c3d_16 e :=
  matched_iff check_9ceba6c05c3d_16 e
example : tests check_9ceba6c05c3d_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第十六条（节选）　用人单位可以与银行签订代为支付工资协议，
与字限定与同案行为核对
-/
def check_3a48a7636af6_16 : Rule :=
  ⟨"用人单位", true, .withParty, "银行", "签订", "代为支付工资协议"⟩
theorem rule_3a48a7636af6_16 (e : Evidence) :
    review check_3a48a7636af6_16 e = .matched ↔ confirmed check_3a48a7636af6_16 e :=
  matched_iff check_3a48a7636af6_16 e
example : tests check_3a48a7636af6_16 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文节选
第三十一条（节选）　行政执法部门在收缴罚没款和没收物品时，应当向当事人出具省财政部门统一制发的罚没收据，
向字限定与同案行为核对
-/
def check_afb0a8326d07_31 : Rule :=
  ⟨"行政执法部门在收缴罚没款和没收物品时，", false, .toward, "当事人", "出具", "省财政部门统一制发的罚没收据"⟩
theorem rule_afb0a8326d07_31 (e : Evidence) :
    review check_afb0a8326d07_31 e = .matched ↔ confirmed check_afb0a8326d07_31 e :=
  matched_iff check_afb0a8326d07_31 e
example : tests check_afb0a8326d07_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第八条（节选）　省人民政府、有关部门应当与长三角等区域其他省市建立数据跨区域协同发展机制，
与字限定与同案行为核对
-/
def check_6b8312be9606_8 : Rule :=
  ⟨"省人民政府、有关部门", false, .withParty, "长三角等区域其他省市", "建立", "数据跨区域协同发展机制"⟩
theorem rule_6b8312be9606_8 (e : Evidence) :
    review check_6b8312be9606_8 e = .matched ↔ confirmed check_6b8312be9606_8 e :=
  matched_iff check_6b8312be9606_8 e
example : tests check_6b8312be9606_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第五十三条（节选）　省教育行政部门应当对全省专门学校的设置作出规划。
对字限定与同案行为核对
-/
def check_46d6ebc11c89_53 : Rule :=
  ⟨"省教育行政部门", false, .regarding, "全省专门学校的设置", "作出", "规划"⟩
theorem rule_46d6ebc11c89_53 (e : Evidence) :
    review check_46d6ebc11c89_53 e = .matched ↔ confirmed check_46d6ebc11c89_53 e :=
  matched_iff check_46d6ebc11c89_53 e
example : tests check_46d6ebc11c89_53 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第四十条（节选）　生态环境主管部门应当对机动车排放检验设备的配套软件是否符合标准、规范进行监督检查。
对字限定与同案行为核对
-/
def check_8efdf5b0b9d4_40 : Rule :=
  ⟨"生态环境主管部门", false, .regarding, "机动车排放检验设备的配套软件是否符合标准、规范", "进行", "监督检查"⟩
theorem rule_8efdf5b0b9d4_40 (e : Evidence) :
    review check_8efdf5b0b9d4_40 e = .matched ↔ confirmed check_8efdf5b0b9d4_40 e :=
  matched_iff check_8efdf5b0b9d4_40 e
example : tests check_8efdf5b0b9d4_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文节选
第二十二条（节选）　已经实施的建设项目对气候资源造成了重大不利影响的，气象主管机构应当向项目所在地县级以上地方人民政府提出建议，
向字限定与同案行为核对
-/
def check_e79c9ce463b2_22 : Rule :=
  ⟨"已经实施的建设项目对气候资源造成了重大不利影响的，气象主管机构", false, .toward, "项目所在地县级以上地方人民政府", "提出", "建议"⟩
theorem rule_e79c9ce463b2_22 (e : Evidence) :
    review check_e79c9ce463b2_22 e = .matched ↔ confirmed check_e79c9ce463b2_22 e :=
  matched_iff check_e79c9ce463b2_22 e
example : tests check_e79c9ce463b2_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第十九条（节选）　生态环境主管部门和有关部门应当对入河排污口组织开展监测和监督管理。
对字限定与同案行为核对
-/
def check_68c7c935e7ba_19 : Rule :=
  ⟨"生态环境主管部门和有关部门", false, .regarding, "入河排污口", "组织开展", "监测和监督管理"⟩
theorem rule_68c7c935e7ba_19 (e : Evidence) :
    review check_68c7c935e7ba_19 e = .matched ↔ confirmed check_68c7c935e7ba_19 e :=
  matched_iff check_68c7c935e7ba_19 e
example : tests check_68c7c935e7ba_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第二十九条（节选）　商业特许经营的特许人应当与被特许人订立书面合同，
与字限定与同案行为核对
-/
def check_5105daa0642a_29 : Rule :=
  ⟨"商业特许经营的特许人", false, .withParty, "被特许人", "订立", "书面合同"⟩
theorem rule_5105daa0642a_29 (e : Evidence) :
    review check_5105daa0642a_29 e = .matched ↔ confirmed check_5105daa0642a_29 e :=
  matched_iff check_5105daa0642a_29 e
example : tests check_5105daa0642a_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第三十一条（节选）　建设单位应当与选聘的物业服务企业签订书面的前期物业服务合同。
与字限定与同案行为核对
-/
def check_4ba1afce5484_31 : Rule :=
  ⟨"建设单位", false, .withParty, "选聘的物业服务企业", "签订", "书面的前期物业服务合同"⟩
theorem rule_4ba1afce5484_31 (e : Evidence) :
    review check_4ba1afce5484_31 e = .matched ↔ confirmed check_4ba1afce5484_31 e :=
  matched_iff check_4ba1afce5484_31 e
example : tests check_4ba1afce5484_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第三十八条（节选）　前期物业服务企业应当向业主提供物业服务手册，
向字限定与同案行为核对
-/
def check_4ba1afce5484_38 : Rule :=
  ⟨"前期物业服务企业", false, .toward, "业主", "提供", "物业服务手册"⟩
theorem rule_4ba1afce5484_38 (e : Evidence) :
    review check_4ba1afce5484_38 e = .matched ↔ confirmed check_4ba1afce5484_38 e :=
  matched_iff check_4ba1afce5484_38 e
example : tests check_4ba1afce5484_38 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江苏省生产经营单位安全风险管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e69170190729eeef53bcc
原文节选
第十九条（节选）　商业综合体、商品交易市场等场所内的生产经营单位应当对其承租部分的安全风险辨识、评估、管控负责，
对字限定与同案行为核对
-/
def check_b926d136596c_19 : Rule :=
  ⟨"商业综合体、商品交易市场等场所内的生产经营单位", false, .regarding, "其承租部分的安全风险辨识、评估、管控", "负责", ""⟩
theorem rule_b926d136596c_19 (e : Evidence) :
    review check_b926d136596c_19 e = .matched ↔ confirmed check_b926d136596c_19 e :=
  matched_iff check_b926d136596c_19 e
example : tests check_b926d136596c_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江苏省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
原文节选
第二十条（节选）　工会、共产主义青年团、妇女联合会等群众团体应当对其成员和联系的群众加强思想政治工作和法制教育；
对字限定与同案行为核对
-/
def check_04dab6aed38c_20 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会等群众团体", false, .regarding, "其成员和联系的群众", "加强", "思想政治工作和法制教育"⟩
theorem rule_04dab6aed38c_20 (e : Evidence) :
    review check_04dab6aed38c_20 e = .matched ↔ confirmed check_04dab6aed38c_20 e :=
  matched_iff check_04dab6aed38c_20 e
example : tests check_04dab6aed38c_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第十七条（节选）　粮食经营主体应当对所经营粮食的质量负责，
对字限定与同案行为核对
-/
def check_41ab8e815aa6_17 : Rule :=
  ⟨"粮食经营主体", false, .regarding, "所经营粮食的质量", "负责", ""⟩
theorem rule_41ab8e815aa6_17 (e : Evidence) :
    review check_41ab8e815aa6_17 e = .matched ↔ confirmed check_41ab8e815aa6_17 e :=
  matched_iff check_41ab8e815aa6_17 e
example : tests check_41ab8e815aa6_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第八条（节选）　青少年组织、家庭、学校、幼儿园应当对青少年和儿童进行敬老、养老、助老的道德教育及维护老年人合法权益的法制教育。
对字限定与同案行为核对
-/
def check_a0eebf2a4b94_8 : Rule :=
  ⟨"青少年组织、家庭、学校、幼儿园", false, .regarding, "青少年和儿童", "进行", "敬老、养老、助老的道德教育及维护老年人合法权益的法制教育"⟩
theorem rule_a0eebf2a4b94_8 (e : Evidence) :
    review check_a0eebf2a4b94_8 e = .matched ↔ confirmed check_a0eebf2a4b94_8 e :=
  matched_iff check_a0eebf2a4b94_8 e
example : tests check_a0eebf2a4b94_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第五十六条（节选）　也可以将行政文书留在受送达人的住所，
将字限定与同案行为核对
-/
def check_9058c6e11002_56 : Rule :=
  ⟨"也", true, .object, "行政文书留在受", "送达", "人的住所"⟩
theorem rule_9058c6e11002_56 (e : Evidence) :
    review check_9058c6e11002_56 e = .matched ↔ confirmed check_9058c6e11002_56 e :=
  matched_iff check_9058c6e11002_56 e
example : tests check_9058c6e11002_56 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第五十二条（节选）　海事管理机构和省交通运输、生态环境、住房城乡建设等部门应当与本省长江水域相邻省（市）相关部门建立沟通协作机制，
与字限定与同案行为核对
-/
def check_f7c43b52ef60_52 : Rule :=
  ⟨"海事管理机构和省交通运输、生态环境、住房城乡建设等部门", false, .withParty, "本省长江水域相邻省（市）相关部门", "建立", "沟通协作机制"⟩
theorem rule_f7c43b52ef60_52 (e : Evidence) :
    review check_f7c43b52ef60_52 e = .matched ↔ confirmed check_f7c43b52ef60_52 e :=
  matched_iff check_f7c43b52ef60_52 e
example : tests check_f7c43b52ef60_52 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第三十七条（节选）　省财政应当在预算中安排资金用于本省遭受特大洪涝灾害地区的抗洪抢险和流域性、重点水毁工程及防汛、水文测报设施的修复。
在字限定与同案行为核对
-/
def check_3744af96fb70_37 : Rule :=
  ⟨"省财政", false, .setting, "预算中", "安排", "资金用于本省遭受特大洪涝灾害地区的抗洪抢险和流域性、重点水毁工程及防汛、水文测报设施的修复"⟩
theorem rule_3744af96fb70_37 (e : Evidence) :
    review check_3744af96fb70_37 e = .matched ↔ confirmed check_3744af96fb70_37 e :=
  matched_iff check_3744af96fb70_37 e
example : tests check_3744af96fb70_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第十六条（节选）　学校、父母或者其他监护人应当对未成年人加强网络素养方面的教育，
对字限定与同案行为核对
-/
def check_e484e80ff537_16 : Rule :=
  ⟨"学校、父母或者其他监护人", false, .regarding, "未成年人", "加强", "网络素养方面的教育"⟩
theorem rule_e484e80ff537_16 (e : Evidence) :
    review check_e484e80ff537_16 e = .matched ↔ confirmed check_e484e80ff537_16 e :=
  matched_iff check_e484e80ff537_16 e
example : tests check_e484e80ff537_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文节选
第十五条（节选）　在风景名胜区内的建设项目（包括扩建、翻建各种建筑物），其布局、高度、体量、造型、色彩等应当与周围景观和环境相协调。
与字限定与同案行为核对
-/
def check_2f536304f663_15 : Rule :=
  ⟨"在风景名胜区内的建设项目（包括扩建、翻建各种建筑物），其布局、高度、体量、造型、色彩等", false, .withParty, "周围景观和环境", "相协调", ""⟩
theorem rule_2f536304f663_15 (e : Evidence) :
    review check_2f536304f663_15 e = .matched ↔ confirmed check_2f536304f663_15 e :=
  matched_iff check_2f536304f663_15 e
example : tests check_2f536304f663_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第四十五条（节选）　省有关部门应当对联网收费和使用的统一收费票据加强管理和监督。
对字限定与同案行为核对
-/
def check_c88e4faede7c_45 : Rule :=
  ⟨"省有关部门", false, .regarding, "联网收费和使用的统一收费票据", "加强", "管理和监督"⟩
theorem rule_c88e4faede7c_45 (e : Evidence) :
    review check_c88e4faede7c_45 e = .matched ↔ confirmed check_c88e4faede7c_45 e :=
  matched_iff check_c88e4faede7c_45 e
example : tests check_c88e4faede7c_45 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第三十七条（节选）　示范区所在地县级以上地方人民政府有关部门应当为非公有制经济组织和社会组织人才申报参加职称评审提供便利。
为字限定与同案行为核对
-/
def check_b469cd6bb122_37 : Rule :=
  ⟨"示范区所在地县级以上地方人民政府有关部门", false, .forParty, "非公有制经济组织和社会组织人才申报参加职称评审", "提供", "便利"⟩
theorem rule_b469cd6bb122_37 (e : Evidence) :
    review check_b469cd6bb122_37 e = .matched ↔ confirmed check_b469cd6bb122_37 e :=
  matched_iff check_b469cd6bb122_37 e
example : tests check_b469cd6bb122_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
