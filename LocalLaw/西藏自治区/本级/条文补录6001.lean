import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《西藏自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139d8e99e1fce
原文节选
第十五条（节选）　常委会组成人员在对外交往活动中，应当遵守外事纪律，维护国家尊严和利益。
并列行动分别核对
-/
def check_ab20a864266f_15 : Rule :=
  ⟨"常委会组成人员在对外交往活动中，应当", "遵守外事纪律", "", "维护国家尊严和利益", .must⟩
theorem rule_ab20a864266f_15 (e : Evidence) :
    review check_ab20a864266f_15 e = .met ↔ complete check_ab20a864266f_15 e :=
  met_iff check_ab20a864266f_15 e
example : tests check_ab20a864266f_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa8b813b5a
原文节选
第十三条（节选）　自治区人民代表大会常务委员会依法作出的关于重大事项的决议、决定，有关国家机关应当执行，并在决议、决定规定的时间内或者决议、决定生效后六个月内向自治区人民代表大会常务委员会报告执行情况。
同案两步履行核对
-/
def check_b64dcdc4c1c4_13 : Rule :=
  ⟨"自治区人民代表大会常务委员会依法作出的关于重大事项的决议、决定，有关国家机关应当", "执行", "并", "在决议、决定规定的时间内或者决议、决定生效后六个月内向自治区人民代表大会常务委员会报告执行情况", .must⟩
theorem rule_b64dcdc4c1c4_13 (e : Evidence) :
    review check_b64dcdc4c1c4_13 e = .met ↔ complete check_b64dcdc4c1c4_13 e :=
  met_iff check_b64dcdc4c1c4_13 e
example : tests check_b64dcdc4c1c4_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第十三条（节选）　常务委员会举行会议前，自治区人民代表大会有关专门委员会、常务委员会有关工作机构和常务委员会组成人员，应当围绕议题开展调查研究，并邀请自治区人民代表大会代表参加。
同案两步履行核对
-/
def check_fa0928595963_13 : Rule :=
  ⟨"常务委员会举行会议前，自治区人民代表大会有关专门委员会、常务委员会有关工作机构和常务委员会组成人员，应当", "围绕议题开展调查研究", "并", "邀请自治区人民代表大会代表参加", .must⟩
theorem rule_fa0928595963_13 (e : Evidence) :
    review check_fa0928595963_13 e = .met ↔ complete check_fa0928595963_13 e :=
  met_iff check_fa0928595963_13 e
example : tests check_fa0928595963_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第三十四条（节选）　专家提供咨询意见应当签名，并存入鉴定档案。
同案两步履行核对
-/
def check_81acc089d611_34 : Rule :=
  ⟨"专家提供咨询意见应当", "签名", "并", "存入鉴定档案", .must⟩
theorem rule_81acc089d611_34 (e : Evidence) :
    review check_81acc089d611_34 e = .met ↔ complete check_81acc089d611_34 e :=
  met_iff check_81acc089d611_34 e
example : tests check_81acc089d611_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第十一条（节选）　产生、收集、贮存、运输、利用、处置固体废物的单位和其他生产经营者，应当采取防扬散、防流失、防渗漏或者其他防止污染环境的措施，不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧固体废物。
同案履行及禁止核对
-/
def check_8ec04bb8721f_11 : Rule :=
  ⟨"产生、收集、贮存、运输、利用、处置固体废物的单位和其他生产经营者，应当", "采取防扬散、防流失、防渗漏或者其他防止污染环境的措施", "不得", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧固体废物", .mustNot⟩
theorem rule_8ec04bb8721f_11 (e : Evidence) :
    review check_8ec04bb8721f_11 e = .met ↔ complete check_8ec04bb8721f_11 e :=
  met_iff check_8ec04bb8721f_11 e
example : tests check_8ec04bb8721f_11 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第三十条（节选）　运输单位应当采取密闭或者其他措施防止物料遗撒造成扬尘污染，并按规定运输至指定地点。
同案两步履行核对
-/
def check_8ec04bb8721f_30 : Rule :=
  ⟨"运输单位应当", "采取密闭或者其他措施防止物料遗撒造成扬尘污染", "并", "按规定运输至指定地点", .must⟩
theorem rule_8ec04bb8721f_30 (e : Evidence) :
    review check_8ec04bb8721f_30 e = .met ↔ complete check_8ec04bb8721f_30 e :=
  met_iff check_8ec04bb8721f_30 e
example : tests check_8ec04bb8721f_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第二十五条（节选）　宗教活动场所陈列物应当符合教义教规，不得出现危害国家安全、破坏祖国统一和民族团结、损害社会公共利益的内容。
同案履行及禁止核对
-/
def check_72b689561d53_25 : Rule :=
  ⟨"宗教活动场所陈列物应当", "符合教义教规", "不得", "出现危害国家安全、破坏祖国统一和民族团结、损害社会公共利益的内容", .mustNot⟩
theorem rule_72b689561d53_25 (e : Evidence) :
    review check_72b689561d53_25 e = .met ↔ complete check_72b689561d53_25 e :=
  met_iff check_72b689561d53_25 e
example : tests check_72b689561d53_25 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第三十七条（节选）　自治区内经批准开展活佛转世工作的宗教活动场所，所在地宗教团体或者宗教教职人员赴自治区外开展活佛转世灵童寻访，应当持有自治区宗教事务部门的相关手续，并报寻访地宗教事务部门备案。
同案两步履行核对
-/
def check_72b689561d53_37 : Rule :=
  ⟨"自治区内经批准开展活佛转世工作的宗教活动场所，所在地宗教团体或者宗教教职人员赴自治区外开展活佛转世灵童寻访，应当", "持有自治区宗教事务部门的相关手续", "并", "报寻访地宗教事务部门备案", .must⟩
theorem rule_72b689561d53_37 (e : Evidence) :
    review check_72b689561d53_37 e = .met ↔ complete check_72b689561d53_37 e :=
  met_iff check_72b689561d53_37 e
example : tests check_72b689561d53_37 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第五条（节选）　一切组织和个人都应当尊重代表的权利，支持代表依法执行代表职务。
并列行动分别核对
-/
def check_0dd80e945d31_5 : Rule :=
  ⟨"一切组织和个人都应当", "尊重代表的权利", "", "支持代表依法执行代表职务", .must⟩
theorem rule_0dd80e945d31_5 (e : Evidence) :
    review check_0dd80e945d31_5 e = .met ↔ complete check_0dd80e945d31_5 e :=
  met_iff check_0dd80e945d31_5 e
example : tests check_0dd80e945d31_5 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第三十条（节选）　国家机关各部门在履行职责过程中，对于获取的涉及国家安全的有关信息应当及时上报，不得迟报、漏报、瞒报和谎报。
同案履行及禁止核对
-/
def check_c64de994d8bc_30 : Rule :=
  ⟨"国家机关各部门在履行职责过程中，对于获取的涉及国家安全的有关信息应当", "及时上报", "不得", "迟报、漏报、瞒报和谎报", .mustNot⟩
theorem rule_c64de994d8bc_30 (e : Evidence) :
    review check_c64de994d8bc_30 e = .met ↔ complete check_c64de994d8bc_30 e :=
  met_iff check_c64de994d8bc_30 e
example : tests check_c64de994d8bc_30 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第九条（节选）　各级人民代表大会的代表中，应当有适当数量的妇女代表，并逐步提高比例。
同案两步履行核对
-/
def check_c06d4353a3e2_9 : Rule :=
  ⟨"各级人民代表大会的代表中，应当", "有适当数量的妇女代表", "并", "逐步提高比例", .must⟩
theorem rule_c06d4353a3e2_9 (e : Evidence) :
    review check_c06d4353a3e2_9 e = .met ↔ complete check_c06d4353a3e2_9 e :=
  met_iff check_c06d4353a3e2_9 e
example : tests check_c06d4353a3e2_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第二十二条（节选）　用人单位与女性劳动者签订的劳动（聘用）合同或者服务协议，应当有女职工劳动保护事项，不得有限制女职工结婚、生育的内容。
同案履行及禁止核对
-/
def check_c06d4353a3e2_22 : Rule :=
  ⟨"用人单位与女性劳动者签订的劳动（聘用）合同或者服务协议，应当", "有女职工劳动保护事项", "不得", "有限制女职工结婚、生育的内容", .mustNot⟩
theorem rule_c06d4353a3e2_22 (e : Evidence) :
    review check_c06d4353a3e2_22 e = .met ↔ complete check_c06d4353a3e2_22 e :=
  met_iff check_c06d4353a3e2_22 e
example : tests check_c06d4353a3e2_22 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第二十八条（节选）　重点建设项目的建设单位（法人）应当收集建设项目在立项、审批、勘察、设计、环评、招投标、施工、监理、重大设计变更、稽查及竣工验收、审计全过程所形成的文件材料，并进行归档。
同案两步履行核对
-/
def check_2baa97a9bbce_28 : Rule :=
  ⟨"重点建设项目的建设单位（法人）应当", "收集建设项目在立项、审批、勘察、设计、环评、招投标、施工、监理、重大设计变更、稽查及竣工验收、审计全过程所形成的文件材料", "并", "进行归档", .must⟩
theorem rule_2baa97a9bbce_28 (e : Evidence) :
    review check_2baa97a9bbce_28 e = .met ↔ complete check_2baa97a9bbce_28 e :=
  met_iff check_2baa97a9bbce_28 e
example : tests check_2baa97a9bbce_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第四十三条（节选）　各级各类档案馆应当尊重寄存者、捐赠者的意愿，不得违背其意愿向社会开放或者提供利用。
同案履行及禁止核对
-/
def check_2baa97a9bbce_43 : Rule :=
  ⟨"各级各类档案馆应当", "尊重寄存者、捐赠者的意愿", "不得", "违背其意愿向社会开放或者提供利用", .mustNot⟩
theorem rule_2baa97a9bbce_43 (e : Evidence) :
    review check_2baa97a9bbce_43 e = .met ↔ complete check_2baa97a9bbce_43 e :=
  met_iff check_2baa97a9bbce_43 e
example : tests check_2baa97a9bbce_43 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第二十四条（节选）　司法机关和有关部门对侵害老年人合法权益的行为应当依法及时查处，不得推诿、拖延。
同案履行及禁止核对
-/
def check_d526e8aaf9ea_24 : Rule :=
  ⟨"司法机关和有关部门对侵害老年人合法权益的行为应当", "依法及时查处", "不得", "推诿、拖延", .mustNot⟩
theorem rule_d526e8aaf9ea_24 (e : Evidence) :
    review check_d526e8aaf9ea_24 e = .met ↔ complete check_d526e8aaf9ea_24 e :=
  met_iff check_d526e8aaf9ea_24 e
example : tests check_d526e8aaf9ea_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef48802f1f
原文节选
第十九条（节选）　职业学校、职业培训机构向学生收取费用，必须按照国家和自治区的有关规定执行，不得擅自或者超标准收取费用。
同案履行及禁止核对
-/
def check_35d7427320a8_19 : Rule :=
  ⟨"职业学校、职业培训机构向学生收取费用，必须", "按照国家和自治区的有关规定执行", "不得", "擅自或者超标准收取费用", .mustNot⟩
theorem rule_35d7427320a8_19 (e : Evidence) :
    review check_35d7427320a8_19 e = .met ↔ complete check_35d7427320a8_19 e :=
  met_iff check_35d7427320a8_19 e
example : tests check_35d7427320a8_19 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第二十五条（节选）　在主讯期，防汛抢险救灾车辆和防汛抗洪指挥车辆应当优先通行，并免缴过路(桥)费。
同案两步履行核对
-/
def check_ccf0a55f88fc_25 : Rule :=
  ⟨"在主讯期，防汛抢险救灾车辆和防汛抗洪指挥车辆应当", "优先通行", "并", "免缴过路(桥)费", .must⟩
theorem rule_ccf0a55f88fc_25 (e : Evidence) :
    review check_ccf0a55f88fc_25 e = .met ↔ complete check_ccf0a55f88fc_25 e :=
  met_iff check_ccf0a55f88fc_25 e
example : tests check_ccf0a55f88fc_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第二十八条（节选）　收到书面报告的负责管理地震工作的部门或者机构，应当及时登记，并出具接收凭证。
同案两步履行核对
-/
def check_c8a4fd7ea7a5_28 : Rule :=
  ⟨"收到书面报告的负责管理地震工作的部门或者机构，应当", "及时登记", "并", "出具接收凭证", .must⟩
theorem rule_c8a4fd7ea7a5_28 (e : Evidence) :
    review check_c8a4fd7ea7a5_28 e = .met ↔ complete check_c8a4fd7ea7a5_28 e :=
  met_iff check_c8a4fd7ea7a5_28 e
example : tests check_c8a4fd7ea7a5_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第十九条（节选）　从事文化经营活动的单位或者个人应当为营业性演出场所、歌舞娱乐场所、互联网上网服务营业场所配备消防安全设施、器材，并保障其正常使用。
同案两步履行核对
-/
def check_b62d991f8e76_19 : Rule :=
  ⟨"从事文化经营活动的单位或者个人应当", "为营业性演出场所、歌舞娱乐场所、互联网上网服务营业场所配备消防安全设施、器材", "并", "保障其正常使用", .must⟩
theorem rule_b62d991f8e76_19 (e : Evidence) :
    review check_b62d991f8e76_19 e = .met ↔ complete check_b62d991f8e76_19 e :=
  met_iff check_b62d991f8e76_19 e
example : tests check_b62d991f8e76_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第四十一条（节选）　任何单位和个人从事气候资源开发利用活动，应当接受县级以上气象主管机构的监督管理，不得拒绝或者阻碍气象主管机构依法履行职责。
同案履行及禁止核对
-/
def check_94a51d5fa0e1_41 : Rule :=
  ⟨"任何单位和个人从事气候资源开发利用活动，应当", "接受县级以上气象主管机构的监督管理", "不得", "拒绝或者阻碍气象主管机构依法履行职责", .mustNot⟩
theorem rule_94a51d5fa0e1_41 (e : Evidence) :
    review check_94a51d5fa0e1_41 e = .met ↔ complete check_94a51d5fa0e1_41 e :=
  met_iff check_94a51d5fa0e1_41 e
example : tests check_94a51d5fa0e1_41 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第十六条（节选）　各级气象主管机构及其所属的气象台站应当推广和使用先进的气象科学技术，并根据需要制作和发布城市环境气象预报、火险气象等级预报和大气污染潜势预报等专业气象预报。
同案两步履行核对
-/
def check_dab0a617fa17_16 : Rule :=
  ⟨"各级气象主管机构及其所属的气象台站应当", "推广和使用先进的气象科学技术", "并", "根据需要制作和发布城市环境气象预报、火险气象等级预报和大气污染潜势预报等专业气象预报", .must⟩
theorem rule_dab0a617fa17_16 (e : Evidence) :
    review check_dab0a617fa17_16 e = .met ↔ complete check_dab0a617fa17_16 e :=
  met_iff check_dab0a617fa17_16 e
example : tests check_dab0a617fa17_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第十条（节选）　居住地户籍人口和流动人口应当尊重对方的风俗习惯和宗教信仰，自觉维护国家统一和民族团结。
并列行动分别核对
-/
def check_485bb695aa8b_10 : Rule :=
  ⟨"居住地户籍人口和流动人口应当", "尊重对方的风俗习惯和宗教信仰", "", "自觉维护国家统一和民族团结", .must⟩
theorem rule_485bb695aa8b_10 (e : Evidence) :
    review check_485bb695aa8b_10 e = .met ↔ complete check_485bb695aa8b_10 e :=
  met_iff check_485bb695aa8b_10 e
example : tests check_485bb695aa8b_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文节选
第十一条（节选）　在价格认定过程中，需要对涉案财物进行真伪鉴定或者技术、质量检测的，价格认定提出机关应当委托有关检测机构进行鉴定、检测，并向价格主管部门的价格认定机构出具鉴定、检测报告。
同案两步履行核对
-/
def check_d7f4c34d8333_11 : Rule :=
  ⟨"在价格认定过程中，需要对涉案财物进行真伪鉴定或者技术、质量检测的，价格认定提出机关应当", "委托有关检测机构进行鉴定、检测", "并", "向价格主管部门的价格认定机构出具鉴定、检测报告", .must⟩
theorem rule_d7f4c34d8333_11 (e : Evidence) :
    review check_d7f4c34d8333_11 e = .met ↔ complete check_d7f4c34d8333_11 e :=
  met_iff check_d7f4c34d8333_11 e
example : tests check_d7f4c34d8333_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第六条（节选）　行政执法监督人员依法行使职权，被监督机关及其工作人员应当予以配合，不得拒绝、阻挠。
同案履行及禁止核对
-/
def check_d6e4d08b4c84_6 : Rule :=
  ⟨"行政执法监督人员依法行使职权，被监督机关及其工作人员应当", "予以配合", "不得", "拒绝、阻挠", .mustNot⟩
theorem rule_d6e4d08b4c84_6 (e : Evidence) :
    review check_d6e4d08b4c84_6 e = .met ↔ complete check_d6e4d08b4c84_6 e :=
  met_iff check_d6e4d08b4c84_6 e
example : tests check_d6e4d08b4c84_6 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第十九条（节选）　遇有特殊情况无法供电的，应当按照规定提前通知通信设施产权人、使用人或者管理人，并在符合恢复供电条件后及时恢复供电。
同案两步履行核对
-/
def check_6c815ebee569_19 : Rule :=
  ⟨"遇有特殊情况无法供电的，应当", "按照规定提前通知通信设施产权人、使用人或者管理人", "并", "在符合恢复供电条件后及时恢复供电", .must⟩
theorem rule_6c815ebee569_19 (e : Evidence) :
    review check_6c815ebee569_19 e = .met ↔ complete check_6c815ebee569_19 e :=
  met_iff check_6c815ebee569_19 e
example : tests check_6c815ebee569_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第四十八条（节选）　机动车驾驶员培训机构的场地、设施设备、教学人员配备等应当符合机动车驾驶员培训经营的有关标准和要求，不得超出备案的经营范围开展培训服务。
同案履行及禁止核对
-/
def check_0ee86020247a_48 : Rule :=
  ⟨"机动车驾驶员培训机构的场地、设施设备、教学人员配备等应当", "符合机动车驾驶员培训经营的有关标准和要求", "不得", "超出备案的经营范围开展培训服务", .mustNot⟩
theorem rule_0ee86020247a_48 (e : Evidence) :
    review check_0ee86020247a_48 e = .met ↔ complete check_0ee86020247a_48 e :=
  met_iff check_0ee86020247a_48 e
example : tests check_0ee86020247a_48 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
