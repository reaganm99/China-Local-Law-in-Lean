import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第十五条（节选）　乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长，可以向本级人民代表大会提出辞职，
向字限定与同案行为核对
-/
def check_a5e50f10c443_15 : Rule :=
  ⟨"乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长，", true, .toward, "本级人民代表大会", "提出", "辞职"⟩
theorem rule_a5e50f10c443_15 (e : Evidence) :
    review check_a5e50f10c443_15 e = .matched ↔ confirmed check_a5e50f10c443_15 e :=
  matched_iff check_a5e50f10c443_15 e
example : tests check_a5e50f10c443_15 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第三十七条（节选）　一个代表团或者省人民代表大会代表十人以上联名，可以向省人民代表大会提出法规案，
向字限定与同案行为核对
-/
def check_56ec4f7d4708_37 : Rule :=
  ⟨"一个代表团或者省人民代表大会代表十人以上联名，", true, .toward, "省人民代表大会", "提出", "法规案"⟩
theorem rule_56ec4f7d4708_37 (e : Evidence) :
    review check_56ec4f7d4708_37 e = .matched ↔ confirmed check_56ec4f7d4708_37 e :=
  matched_iff check_56ec4f7d4708_37 e
example : tests check_56ec4f7d4708_37 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第四十九条（节选）　常务委员会组成人员五人以上联名可以向常务委员会提出法规案，
向字限定与同案行为核对
-/
def check_56ec4f7d4708_49 : Rule :=
  ⟨"常务委员会组成人员五人以上联名", true, .toward, "常务委员会", "提出", "法规案"⟩
theorem rule_56ec4f7d4708_49 (e : Evidence) :
    review check_56ec4f7d4708_49 e = .matched ↔ confirmed check_56ec4f7d4708_49 e :=
  matched_iff check_56ec4f7d4708_49 e
example : tests check_56ec4f7d4708_49 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第五十五条（节选）　主任会议应当在常务委员会会议表决法规草案表决稿半个工作日前作出交付表决决定。
在字限定与同案行为核对
-/
def check_56ec4f7d4708_55 : Rule :=
  ⟨"主任会议", false, .setting, "常务委员会会议表决法规草案表决稿半个工作日前", "作出", "交付表决决定"⟩
theorem rule_56ec4f7d4708_55 (e : Evidence) :
    review check_56ec4f7d4708_55 e = .matched ↔ confirmed check_56ec4f7d4708_55 e :=
  matched_iff check_56ec4f7d4708_55 e
example : tests check_56ec4f7d4708_55 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第九十六条（节选）　常务委员会法制工作机构可以对地方性法规中有关具体问题的询问进行研究、予以答复，
对字限定与同案行为核对
-/
def check_56ec4f7d4708_96 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "地方性法规中有关具体问题的询问", "进行", "研究、予以答复"⟩
theorem rule_56ec4f7d4708_96 (e : Evidence) :
    review check_56ec4f7d4708_96 e = .matched ↔ confirmed check_56ec4f7d4708_96 e :=
  matched_iff check_56ec4f7d4708_96 e
example : tests check_56ec4f7d4708_96 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第四十三条（节选）　省人民代表大会会议应当对各项工作报告作出决议。
对字限定与同案行为核对
-/
def check_812790524f39_43 : Rule :=
  ⟨"省人民代表大会会议", false, .regarding, "各项工作报告", "作出", "决议"⟩
theorem rule_812790524f39_43 (e : Evidence) :
    review check_812790524f39_43 e = .matched ↔ confirmed check_812790524f39_43 e :=
  matched_iff check_812790524f39_43 e
example : tests check_812790524f39_43 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文节选
第十七条（节选）　实行招投标的建设工程项目，招标人或者招标代理机构应当将使用散装水泥、预拌混凝土和预拌砂浆项目列入招标文件；
将字限定与同案行为核对
-/
def check_7511d632e827_17 : Rule :=
  ⟨"实行招投标的建设工程项目，招标人或者招标代理机构", false, .object, "使用散装水泥、预拌混凝土和预拌砂浆项目", "列入", "招标文件"⟩
theorem rule_7511d632e827_17 (e : Evidence) :
    review check_7511d632e827_17 e = .matched ↔ confirmed check_7511d632e827_17 e :=
  matched_iff check_7511d632e827_17 e
example : tests check_7511d632e827_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第五十条（节选）　旅行社可以与住宿、超市等经营者建立合作机制，
与字限定与同案行为核对
-/
def check_1d49744e4d96_50 : Rule :=
  ⟨"旅行社", true, .withParty, "住宿、超市等经营者", "建立", "合作机制"⟩
theorem rule_1d49744e4d96_50 (e : Evidence) :
    review check_1d49744e4d96_50 e = .matched ↔ confirmed check_1d49744e4d96_50 e :=
  matched_iff check_1d49744e4d96_50 e
example : tests check_1d49744e4d96_50 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第十七条（节选）　国家设立的研究开发机构、高等学校应当对从事科技成果转化、应用技术研究开发和基础研究人员采取差异化的职称评聘和考核评价标准，
对字限定与同案行为核对
-/
def check_e2406d99cb28_17 : Rule :=
  ⟨"国家设立的研究开发机构、高等学校", false, .regarding, "从事科技成果转化、应用技术研究开发和基础研究人员", "采取", "差异化的职称评聘和考核评价标准"⟩
theorem rule_e2406d99cb28_17 (e : Evidence) :
    review check_e2406d99cb28_17 e = .matched ↔ confirmed check_e2406d99cb28_17 e :=
  matched_iff check_e2406d99cb28_17 e
example : tests check_e2406d99cb28_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《黑龙江省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889aeb04080
原文节选
第十四条（节选）　乡（镇）人民政府、城市街道办事处应当对本行政区域的单位和适龄公民建立义务植树登记、考核、统计制度。
对字限定与同案行为核对
-/
def check_b4b01a578af5_14 : Rule :=
  ⟨"乡（镇）人民政府、城市街道办事处", false, .regarding, "本行政区域的单位和适龄公民", "建立", "义务植树登记、考核、统计制度"⟩
theorem rule_b4b01a578af5_14 (e : Evidence) :
    review check_b4b01a578af5_14 e = .matched ↔ confirmed check_b4b01a578af5_14 e :=
  matched_iff check_b4b01a578af5_14 e
example : tests check_b4b01a578af5_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《黑龙江省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889aeb04080
原文节选
第二十一条（节选）　机关、团体、企事业单位、大中专院校、城市街道办事处、乡（镇）人民政府每年应当对适龄公民义务植树任务完成情况进行检查，
对字限定与同案行为核对
-/
def check_b4b01a578af5_21 : Rule :=
  ⟨"机关、团体、企事业单位、大中专院校、城市街道办事处、乡（镇）人民政府每年", false, .regarding, "适龄公民义务植树任务完成情况", "进行", "检查"⟩
theorem rule_b4b01a578af5_21 (e : Evidence) :
    review check_b4b01a578af5_21 e = .matched ↔ confirmed check_b4b01a578af5_21 e :=
  matched_iff check_b4b01a578af5_21 e
example : tests check_b4b01a578af5_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第二十条（节选）　小型农田水利工程、设备可以通过承包、租赁、转让等形式进行流转，
通过字限定与同案行为核对
-/
def check_342de8a767b8_20 : Rule :=
  ⟨"小型农田水利工程、设备", true, .channel, "承包、租赁、转让等形式", "进行", "流转"⟩
theorem rule_342de8a767b8_20 (e : Evidence) :
    review check_342de8a767b8_20 e = .matched ↔ confirmed check_342de8a767b8_20 e :=
  matched_iff check_342de8a767b8_20 e
example : tests check_342de8a767b8_20 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole] := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第九条（节选）　供电企业应当与非居民用电户签订供用电合同，
与字限定与同案行为核对
-/
def check_ad98c66443ab_9 : Rule :=
  ⟨"供电企业", false, .withParty, "非居民用电户", "签订", "供用电合同"⟩
theorem rule_ad98c66443ab_9 (e : Evidence) :
    review check_ad98c66443ab_9 e = .matched ↔ confirmed check_ad98c66443ab_9 e :=
  matched_iff check_ad98c66443ab_9 e
example : tests check_ad98c66443ab_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
原文节选
第三十四条（节选）　司法鉴定机构应当在办公场所显著位置公示收费项目、收费标准、收费方式。
在字限定与同案行为核对
-/
def check_a7757cac9279_34 : Rule :=
  ⟨"司法鉴定机构", false, .setting, "办公场所显著位置", "公示", "收费项目、收费标准、收费方式"⟩
theorem rule_a7757cac9279_34 (e : Evidence) :
    review check_a7757cac9279_34 e = .matched ↔ confirmed check_a7757cac9279_34 e :=
  matched_iff check_a7757cac9279_34 e
example : tests check_a7757cac9279_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第二十八条（节选）　城乡规划主管部门应当对建设工程设计方案进行审查，
对字限定与同案行为核对
-/
def check_2f5df1a2147b_28 : Rule :=
  ⟨"城乡规划主管部门", false, .regarding, "建设工程设计方案", "进行", "审查"⟩
theorem rule_2f5df1a2147b_28 (e : Evidence) :
    review check_2f5df1a2147b_28 e = .matched ↔ confirmed check_2f5df1a2147b_28 e :=
  matched_iff check_2f5df1a2147b_28 e
example : tests check_2f5df1a2147b_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第三十一条（节选）　在建或者保修期内的建设工程发生质量纠纷的，当事人可以向建设工程所在地的工程质量监督机构提出质量纠纷调解申请，
向字限定与同案行为核对
-/
def check_751d72f078e2_31 : Rule :=
  ⟨"在建或者保修期内的建设工程发生质量纠纷的，当事人", true, .toward, "建设工程所在地的工程质量监督机构", "提出", "质量纠纷调解申请"⟩
theorem rule_751d72f078e2_31 (e : Evidence) :
    review check_751d72f078e2_31 e = .matched ↔ confirmed check_751d72f078e2_31 e :=
  matched_iff check_751d72f078e2_31 e
example : tests check_751d72f078e2_31 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第二十六条（节选）　基层群众性自治组织、公益活动举办单位和公共服务机构开展公益活动，需要志愿者提供志愿服务的，可以与志愿服务组织合作，
与字限定与同案行为核对
-/
def check_73d48fc7b4ed_26 : Rule :=
  ⟨"基层群众性自治组织、公益活动举办单位和公共服务机构开展公益活动，需要志愿者提供志愿服务的，", true, .withParty, "志愿服务组织", "合作", ""⟩
theorem rule_73d48fc7b4ed_26 (e : Evidence) :
    review check_73d48fc7b4ed_26 e = .matched ↔ confirmed check_73d48fc7b4ed_26 e :=
  matched_iff check_73d48fc7b4ed_26 e
example : tests check_73d48fc7b4ed_26 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第三十条（节选）　学校、幼儿园、托儿所应当对本单位接送未成年人的机动车加强管理，
对字限定与同案行为核对
-/
def check_8e306630cda0_30 : Rule :=
  ⟨"学校、幼儿园、托儿所", false, .regarding, "本单位接送未成年人的机动车", "加强", "管理"⟩
theorem rule_8e306630cda0_30 (e : Evidence) :
    review check_8e306630cda0_30 e = .matched ↔ confirmed check_8e306630cda0_30 e :=
  matched_iff check_8e306630cda0_30 e
example : tests check_8e306630cda0_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第四十三条（节选）　档案馆应当在接收电子档案时进行真实性、完整性、可用性和安全性等方面的检测，
在字限定与同案行为核对
-/
def check_ed81c7c294a7_43 : Rule :=
  ⟨"档案馆", false, .setting, "接收电子档案时", "进行", "真实性、完整性、可用性和安全性等方面的检测"⟩
theorem rule_ed81c7c294a7_43 (e : Evidence) :
    review check_ed81c7c294a7_43 e = .matched ↔ confirmed check_ed81c7c294a7_43 e :=
  matched_iff check_ed81c7c294a7_43 e
example : tests check_ed81c7c294a7_43 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第四十四条（节选）　铁路、民航、公路、航运等公共交通部门应当为残疾人出行提供优先、优惠服务。
为字限定与同案行为核对
-/
def check_0c10d98d54c1_44 : Rule :=
  ⟨"铁路、民航、公路、航运等公共交通部门", false, .forParty, "残疾人出行", "提供", "优先、优惠服务"⟩
theorem rule_0c10d98d54c1_44 (e : Evidence) :
    review check_0c10d98d54c1_44 e = .matched ↔ confirmed check_0c10d98d54c1_44 e :=
  matched_iff check_0c10d98d54c1_44 e
example : tests check_0c10d98d54c1_44 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第八条（节选）　兴建水利工程必须为管理运行创造条件，
为字限定与同案行为核对
-/
def check_8db6c6f9919e_8 : Rule :=
  ⟨"兴建水利工程", false, .forParty, "管理运行", "创造", "条件"⟩
theorem rule_8db6c6f9919e_8 (e : Evidence) :
    review check_8db6c6f9919e_8 e = .matched ↔ confirmed check_8db6c6f9919e_8 e :=
  matched_iff check_8db6c6f9919e_8 e
example : tests check_8db6c6f9919e_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第十五条（节选）　新建、改建、扩建民用建筑，建设单位应当为所有电信业务经营者使用区域内的配套电信设施提供平等接入和使用条件。
为字限定与同案行为核对
-/
def check_dd381af9db56_15 : Rule :=
  ⟨"新建、改建、扩建民用建筑，建设单位", false, .forParty, "所有电信业务经营者使用区域内的配套电信设施", "提供", "平等接入和使用条件"⟩
theorem rule_dd381af9db56_15 (e : Evidence) :
    review check_dd381af9db56_15 e = .matched ↔ confirmed check_dd381af9db56_15 e :=
  matched_iff check_dd381af9db56_15 e
example : tests check_dd381af9db56_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第三十二条（节选）　本省应当与辽宁省、吉林省、内蒙古自治区共同加强边境管理法律法规宣传教育，
与字限定与同案行为核对
-/
def check_745591c921d2_32 : Rule :=
  ⟨"本省", false, .withParty, "辽宁省、吉林省、内蒙古自治区", "共同", "加强边境管理法律法规宣传教育"⟩
theorem rule_745591c921d2_32 (e : Evidence) :
    review check_745591c921d2_32 e = .matched ↔ confirmed check_745591c921d2_32 e :=
  matched_iff check_745591c921d2_32 e
example : tests check_745591c921d2_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第十九条（节选）　包车客运经营者应当与包车人签订包车合同，
与字限定与同案行为核对
-/
def check_12453068b92d_19 : Rule :=
  ⟨"包车客运经营者", false, .withParty, "包车人", "签订", "包车合同"⟩
theorem rule_12453068b92d_19 (e : Evidence) :
    review check_12453068b92d_19 e = .matched ↔ confirmed check_12453068b92d_19 e :=
  matched_iff check_12453068b92d_19 e
example : tests check_12453068b92d_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
