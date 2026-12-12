import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第十一条（节选）　支持金融机构为企业提供知识产权质押融资、保险、风险投资、证券化、信托等金融服务。
支持事项
-/
def check_6933ba02e798_11 : Rule := ⟨.support, "", none, "金融机构为企业提供知识产权质押融资、保险、风险投资、证券化、信托等金融服务"⟩
theorem rule_6933ba02e798_11 (e : Evidence) (c : Claim) :
    review check_6933ba02e798_11 e c = .matchesText ↔ applies check_6933ba02e798_11 e c :=
  matches_iff check_6933ba02e798_11 e c
example : tests check_6933ba02e798_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第四十七条（节选）　鼓励社会资本参与住房保障项目的建设、筹集、运营和管理。
鼓励事项
-/
def check_6933ba02e798_47 : Rule := ⟨.encourage, "", none, "社会资本参与住房保障项目的建设、筹集、运营和管理"⟩
theorem rule_6933ba02e798_47 (e : Evidence) (c : Claim) :
    review check_6933ba02e798_47 e c = .matchesText ↔ applies check_6933ba02e798_47 e c :=
  matches_iff check_6933ba02e798_47 e c
example : tests check_6933ba02e798_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第十三条（节选）　鼓励在停车供需矛盾突出、土地资源紧张的区域建设停车楼、机械式立体停车场等集约化停车设施。
鼓励事项
-/
def check_03b784ddc9c4_13 : Rule := ⟨.encourage, "", none, "在停车供需矛盾突出、土地资源紧张的区域建设停车楼、机械式立体停车场等集约化停车设施"⟩
theorem rule_03b784ddc9c4_13 (e : Evidence) (c : Claim) :
    review check_03b784ddc9c4_13 e c = .matchesText ↔ applies check_03b784ddc9c4_13 e c :=
  matches_iff check_03b784ddc9c4_13 e c
example : tests check_03b784ddc9c4_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第十条（节选）　鼓励家庭成员与老年人共同生活或者就近居住。
鼓励事项
-/
def check_b2f8fe3a0bd9_10 : Rule := ⟨.encourage, "", none, "家庭成员与老年人共同生活或者就近居住"⟩
theorem rule_b2f8fe3a0bd9_10 (e : Evidence) (c : Claim) :
    review check_b2f8fe3a0bd9_10 e c = .matchesText ↔ applies check_b2f8fe3a0bd9_10 e c :=
  matches_iff check_b2f8fe3a0bd9_10 e c
example : tests check_b2f8fe3a0bd9_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第三十八条（节选）　支持村民委员会、集体经济组织因地制宜建设村级养老服务设施。
支持事项
-/
def check_b2f8fe3a0bd9_38 : Rule := ⟨.support, "", none, "村民委员会、集体经济组织因地制宜建设村级养老服务设施"⟩
theorem rule_b2f8fe3a0bd9_38 (e : Evidence) (c : Claim) :
    review check_b2f8fe3a0bd9_38 e c = .matchesText ↔ applies check_b2f8fe3a0bd9_38 e c :=
  matches_iff check_b2f8fe3a0bd9_38 e c
example : tests check_b2f8fe3a0bd9_38 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第四十四条（节选）　支持养老机构在内部设立医疗机构或者卫生设施。
支持事项
-/
def check_b2f8fe3a0bd9_44 : Rule := ⟨.support, "", none, "养老机构在内部设立医疗机构或者卫生设施"⟩
theorem rule_b2f8fe3a0bd9_44 (e : Evidence) (c : Claim) :
    review check_b2f8fe3a0bd9_44 e c = .matchesText ↔ applies check_b2f8fe3a0bd9_44 e c :=
  matches_iff check_b2f8fe3a0bd9_44 e c
example : tests check_b2f8fe3a0bd9_44 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第四十八条（节选）　鼓励退休医护人员和护理以及相关专业毕业生到医养结合机构执业。
鼓励事项
-/
def check_b2f8fe3a0bd9_48 : Rule := ⟨.encourage, "", none, "退休医护人员和护理以及相关专业毕业生到医养结合机构执业"⟩
theorem rule_b2f8fe3a0bd9_48 (e : Evidence) (c : Claim) :
    review check_b2f8fe3a0bd9_48 e c = .matchesText ↔ applies check_b2f8fe3a0bd9_48 e c :=
  matches_iff check_b2f8fe3a0bd9_48 e c
example : tests check_b2f8fe3a0bd9_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第五十六条（节选）　鼓励国有企业参与示范性老年人助餐点、中央厨房、镇（街道）养老服务综合体的建设和运营。
鼓励事项
-/
def check_b2f8fe3a0bd9_56 : Rule := ⟨.encourage, "", none, "国有企业参与示范性老年人助餐点、中央厨房、镇（街道）养老服务综合体的建设和运营"⟩
theorem rule_b2f8fe3a0bd9_56 (e : Evidence) (c : Claim) :
    review check_b2f8fe3a0bd9_56 e c = .matchesText ↔ applies check_b2f8fe3a0bd9_56 e c :=
  matches_iff check_b2f8fe3a0bd9_56 e c
example : tests check_b2f8fe3a0bd9_56 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第六十二条（节选）　鼓励保险资金投资养老服务领域。
鼓励事项
-/
def check_b2f8fe3a0bd9_62 : Rule := ⟨.encourage, "", none, "保险资金投资养老服务领域"⟩
theorem rule_b2f8fe3a0bd9_62 (e : Evidence) (c : Claim) :
    review check_b2f8fe3a0bd9_62 e c = .matchesText ↔ applies check_b2f8fe3a0bd9_62 e c :=
  matches_iff check_b2f8fe3a0bd9_62 e c
example : tests check_b2f8fe3a0bd9_62 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第六十四条（节选）　鼓励有线电视、通信、互联网等运行企业加大优惠力度。
鼓励事项
-/
def check_b2f8fe3a0bd9_64 : Rule := ⟨.encourage, "", none, "有线电视、通信、互联网等运行企业加大优惠力度"⟩
theorem rule_b2f8fe3a0bd9_64 (e : Evidence) (c : Claim) :
    review check_b2f8fe3a0bd9_64 e c = .matchesText ↔ applies check_b2f8fe3a0bd9_64 e c :=
  matches_iff check_b2f8fe3a0bd9_64 e c
example : tests check_b2f8fe3a0bd9_64 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第十三条（节选）　鼓励养殖基地（场、户）和饲料生产企业利用秸秆生产优质饲料。
鼓励事项
-/
def check_d2944538e56a_13 : Rule := ⟨.encourage, "", none, "养殖基地（场、户）和饲料生产企业利用秸秆生产优质饲料"⟩
theorem rule_d2944538e56a_13 (e : Evidence) (c : Claim) :
    review check_d2944538e56a_13 e c = .matchesText ↔ applies check_d2944538e56a_13 e c :=
  matches_iff check_d2944538e56a_13 e c
example : tests check_d2944538e56a_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第十六条（节选）　鼓励、支持高等学校、科研机构和企业开展秸秆综合利用技术与设备的研究、开发、引进、推广。
鼓励与支持事项
-/
def check_d2944538e56a_16 : Rule := ⟨.both, "", none, "高等学校、科研机构和企业开展秸秆综合利用技术与设备的研究、开发、引进、推广"⟩
theorem rule_d2944538e56a_16 (e : Evidence) (c : Claim) :
    review check_d2944538e56a_16 e c = .matchesText ↔ applies check_d2944538e56a_16 e c :=
  matches_iff check_d2944538e56a_16 e c
example : tests check_d2944538e56a_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第二十一条（节选）　鼓励企业和其他组织在同等条件下优先招聘录用道德先进人物。
鼓励事项
-/
def check_cee220edd7db_21 : Rule := ⟨.encourage, "", none, "企业和其他组织在同等条件下优先招聘录用道德先进人物"⟩
theorem rule_cee220edd7db_21 (e : Evidence) (c : Claim) :
    review check_cee220edd7db_21 e c = .matchesText ↔ applies check_cee220edd7db_21 e c :=
  matches_iff check_cee220edd7db_21 e c
example : tests check_cee220edd7db_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第二十六条（节选）　鼓励国家机关、企业事业单位和社会组织为志愿服务组织和志愿者开展志愿服务活动提供必要的场所和条件。
鼓励事项
-/
def check_cee220edd7db_26 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位和社会组织为志愿服务组织和志愿者开展志愿服务活动提供必要的场所和条件"⟩
theorem rule_cee220edd7db_26 (e : Evidence) (c : Claim) :
    review check_cee220edd7db_26 e c = .matchesText ↔ applies check_cee220edd7db_26 e c :=
  matches_iff check_cee220edd7db_26 e c
example : tests check_cee220edd7db_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第二十六条（节选）　鼓励依法利用荒地、荒滩、废沟、废塘、废旧仓库、厂房等开发旅游项目。
鼓励事项
-/
def check_823df23ae0bf_26 : Rule := ⟨.encourage, "", none, "依法利用荒地、荒滩、废沟、废塘、废旧仓库、厂房等开发旅游项目"⟩
theorem rule_823df23ae0bf_26 (e : Evidence) (c : Claim) :
    review check_823df23ae0bf_26 e c = .matchesText ↔ applies check_823df23ae0bf_26 e c :=
  matches_iff check_823df23ae0bf_26 e c
example : tests check_823df23ae0bf_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第二十七条（节选）　鼓励担保、再担保机构为旅游经营者提供融资担保服务；
鼓励事项
-/
def check_823df23ae0bf_27 : Rule := ⟨.encourage, "", none, "担保、再担保机构为旅游经营者提供融资担保服务"⟩
theorem rule_823df23ae0bf_27 (e : Evidence) (c : Claim) :
    review check_823df23ae0bf_27 e c = .matchesText ↔ applies check_823df23ae0bf_27 e c :=
  matches_iff check_823df23ae0bf_27 e c
example : tests check_823df23ae0bf_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第四十四条（节选）　鼓励、支持具备条件的旅游景区逐步扩大享受门票费用减免的旅游者范围。
鼓励与支持事项
-/
def check_823df23ae0bf_44 : Rule := ⟨.both, "", some "具备条件的", "旅游景区逐步扩大享受门票费用减免的旅游者范围"⟩
theorem rule_823df23ae0bf_44 (e : Evidence) (c : Claim) :
    review check_823df23ae0bf_44 e c = .matchesText ↔ applies check_823df23ae0bf_44 e c :=
  matches_iff check_823df23ae0bf_44 e c
example : tests check_823df23ae0bf_44 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第二十四条（节选）　鼓励、支持特殊教育学校开设学前班（部）。
鼓励与支持事项
-/
def check_2b8fd40a3316_24 : Rule := ⟨.both, "", none, "特殊教育学校开设学前班（部）"⟩
theorem rule_2b8fd40a3316_24 (e : Evidence) (c : Claim) :
    review check_2b8fd40a3316_24 e c = .matchesText ↔ applies check_2b8fd40a3316_24 e c :=
  matches_iff check_2b8fd40a3316_24 e c
example : tests check_2b8fd40a3316_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第三十三条（节选）　鼓励企业、社会组织和个人领办、兴办辅助性就业机构。
鼓励事项
-/
def check_2b8fd40a3316_33 : Rule := ⟨.encourage, "", none, "企业、社会组织和个人领办、兴办辅助性就业机构"⟩
theorem rule_2b8fd40a3316_33 (e : Evidence) (c : Claim) :
    review check_2b8fd40a3316_33 e c = .matchesText ↔ applies check_2b8fd40a3316_33 e c :=
  matches_iff check_2b8fd40a3316_33 e c
example : tests check_2b8fd40a3316_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第四十一条（节选）　鼓励支持有条件的残疾人参加商业保险。
鼓励与支持事项
-/
def check_2b8fd40a3316_41 : Rule := ⟨.both, "", some "有条件的", "残疾人参加商业保险"⟩
theorem rule_2b8fd40a3316_41 (e : Evidence) (c : Claim) :
    review check_2b8fd40a3316_41 e c = .matchesText ↔ applies check_2b8fd40a3316_41 e c :=
  matches_iff check_2b8fd40a3316_41 e c
example : tests check_2b8fd40a3316_41 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第四十四条（节选）　鼓励企事业单位对困难残疾人家庭缴纳生活用电、用水、燃气、通讯网络、物业管理等费用给予适度优惠。
鼓励事项
-/
def check_2b8fd40a3316_44 : Rule := ⟨.encourage, "", none, "企事业单位对困难残疾人家庭缴纳生活用电、用水、燃气、通讯网络、物业管理等费用给予适度优惠"⟩
theorem rule_2b8fd40a3316_44 (e : Evidence) (c : Claim) :
    review check_2b8fd40a3316_44 e c = .matchesText ↔ applies check_2b8fd40a3316_44 e c :=
  matches_iff check_2b8fd40a3316_44 e c
example : tests check_2b8fd40a3316_44 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第五十三条（节选）　鼓励各类服务行业从业人员学习推广使用国家通用手语。
鼓励事项
-/
def check_2b8fd40a3316_53 : Rule := ⟨.encourage, "", none, "各类服务行业从业人员学习推广使用国家通用手语"⟩
theorem rule_2b8fd40a3316_53 (e : Evidence) (c : Claim) :
    review check_2b8fd40a3316_53 e c = .matchesText ↔ applies check_2b8fd40a3316_53 e c :=
  matches_iff check_2b8fd40a3316_53 e c
example : tests check_2b8fd40a3316_53 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第十二条（节选）　鼓励、支持有条件的住宅小区和其他单位建设微型消防站。
鼓励与支持事项
-/
def check_95551916b0be_12 : Rule := ⟨.both, "", some "有条件的", "住宅小区和其他单位建设微型消防站"⟩
theorem rule_95551916b0be_12 (e : Evidence) (c : Claim) :
    review check_95551916b0be_12 e c = .matchesText ↔ applies check_95551916b0be_12 e c :=
  matches_iff check_95551916b0be_12 e c
example : tests check_95551916b0be_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第三十条（节选）　鼓励单位和个人投保火灾相关保险。
鼓励事项
-/
def check_95551916b0be_30 : Rule := ⟨.encourage, "", none, "单位和个人投保火灾相关保险"⟩
theorem rule_95551916b0be_30 (e : Evidence) (c : Claim) :
    review check_95551916b0be_30 e c = .matchesText ↔ applies check_95551916b0be_30 e c :=
  matches_iff check_95551916b0be_30 e c
example : tests check_95551916b0be_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第八条（节选）　鼓励公民、法人和其他组织参与淮剧保护工作。
鼓励事项
-/
def check_d3e36e1a80fc_8 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织参与淮剧保护工作"⟩
theorem rule_d3e36e1a80fc_8 (e : Evidence) (c : Claim) :
    review check_d3e36e1a80fc_8 e c = .matchesText ↔ applies check_d3e36e1a80fc_8 e c :=
  matches_iff check_d3e36e1a80fc_8 e c
example : tests check_d3e36e1a80fc_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第二十四条（节选）　鼓励和支持国家机关、企业事业单位、社会团体为淮剧公益性活动提供自有场所、设施、设备、媒介资源。
鼓励与支持事项
-/
def check_d3e36e1a80fc_24 : Rule := ⟨.both, "", none, "国家机关、企业事业单位、社会团体为淮剧公益性活动提供自有场所、设施、设备、媒介资源"⟩
theorem rule_d3e36e1a80fc_24 (e : Evidence) (c : Claim) :
    review check_d3e36e1a80fc_24 e c = .matchesText ↔ applies check_d3e36e1a80fc_24 e c :=
  matches_iff check_d3e36e1a80fc_24 e c
example : tests check_d3e36e1a80fc_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第二十七条（节选）　鼓励和支持公民、法人、其他组织通过捐赠、资助等方式参与淮剧保护。
鼓励与支持事项
-/
def check_d3e36e1a80fc_27 : Rule := ⟨.both, "", none, "公民、法人、其他组织通过捐赠、资助等方式参与淮剧保护"⟩
theorem rule_d3e36e1a80fc_27 (e : Evidence) (c : Claim) :
    review check_d3e36e1a80fc_27 e c = .matchesText ↔ applies check_d3e36e1a80fc_27 e c :=
  matches_iff check_d3e36e1a80fc_27 e c
example : tests check_d3e36e1a80fc_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第二十八条（节选）　鼓励和支持各类淮剧表演团体、从业人员参与淮剧展演和文化交流活动。
鼓励与支持事项
-/
def check_d3e36e1a80fc_28 : Rule := ⟨.both, "", none, "各类淮剧表演团体、从业人员参与淮剧展演和文化交流活动"⟩
theorem rule_d3e36e1a80fc_28 (e : Evidence) (c : Claim) :
    review check_d3e36e1a80fc_28 e c = .matchesText ↔ applies check_d3e36e1a80fc_28 e c :=
  matches_iff check_d3e36e1a80fc_28 e c
example : tests check_d3e36e1a80fc_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第二十九条（节选）　支持淮剧表演团体进学校演出。
支持事项
-/
def check_d3e36e1a80fc_29 : Rule := ⟨.support, "", none, "淮剧表演团体进学校演出"⟩
theorem rule_d3e36e1a80fc_29 (e : Evidence) (c : Claim) :
    review check_d3e36e1a80fc_29 e c = .matchesText ↔ applies check_d3e36e1a80fc_29 e c :=
  matches_iff check_d3e36e1a80fc_29 e c
example : tests check_d3e36e1a80fc_29 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第二十四条（节选）　鼓励和支持中国共产党党员、人大代表、政协委员、国家机关工作人员以及具有财会、管理、法律等专业知识的人员参选业主委员会成员。
鼓励与支持事项
-/
def check_f185a5f37f86_24 : Rule := ⟨.both, "", none, "中国共产党党员、人大代表、政协委员、国家机关工作人员以及具有财会、管理、法律等专业知识的人员参选业主委员会成员"⟩
theorem rule_f185a5f37f86_24 (e : Evidence) (c : Claim) :
    review check_f185a5f37f86_24 e c = .matchesText ↔ applies check_f185a5f37f86_24 e c :=
  matches_iff check_f185a5f37f86_24 e c
example : tests check_f185a5f37f86_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第十四条（节选）　本市支持符合条件的既有住宅加装电梯。
支持事项
-/
def check_47ce0af61449_14 : Rule := ⟨.support, "本市", some "符合条件的", "既有住宅加装电梯"⟩
theorem rule_47ce0af61449_14 (e : Evidence) (c : Claim) :
    review check_47ce0af61449_14 e c = .matchesText ↔ applies check_47ce0af61449_14 e c :=
  matches_iff check_47ce0af61449_14 e c
example : tests check_47ce0af61449_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第十七条（节选）　鼓励供水单位在学校、图书馆、体育场（馆）、旅游景区（点）、星级酒店等公共场所建设管道直饮水设施。
鼓励事项
-/
def check_10e8fa9cbdc0_17 : Rule := ⟨.encourage, "", none, "供水单位在学校、图书馆、体育场（馆）、旅游景区（点）、星级酒店等公共场所建设管道直饮水设施"⟩
theorem rule_10e8fa9cbdc0_17 (e : Evidence) (c : Claim) :
    review check_10e8fa9cbdc0_17 e c = .matchesText ↔ applies check_10e8fa9cbdc0_17 e c :=
  matches_iff check_10e8fa9cbdc0_17 e c
example : tests check_10e8fa9cbdc0_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第二十八条（节选）　鼓励居民住宅小区和单位的景观环境用水使用雨水或者再生水。
鼓励事项
-/
def check_10e8fa9cbdc0_28 : Rule := ⟨.encourage, "", none, "居民住宅小区和单位的景观环境用水使用雨水或者再生水"⟩
theorem rule_10e8fa9cbdc0_28 (e : Evidence) (c : Claim) :
    review check_10e8fa9cbdc0_28 e c = .matchesText ↔ applies check_10e8fa9cbdc0_28 e c :=
  matches_iff check_10e8fa9cbdc0_28 e c
example : tests check_10e8fa9cbdc0_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
