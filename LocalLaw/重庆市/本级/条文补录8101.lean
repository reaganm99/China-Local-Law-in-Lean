import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第二十六条（节选）　乡、民族乡、镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长，可以向本级人民代表大会提出辞职，
向字限定与同案行为核对
-/
def check_2469a33f4d6e_26 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长，", true, .toward, "本级人民代表大会", "提出", "辞职"⟩
theorem rule_2469a33f4d6e_26 (e : Evidence) :
    review check_2469a33f4d6e_26 e = .matched ↔ confirmed check_2469a33f4d6e_26 e :=
  matched_iff check_2469a33f4d6e_26 e
example : tests check_2469a33f4d6e_26 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第二十七条（节选）　主席团、市人大常委会、市人民代表大会各专门委员会、市人民政府、市监察委员会、市高级人民法院、市人民检察院或者代表十人以上联名，可以向市人民代表大会提出属于市人民代表大会职权范围内的议案。
向字限定与同案行为核对
-/
def check_d51fe30272d4_27 : Rule :=
  ⟨"主席团、市人大常委会、市人民代表大会各专门委员会、市人民政府、市监察委员会、市高级人民法院、市人民检察院或者代表十人以上联名，", true, .toward, "市人民代表大会", "提出", "属于市人民代表大会职权范围内的议案"⟩
theorem rule_d51fe30272d4_27 (e : Evidence) :
    review check_d51fe30272d4_27 e = .matched ↔ confirmed check_d51fe30272d4_27 e :=
  matched_iff check_d51fe30272d4_27 e
example : tests check_d51fe30272d4_27 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第九条（节选）　人民调解委员会应当向村（居）民委员会反映民间纠纷和调解工作的情况。
向字限定与同案行为核对
-/
def check_d7c2c61d3d90_9 : Rule :=
  ⟨"人民调解委员会", false, .toward, "村（居）民委员会", "反映", "民间纠纷和调解工作的情况"⟩
theorem rule_d7c2c61d3d90_9 (e : Evidence) :
    review check_d7c2c61d3d90_9 e = .matched ↔ confirmed check_d7c2c61d3d90_9 e :=
  matched_iff check_d7c2c61d3d90_9 e
example : tests check_d7c2c61d3d90_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第三十一条（节选）　市、区县（自治县）人民政府应当为全民健身提供经费支持，
为字限定与同案行为核对
-/
def check_324ff434fc20_31 : Rule :=
  ⟨"市、区县（自治县）人民政府", false, .forParty, "全民健身", "提供", "经费支持"⟩
theorem rule_324ff434fc20_31 (e : Evidence) :
    review check_324ff434fc20_31 e = .matched ↔ confirmed check_324ff434fc20_31 e :=
  matched_iff check_324ff434fc20_31 e
example : tests check_324ff434fc20_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《重庆市区县（自治县）人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc846d3d82
原文节选
第九条（节选）　人大街道工委应当与区县（自治县）人民代表大会专门委员会、常务委员会办事机构和工作机构加强联系，
与字限定与同案行为核对
-/
def check_678f18e02841_9 : Rule :=
  ⟨"人大街道工委", false, .withParty, "区县（自治县）人民代表大会专门委员会、常务委员会办事机构和工作机构", "加强", "联系"⟩
theorem rule_678f18e02841_9 (e : Evidence) :
    review check_678f18e02841_9 e = .matched ↔ confirmed check_678f18e02841_9 e :=
  matched_iff check_678f18e02841_9 e
example : tests check_678f18e02841_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文节选
第十三条（节选）　住房城乡建设主管部门应当对在本市从事房地产开发经营企业的资质条件和开发经营活动进行监督检查，
对字限定与同案行为核对
-/
def check_3f74a22250d8_13 : Rule :=
  ⟨"住房城乡建设主管部门", false, .regarding, "在本市从事房地产开发经营企业的资质条件和开发经营活动", "进行", "监督检查"⟩
theorem rule_3f74a22250d8_13 (e : Evidence) :
    review check_3f74a22250d8_13 e = .matched ↔ confirmed check_3f74a22250d8_13 e :=
  matched_iff check_3f74a22250d8_13 e
example : tests check_3f74a22250d8_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第二十条（节选）　代表在审议议案和报告时，可以向本级有关国家机关提出询问，
向字限定与同案行为核对
-/
def check_a75e051f3c19_20 : Rule :=
  ⟨"代表在审议议案和报告时，", true, .toward, "本级有关国家机关", "提出", "询问"⟩
theorem rule_a75e051f3c19_20 (e : Evidence) :
    review check_a75e051f3c19_20 e = .matched ↔ confirmed check_a75e051f3c19_20 e :=
  matched_iff check_a75e051f3c19_20 e
example : tests check_a75e051f3c19_20 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第十六条（节选）　根据年度监督工作计划的安排，执法检查报告与专项工作报告内容相关联的，经主任会议决定，可以将两项报告列入同一次人大常委会会议议题，
将字限定与同案行为核对
-/
def check_5da8a2c44507_16 : Rule :=
  ⟨"根据年度监督工作计划的安排，执法检查报告与专项工作报告内容相关联的，经主任会议决定，", true, .object, "两项报告", "列入", "同一次人大常委会会议议题"⟩
theorem rule_5da8a2c44507_16 (e : Evidence) :
    review check_5da8a2c44507_16 e = .matched ↔ confirmed check_5da8a2c44507_16 e :=
  matched_iff check_5da8a2c44507_16 e
example : tests check_5da8a2c44507_16 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《重庆市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b23b2005a
原文节选
第三条（节选）　市和区县（自治县）人民政府应当将推广普通话、推行规范汉字作为文化建设的重要内容，
将字限定与同案行为核对
-/
def check_1bd6413f0e4d_3 : Rule :=
  ⟨"市和区县（自治县）人民政府", false, .object, "推广普通话、推行规范汉字", "作为", "文化建设的重要内容"⟩
theorem rule_1bd6413f0e4d_3 (e : Evidence) :
    review check_1bd6413f0e4d_3 e = .matched ↔ confirmed check_1bd6413f0e4d_3 e :=
  matched_iff check_1bd6413f0e4d_3 e
example : tests check_1bd6413f0e4d_3 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《重庆市实施《中华人民共和国国旗法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
原文节选
第十六条（节选）　大型群众性活动使用国旗的，活动举办者应当在显著位置设置国旗收回点，
在字限定与同案行为核对
-/
def check_493407d72339_16 : Rule :=
  ⟨"大型群众性活动使用国旗的，活动举办者", false, .setting, "显著位置", "设置", "国旗收回点"⟩
theorem rule_493407d72339_16 (e : Evidence) :
    review check_493407d72339_16 e = .matched ↔ confirmed check_493407d72339_16 e :=
  matched_iff check_493407d72339_16 e
example : tests check_493407d72339_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第二十八条（节选）　村民委员会应当在便于村民观看的场所设置固定村务公开栏，
在字限定与同案行为核对
-/
def check_ec5f7c1f0bbc_28 : Rule :=
  ⟨"村民委员会", false, .setting, "便于村民观看的场所", "设置", "固定村务公开栏"⟩
theorem rule_ec5f7c1f0bbc_28 (e : Evidence) :
    review check_ec5f7c1f0bbc_28 e = .matched ↔ confirmed check_ec5f7c1f0bbc_28 e :=
  matched_iff check_ec5f7c1f0bbc_28 e
example : tests check_ec5f7c1f0bbc_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第六条（节选）　国家机关、人民团体、社会组织、村（居）民委员会、企业事业单位和个人应当为家庭教育提供支持。
为字限定与同案行为核对
-/
def check_c88e19429304_6 : Rule :=
  ⟨"国家机关、人民团体、社会组织、村（居）民委员会、企业事业单位和个人", false, .forParty, "家庭教育", "提供", "支持"⟩
theorem rule_c88e19429304_6 (e : Evidence) :
    review check_c88e19429304_6 e = .matched ↔ confirmed check_c88e19429304_6 e :=
  matched_iff check_c88e19429304_6 e
example : tests check_c88e19429304_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第三十四条（节选）　市、区县（自治县）人民政府应当为未成年人及其家庭提供家庭教育指导，
为字限定与同案行为核对
-/
def check_c88e19429304_34 : Rule :=
  ⟨"市、区县（自治县）人民政府", false, .forParty, "未成年人及其家庭", "提供", "家庭教育指导"⟩
theorem rule_c88e19429304_34 (e : Evidence) :
    review check_c88e19429304_34 e = .matched ↔ confirmed check_c88e19429304_34 e :=
  matched_iff check_c88e19429304_34 e
example : tests check_c88e19429304_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第十四条（节选）　区县（自治县）人民政府推进小城镇建设和加快区域经济发展，应当将本地区富余劳动力转移作为重要内容。
将字限定与同案行为核对
-/
def check_e3ea40d64a96_14 : Rule :=
  ⟨"区县（自治县）人民政府推进小城镇建设和加快区域经济发展，", false, .object, "本地区富余劳动力转移", "作为", "重要内容"⟩
theorem rule_e3ea40d64a96_14 (e : Evidence) :
    review check_e3ea40d64a96_14 e = .matched ↔ confirmed check_e3ea40d64a96_14 e :=
  matched_iff check_e3ea40d64a96_14 e
example : tests check_e3ea40d64a96_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第十五条（节选）　施工单位应当对进入施工现场的墙体材料、保温材料、门窗、采暖制冷系统、照明设备进行查验，
对字限定与同案行为核对
-/
def check_16d9b2888cc0_15 : Rule :=
  ⟨"施工单位", false, .regarding, "进入施工现场的墙体材料、保温材料、门窗、采暖制冷系统、照明设备", "进行", "查验"⟩
theorem rule_16d9b2888cc0_15 (e : Evidence) :
    review check_16d9b2888cc0_15 e = .matched ↔ confirmed check_16d9b2888cc0_15 e :=
  matched_iff check_16d9b2888cc0_15 e
example : tests check_16d9b2888cc0_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第二十六条（节选）　既有民用建筑节能改造应当将国家机关办公建筑和大型公共建筑作为重点。
将字限定与同案行为核对
-/
def check_16d9b2888cc0_26 : Rule :=
  ⟨"既有民用建筑节能改造", false, .object, "国家机关办公建筑和大型公共建筑", "作为", "重点"⟩
theorem rule_16d9b2888cc0_26 (e : Evidence) :
    review check_16d9b2888cc0_26 e = .matched ↔ confirmed check_16d9b2888cc0_26 e :=
  matched_iff check_16d9b2888cc0_26 e
example : tests check_16d9b2888cc0_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第九条（节选）　村民委员会换届选举前，区县（自治县）人民政府农业农村部门、财政部门或者乡、民族乡、镇人民政府应当对村民委员会成员进行离任经济责任审计，
对字限定与同案行为核对
-/
def check_8932e57a0540_9 : Rule :=
  ⟨"村民委员会换届选举前，区县（自治县）人民政府农业农村部门、财政部门或者乡、民族乡、镇人民政府", false, .regarding, "村民委员会成员", "进行", "离任经济责任审计"⟩
theorem rule_8932e57a0540_9 (e : Evidence) :
    review check_8932e57a0540_9 e = .matched ↔ confirmed check_8932e57a0540_9 e :=
  matched_iff check_8932e57a0540_9 e
example : tests check_8932e57a0540_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第二十二条（节选）　市、区县（自治县）城乡建设主管部门应当对农村建筑工匠开展技术指导、服务和免费培训。
对字限定与同案行为核对
-/
def check_1130839cb8ba_22 : Rule :=
  ⟨"市、区县（自治县）城乡建设主管部门", false, .regarding, "农村建筑工匠", "开展", "技术指导、服务和免费培训"⟩
theorem rule_1130839cb8ba_22 (e : Evidence) :
    review check_1130839cb8ba_22 e = .matched ↔ confirmed check_1130839cb8ba_22 e :=
  matched_iff check_1130839cb8ba_22 e
example : tests check_1130839cb8ba_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第七十条（节选）　物业服务收费确需调整的，物业服务企业应当与业主委员会协商，
与字限定与同案行为核对
-/
def check_53b44a05d5c7_70 : Rule :=
  ⟨"物业服务收费确需调整的，物业服务企业", false, .withParty, "业主委员会", "协商", ""⟩
theorem rule_53b44a05d5c7_70 (e : Evidence) :
    review check_53b44a05d5c7_70 e = .matched ↔ confirmed check_53b44a05d5c7_70 e :=
  matched_iff check_53b44a05d5c7_70 e
example : tests check_53b44a05d5c7_70 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第九条（节选）　特种设备生产、经营、使用单位的主要负责人是特种设备安全和节能环保第一责任人，应当对本单位生产、经营、使用的特种设备安全和节能环保负责。
对字限定与同案行为核对
-/
def check_27101f8a98b3_9 : Rule :=
  ⟨"特种设备生产、经营、使用单位的主要负责人是特种设备安全和节能环保第一责任人，", false, .regarding, "本单位生产、经营、使用的特种设备安全和节能环保", "负责", ""⟩
theorem rule_27101f8a98b3_9 (e : Evidence) :
    review check_27101f8a98b3_9 e = .matched ↔ confirmed check_27101f8a98b3_9 e :=
  matched_iff check_27101f8a98b3_9 e
example : tests check_27101f8a98b3_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第十八条（节选）　血站应当为献血者提供安全、卫生、便利的条件和良好的服务。
为字限定与同案行为核对
-/
def check_fb96d22bf72a_18 : Rule :=
  ⟨"血站", false, .forParty, "献血者", "提供", "安全、卫生、便利的条件和良好的服务"⟩
theorem rule_fb96d22bf72a_18 (e : Evidence) :
    review check_fb96d22bf72a_18 e = .matched ↔ confirmed check_fb96d22bf72a_18 e :=
  matched_iff check_fb96d22bf72a_18 e
example : tests check_fb96d22bf72a_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《重庆市电动自行车充换电设施安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960fa3e55e3807
原文节选
第十二条（节选）　电动自行车充换电设施建设运营主体应当与所在场所的管理者签订安全管理协议，
与字限定与同案行为核对
-/
def check_f728c9b64678_12 : Rule :=
  ⟨"电动自行车充换电设施建设运营主体", false, .withParty, "所在场所的管理者", "签订", "安全管理协议"⟩
theorem rule_f728c9b64678_12 (e : Evidence) :
    review check_f728c9b64678_12 e = .matched ↔ confirmed check_f728c9b64678_12 e :=
  matched_iff check_f728c9b64678_12 e
example : tests check_f728c9b64678_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第十七条（节选）　探矿权人在查明主要矿种的同时，应当对共生、伴生矿产资源进行综合勘查、综合评价、储量计算，
对字限定与同案行为核对
-/
def check_6a8481b08d26_17 : Rule :=
  ⟨"探矿权人在查明主要矿种的同时，", false, .regarding, "共生、伴生矿产资源", "进行", "综合勘查、综合评价、储量计算"⟩
theorem rule_6a8481b08d26_17 (e : Evidence) :
    review check_6a8481b08d26_17 e = .matched ↔ confirmed check_6a8481b08d26_17 e :=
  matched_iff check_6a8481b08d26_17 e
example : tests check_6a8481b08d26_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第六条（节选）　市公共信用信息平台应当与全国信用信息共享平台联通对接。
与字限定与同案行为核对
-/
def check_380fb232551f_6 : Rule :=
  ⟨"市公共信用信息平台", false, .withParty, "全国信用信息共享平台联通", "对接", ""⟩
theorem rule_380fb232551f_6 (e : Evidence) :
    review check_380fb232551f_6 e = .matched ↔ confirmed check_380fb232551f_6 e :=
  matched_iff check_380fb232551f_6 e
example : tests check_380fb232551f_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第三十七条（节选）　市、区县（自治县）人民政府有关部门应当对其组织的统计工作进行监督检查，
对字限定与同案行为核对
-/
def check_842985b7e795_37 : Rule :=
  ⟨"市、区县（自治县）人民政府有关部门", false, .regarding, "其组织的统计工作", "进行", "监督检查"⟩
theorem rule_842985b7e795_37 (e : Evidence) :
    review check_842985b7e795_37 e = .matched ↔ confirmed check_842985b7e795_37 e :=
  matched_iff check_842985b7e795_37 e
example : tests check_842985b7e795_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第三十三条（节选）　市、区县（自治县）交通主管部门应当与毗邻省、市（自治州）、县（自治县）交通主管部门建立沟通协调机制，
与字限定与同案行为核对
-/
def check_01b1d183b832_33 : Rule :=
  ⟨"市、区县（自治县）交通主管部门", false, .withParty, "毗邻省、市（自治州）、县（自治县）交通主管部门", "建立", "沟通协调机制"⟩
theorem rule_01b1d183b832_33 (e : Evidence) :
    review check_01b1d183b832_33 e = .matched ↔ confirmed check_01b1d183b832_33 e :=
  matched_iff check_01b1d183b832_33 e
example : tests check_01b1d183b832_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第三十八条（节选）　市、区县（自治县）交通主管部门应当与毗邻省、市（自治州）、县（自治县）交通主管部门建立航道行政执法协作机制，
与字限定与同案行为核对
-/
def check_01b1d183b832_38 : Rule :=
  ⟨"市、区县（自治县）交通主管部门", false, .withParty, "毗邻省、市（自治州）、县（自治县）交通主管部门", "建立", "航道行政执法协作机制"⟩
theorem rule_01b1d183b832_38 (e : Evidence) :
    review check_01b1d183b832_38 e = .matched ↔ confirmed check_01b1d183b832_38 e :=
  matched_iff check_01b1d183b832_38 e
example : tests check_01b1d183b832_38 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第四十条（节选）　市、区县（自治县）交通主管部门应当与毗邻省、市（自治州）、县（自治县）交通主管部门协商，
与字限定与同案行为核对
-/
def check_01b1d183b832_40 : Rule :=
  ⟨"市、区县（自治县）交通主管部门", false, .withParty, "毗邻省、市（自治州）、县（自治县）交通主管部门", "协商", ""⟩
theorem rule_01b1d183b832_40 (e : Evidence) :
    review check_01b1d183b832_40 e = .matched ↔ confirmed check_01b1d183b832_40 e :=
  matched_iff check_01b1d183b832_40 e
example : tests check_01b1d183b832_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第三十一条（节选）　市人民政府应当在预算中安排节能专项资金，
在字限定与同案行为核对
-/
def check_e23e4cd68bef_31 : Rule :=
  ⟨"市人民政府", false, .setting, "预算中", "安排", "节能专项资金"⟩
theorem rule_e23e4cd68bef_31 (e : Evidence) :
    review check_e23e4cd68bef_31 e = .matched ↔ confirmed check_e23e4cd68bef_31 e :=
  matched_iff check_e23e4cd68bef_31 e
example : tests check_e23e4cd68bef_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《重庆市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875e49733c7
原文节选
第二十二条（节选）　市、区县（自治县）人民政府应当对行政执法监督工作中成绩突出的机构和人员给予表彰。
对字限定与同案行为核对
-/
def check_aef139b56dc8_22 : Rule :=
  ⟨"市、区县（自治县）人民政府", false, .regarding, "行政执法监督工作中成绩突出的机构和人员", "给予", "表彰"⟩
theorem rule_aef139b56dc8_22 (e : Evidence) :
    review check_aef139b56dc8_22 e = .matched ↔ confirmed check_aef139b56dc8_22 e :=
  matched_iff check_aef139b56dc8_22 e
example : tests check_aef139b56dc8_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第十六条（节选）　国家机关、社会团体、企业事业单位和其他社会组织应当对本系统、本单位的见义勇为人员给予奖励。
对字限定与同案行为核对
-/
def check_96d0ed89e8f3_16 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和其他社会组织", false, .regarding, "本系统、本单位的见义勇为人员", "给予", "奖励"⟩
theorem rule_96d0ed89e8f3_16 (e : Evidence) :
    review check_96d0ed89e8f3_16 e = .matched ↔ confirmed check_96d0ed89e8f3_16 e :=
  matched_iff check_96d0ed89e8f3_16 e
example : tests check_96d0ed89e8f3_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第十六条（节选）　有关单位拒绝接收或者无法确定接收单位的，铁路运输企业或者铁路建设单位应当向所在地区县（自治县）人民政府报告，
向字限定与同案行为核对
-/
def check_a86ce9b2de09_16 : Rule :=
  ⟨"有关单位拒绝接收或者无法确定接收单位的，铁路运输企业或者铁路建设单位", false, .toward, "所在地区县（自治县）人民政府", "报告", ""⟩
theorem rule_a86ce9b2de09_16 (e : Evidence) :
    review check_a86ce9b2de09_16 e = .matched ↔ confirmed check_a86ce9b2de09_16 e :=
  matched_iff check_a86ce9b2de09_16 e
example : tests check_a86ce9b2de09_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第十二条（节选）　市、区县（自治县）人民政府防汛抗旱指挥机构应当与成员单位、下级防汛抗旱指挥机构及有防汛抗旱任务的部门和单位订立防汛抗旱责任书，
与字限定与同案行为核对
-/
def check_fc6ab9ce9327_12 : Rule :=
  ⟨"市、区县（自治县）人民政府防汛抗旱指挥机构", false, .withParty, "成员单位、下级防汛抗旱指挥机构及有防汛抗旱任务的部门和单位", "订立", "防汛抗旱责任书"⟩
theorem rule_fc6ab9ce9327_12 (e : Evidence) :
    review check_fc6ab9ce9327_12 e = .matched ↔ confirmed check_fc6ab9ce9327_12 e :=
  matched_iff check_fc6ab9ce9327_12 e
example : tests check_fc6ab9ce9327_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第二十二条（节选）　对成长性好、带动就业能力强的青年创业项目，科技、人力社保、金融管理等部门可以在一定周期内给予跟踪帮扶，
在字限定与同案行为核对
-/
def check_ea51b41c1ea1_22 : Rule :=
  ⟨"对成长性好、带动就业能力强的青年创业项目，科技、人力社保、金融管理等部门", true, .setting, "一定周期内", "给予", "跟踪帮扶"⟩
theorem rule_ea51b41c1ea1_22 (e : Evidence) :
    review check_ea51b41c1ea1_22 e = .matched ↔ confirmed check_ea51b41c1ea1_22 e :=
  matched_iff check_ea51b41c1ea1_22 e
example : tests check_ea51b41c1ea1_22 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第三十四条（节选）　对有严重不良行为的未成年人，父母或者其他监护人、所在学校无力管教或者管教无效的，可以向区县（自治县）教育行政部门提出申请，
向字限定与同案行为核对
-/
def check_da9d7d22325c_34 : Rule :=
  ⟨"对有严重不良行为的未成年人，父母或者其他监护人、所在学校无力管教或者管教无效的，", true, .toward, "区县（自治县）教育行政部门", "提出", "申请"⟩
theorem rule_da9d7d22325c_34 (e : Evidence) :
    review check_da9d7d22325c_34 e = .matched ↔ confirmed check_da9d7d22325c_34 e :=
  matched_iff check_da9d7d22325c_34 e
example : tests check_da9d7d22325c_34 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《重庆市高等级公路管线工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878272635ff
原文节选
第十六条（节选）　公路主管部门应当为各管线单位提供方便。
为字限定与同案行为核对
-/
def check_6a3a61f06dc8_16 : Rule :=
  ⟨"公路主管部门", false, .forParty, "各管线单位", "提供", "方便"⟩
theorem rule_6a3a61f06dc8_16 (e : Evidence) :
    review check_6a3a61f06dc8_16 e = .matched ↔ confirmed check_6a3a61f06dc8_16 e :=
  matched_iff check_6a3a61f06dc8_16 e
example : tests check_6a3a61f06dc8_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
