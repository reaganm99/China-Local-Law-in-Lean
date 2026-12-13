import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《天津市专业技术人员和管理人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7296b0800
原文节选
第二十条（节选）　市和区、县人民政府，行业主管部门和行业组织，应当对在继续教育工作中做出显著成绩的单位和个人进行表彰和奖励。
对字限定与同案行为核对
-/
def check_3045d1dfb912_20 : Rule :=
  ⟨"市和区、县人民政府，行业主管部门和行业组织，", false, .regarding, "在继续教育工作中做出显著成绩的单位和个人", "进行", "表彰和奖励"⟩
theorem rule_3045d1dfb912_20 (e : Evidence) :
    review check_3045d1dfb912_20 e = .matched ↔ confirmed check_3045d1dfb912_20 e :=
  matched_iff check_3045d1dfb912_20 e
example : tests check_3045d1dfb912_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第十八条（节选）　市人大常委会人事任免工作机构，应当对提请市人大常委会审议的人事任免案进行研究，
对字限定与同案行为核对
-/
def check_989fe93b7488_18 : Rule :=
  ⟨"市人大常委会人事任免工作机构，", false, .regarding, "提请市人大常委会审议的人事任免案", "进行", "研究"⟩
theorem rule_989fe93b7488_18 (e : Evidence) :
    review check_989fe93b7488_18 e = .matched ↔ confirmed check_989fe93b7488_18 e :=
  matched_iff check_989fe93b7488_18 e
example : tests check_989fe93b7488_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第三十六条（节选）　市人民代表大会闭会期间，市人民代表大会常务委员会可以对市人民代表大会通过的地方性法规进行部分补充和修改，
对字限定与同案行为核对
-/
def check_afc2181346ad_36 : Rule :=
  ⟨"市人民代表大会闭会期间，市人民代表大会常务委员会", true, .regarding, "市人民代表大会通过的地方性法规", "进行", "部分补充和修改"⟩
theorem rule_afc2181346ad_36 (e : Evidence) :
    review check_afc2181346ad_36 e = .matched ↔ confirmed check_afc2181346ad_36 e :=
  matched_iff check_afc2181346ad_36 e
example : tests check_afc2181346ad_36 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第五十八条（节选）　各代表团审议议案和有关报告时，代表或者代表团可以向市级国家机关提出询问，
向字限定与同案行为核对
-/
def check_afc2181346ad_58 : Rule :=
  ⟨"各代表团审议议案和有关报告时，代表或者代表团", true, .toward, "市级国家机关", "提出", "询问"⟩
theorem rule_afc2181346ad_58 (e : Evidence) :
    review check_afc2181346ad_58 e = .matched ↔ confirmed check_afc2181346ad_58 e :=
  matched_iff check_afc2181346ad_58 e
example : tests check_afc2181346ad_58 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第十五条（节选）　小型微型企业创业基地应当为创业者提供创业培训、项目策划、技术支持、融资担保、商务代理、法律政策咨询等服务。
为字限定与同案行为核对
-/
def check_fd08311c2ccb_15 : Rule :=
  ⟨"小型微型企业创业基地", false, .forParty, "创业者", "提供", "创业培训、项目策划、技术支持、融资担保、商务代理、法律政策咨询等服务"⟩
theorem rule_fd08311c2ccb_15 (e : Evidence) :
    review check_fd08311c2ccb_15 e = .matched ↔ confirmed check_fd08311c2ccb_15 e :=
  matched_iff check_fd08311c2ccb_15 e
example : tests check_fd08311c2ccb_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192797037a11097
原文节选
第十三条（节选）　市、区相关专项资金可以对会展业发展给予引导和支持，
对字限定与同案行为核对
-/
def check_cadd6af4b158_13 : Rule :=
  ⟨"市、区相关专项资金", true, .regarding, "会展业发展", "给予", "引导和支持"⟩
theorem rule_cadd6af4b158_13 (e : Evidence) :
    review check_cadd6af4b158_13 e = .matched ↔ confirmed check_cadd6af4b158_13 e :=
  matched_iff check_cadd6af4b158_13 e
example : tests check_cadd6af4b158_13 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第二十一条（节选）　市商务等行政管理部门应当为各类企业在本市举办会展提供许可、审批等方面的指导和服务。
为字限定与同案行为核对
-/
def check_40171d116b14_21 : Rule :=
  ⟨"市商务等行政管理部门", false, .forParty, "各类企业在本市举办会展", "提供", "许可、审批等方面的指导和服务"⟩
theorem rule_40171d116b14_21 (e : Evidence) :
    review check_40171d116b14_21 e = .matched ↔ confirmed check_40171d116b14_21 e :=
  matched_iff check_40171d116b14_21 e
example : tests check_40171d116b14_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e
原文节选
第十七条（节选）　教育部门和工会、共产主义青年团、妇女联合会等人民团体应当对家庭阅读提供指导和支持。
对字限定与同案行为核对
-/
def check_9bfd96fc31c7_17 : Rule :=
  ⟨"教育部门和工会、共产主义青年团、妇女联合会等人民团体", false, .regarding, "家庭阅读", "提供", "指导和支持"⟩
theorem rule_9bfd96fc31c7_17 (e : Evidence) :
    review check_9bfd96fc31c7_17 e = .matched ↔ confirmed check_9bfd96fc31c7_17 e :=
  matched_iff check_9bfd96fc31c7_17 e
example : tests check_9bfd96fc31c7_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第二十四条（节选）　政府出资设立或者扶持的融资担保机构，应当为符合条件的农民专业合作社贷款提供担保服务。
为字限定与同案行为核对
-/
def check_d0155772349b_24 : Rule :=
  ⟨"政府出资设立或者扶持的融资担保机构，", false, .forParty, "符合条件的农民专业合作社贷款", "提供", "担保服务"⟩
theorem rule_d0155772349b_24 (e : Evidence) :
    review check_d0155772349b_24 e = .matched ↔ confirmed check_d0155772349b_24 e :=
  matched_iff check_d0155772349b_24 e
example : tests check_d0155772349b_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5
原文节选
第二十一条（节选）　区人大常委会应当将人大街道工委纳入信息化建设总体安排，
将字限定与同案行为核对
-/
def check_ce5d489fbbe3_21 : Rule :=
  ⟨"区人大常委会", false, .object, "人大街道工委", "纳入", "信息化建设总体安排"⟩
theorem rule_ce5d489fbbe3_21 (e : Evidence) :
    review check_ce5d489fbbe3_21 e = .matched ↔ confirmed check_ce5d489fbbe3_21 e :=
  matched_iff check_ce5d489fbbe3_21 e
example : tests check_ce5d489fbbe3_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第十七条（节选）　单位食堂、餐饮服务经营者应当为相关服务人员提供清洁的口罩等卫生防护用具，
为字限定与同案行为核对
-/
def check_6a6e1f1f0643_17 : Rule :=
  ⟨"单位食堂、餐饮服务经营者", false, .forParty, "相关服务人员", "提供", "清洁的口罩等卫生防护用具"⟩
theorem rule_6a6e1f1f0643_17 (e : Evidence) :
    review check_6a6e1f1f0643_17 e = .matched ↔ confirmed check_6a6e1f1f0643_17 e :=
  matched_iff check_6a6e1f1f0643_17 e
example : tests check_6a6e1f1f0643_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第三十条（节选）　司法鉴定人应当对鉴定过程进行实时记录并签名。
对字限定与同案行为核对
-/
def check_ee98dc9bc782_30 : Rule :=
  ⟨"司法鉴定人", false, .regarding, "鉴定过程", "进行", "实时记录并签名"⟩
theorem rule_ee98dc9bc782_30 (e : Evidence) :
    review check_ee98dc9bc782_30 e = .matched ↔ confirmed check_ee98dc9bc782_30 e :=
  matched_iff check_ee98dc9bc782_30 e
example : tests check_ee98dc9bc782_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第十条（节选）　编制地下空间规划，应当对地下空间建筑基础、人防设施、地下交通、各类管线、各类水井、地源热泵等地下设施利用现状进行分类调查，
对字限定与同案行为核对
-/
def check_d03b7849f840_10 : Rule :=
  ⟨"编制地下空间规划，", false, .regarding, "地下空间建筑基础、人防设施、地下交通、各类管线、各类水井、地源热泵等地下设施利用现状", "进行", "分类调查"⟩
theorem rule_d03b7849f840_10 (e : Evidence) :
    review check_d03b7849f840_10 e = .matched ↔ confirmed check_d03b7849f840_10 e :=
  matched_iff check_d03b7849f840_10 e
example : tests check_d03b7849f840_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第五十二条（节选）　新建、扩建、改建、翻建建筑物、构筑物、道路、管线和城市雕塑等工程，改变建筑物外檐形式，建设单位或者个人应当向城乡规划主管部门申请办理建设工程规划许可证。
向字限定与同案行为核对
-/
def check_c2f1437f4504_52 : Rule :=
  ⟨"新建、扩建、改建、翻建建筑物、构筑物、道路、管线和城市雕塑等工程，改变建筑物外檐形式，建设单位或者个人", false, .toward, "城乡规划主管部门", "申请办理", "建设工程规划许可证"⟩
theorem rule_c2f1437f4504_52 (e : Evidence) :
    review check_c2f1437f4504_52 e = .matched ↔ confirmed check_c2f1437f4504_52 e :=
  matched_iff check_c2f1437f4504_52 e
example : tests check_c2f1437f4504_52 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第三十五条（节选）　学校应当对教师的工作进行定期考核评价，
对字限定与同案行为核对
-/
def check_a5d0d9d206bc_35 : Rule :=
  ⟨"学校", false, .regarding, "教师的工作", "进行", "定期考核评价"⟩
theorem rule_a5d0d9d206bc_35 (e : Evidence) :
    review check_a5d0d9d206bc_35 e = .matched ↔ confirmed check_a5d0d9d206bc_35 e :=
  matched_iff check_a5d0d9d206bc_35 e
example : tests check_a5d0d9d206bc_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第十七条（节选）　依照法律被剥夺政治权利的人编入居民小组，居民委员会应当对他们进行监督和教育。
对字限定与同案行为核对
-/
def check_20c636b1e497_17 : Rule :=
  ⟨"依照法律被剥夺政治权利的人编入居民小组，居民委员会", false, .regarding, "他们", "进行", "监督和教育"⟩
theorem rule_20c636b1e497_17 (e : Evidence) :
    review check_20c636b1e497_17 e = .matched ↔ confirmed check_20c636b1e497_17 e :=
  matched_iff check_20c636b1e497_17 e
example : tests check_20c636b1e497_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第三十二条（节选）　在采伐限额编制单位内，人工商品林采伐限额本年节余需要结转下年使用的，应当向林业行政主管部门提出申请，
向字限定与同案行为核对
-/
def check_2e2c415bb730_32 : Rule :=
  ⟨"在采伐限额编制单位内，人工商品林采伐限额本年节余需要结转下年使用的，", false, .toward, "林业行政主管部门", "提出", "申请"⟩
theorem rule_2e2c415bb730_32 (e : Evidence) :
    review check_2e2c415bb730_32 e = .matched ↔ confirmed check_2e2c415bb730_32 e :=
  matched_iff check_2e2c415bb730_32 e
example : tests check_2e2c415bb730_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第十八条（节选）　未成年人的父母或者其他监护人应当与学校、幼儿园、婴幼儿照护服务机构主动沟通、密切配合，
与字限定与同案行为核对
-/
def check_c3fd5a83cc88_18 : Rule :=
  ⟨"未成年人的父母或者其他监护人", false, .withParty, "学校、幼儿园、婴幼儿照护服务机构主动沟通、密切", "配合", ""⟩
theorem rule_c3fd5a83cc88_18 (e : Evidence) :
    review check_c3fd5a83cc88_18 e = .matched ↔ confirmed check_c3fd5a83cc88_18 e :=
  matched_iff check_c3fd5a83cc88_18 e
example : tests check_c3fd5a83cc88_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文节选
第二十五条（节选）　用人单位应当为工会劳动法律监督委员会依法履职提供必要的条件，
为字限定与同案行为核对
-/
def check_6583d99f1c45_25 : Rule :=
  ⟨"用人单位", false, .forParty, "工会劳动法律监督委员会依法履职", "提供", "必要的条件"⟩
theorem rule_6583d99f1c45_25 (e : Evidence) :
    review check_6583d99f1c45_25 e = .matched ↔ confirmed check_6583d99f1c45_25 e :=
  matched_iff check_6583d99f1c45_25 e
example : tests check_6583d99f1c45_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市市场主体登记管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6c10eaea0429
原文节选
第五条（节选）　市市场监督管理部门应当与北京市、河北省等地市场监督管理部门加强登记管理业务协作，
与字限定与同案行为核对
-/
def check_7ca75783b055_5 : Rule :=
  ⟨"市市场监督管理部门", false, .withParty, "北京市、河北省等地市场监督管理部门", "加强", "登记管理业务协作"⟩
theorem rule_7ca75783b055_5 (e : Evidence) :
    review check_7ca75783b055_5 e = .matched ↔ confirmed check_7ca75783b055_5 e :=
  matched_iff check_7ca75783b055_5 e
example : tests check_7ca75783b055_5 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第二十一条（节选）　建设工程交易市场的管理服务机构应当为建设工程发包、承包、分包交易活动的各方当事人提供设施齐全的场所和规范的服务；
为字限定与同案行为核对
-/
def check_11269947277d_21 : Rule :=
  ⟨"建设工程交易市场的管理服务机构", false, .forParty, "建设工程发包、承包、分包交易活动的各方当事人", "提供", "设施齐全的场所和规范的服务"⟩
theorem rule_11269947277d_21 (e : Evidence) :
    review check_11269947277d_21 e = .matched ↔ confirmed check_11269947277d_21 e :=
  matched_iff check_11269947277d_21 e
example : tests check_11269947277d_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第十条（节选）　本市志愿服务信息平台应当为志愿者自行注册提供便利。
为字限定与同案行为核对
-/
def check_b53dc4842997_10 : Rule :=
  ⟨"本市志愿服务信息平台", false, .forParty, "志愿者自行注册", "提供", "便利"⟩
theorem rule_b53dc4842997_10 (e : Evidence) :
    review check_b53dc4842997_10 e = .matched ↔ confirmed check_b53dc4842997_10 e :=
  matched_iff check_b53dc4842997_10 e
example : tests check_b53dc4842997_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第七条（节选）　房屋所有人、使用人需要改变整幢楼房用途的，应当向房屋所在地的区、县房屋安全使用行政主管部门备案，
向字限定与同案行为核对
-/
def check_e762b438bbcc_7 : Rule :=
  ⟨"房屋所有人、使用人需要改变整幢楼房用途的，", false, .toward, "房屋所在地的区、县房屋安全使用行政主管部门", "备案", ""⟩
theorem rule_e762b438bbcc_7 (e : Evidence) :
    review check_e762b438bbcc_7 e = .matched ↔ confirmed check_e762b438bbcc_7 e :=
  matched_iff check_e762b438bbcc_7 e
example : tests check_e762b438bbcc_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8eacbcbc20c5
原文节选
第十四条（节选）　教育督导委员会按照分工，应当对本行政区域内的学校每三年实施一次综合督导；
对字限定与同案行为核对
-/
def check_3335d2aa1361_14 : Rule :=
  ⟨"教育督导委员会按照分工，", false, .regarding, "本行政区域内的学校每三年", "实施", "一次综合督导"⟩
theorem rule_3335d2aa1361_14 (e : Evidence) :
    review check_3335d2aa1361_14 e = .matched ↔ confirmed check_3335d2aa1361_14 e :=
  matched_iff check_3335d2aa1361_14 e
example : tests check_3335d2aa1361_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8eacbcbc20c5
原文节选
第十九条（节选）　市、区人民政府或者有关部门，应当将督导报告作为教育决策和对被督导单位及其主要负责人考核、奖惩的重要依据。
将字限定与同案行为核对
-/
def check_3335d2aa1361_19 : Rule :=
  ⟨"市、区人民政府或者有关部门，", false, .object, "督导报告", "作为", "教育决策和对被督导单位及其主要负责人考核、奖惩的重要依据"⟩
theorem rule_3335d2aa1361_19 (e : Evidence) :
    review check_3335d2aa1361_19 e = .matched ↔ confirmed check_3335d2aa1361_19 e :=
  matched_iff check_3335d2aa1361_19 e
example : tests check_3335d2aa1361_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第十六条（节选）　使用无线电台（站）的单位或者个人应当对无线电台（站）进行定期检查和维护，
对字限定与同案行为核对
-/
def check_a9f4e770646b_16 : Rule :=
  ⟨"使用无线电台（站）的单位或者个人", false, .regarding, "无线电台（站）", "进行", "定期检查和维护"⟩
theorem rule_a9f4e770646b_16 (e : Evidence) :
    review check_a9f4e770646b_16 e = .matched ↔ confirmed check_a9f4e770646b_16 e :=
  matched_iff check_a9f4e770646b_16 e
example : tests check_a9f4e770646b_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第十四条（节选）　未成年人的父母或者其他监护人应当为未成年人提供安全的家庭生活环境，
为字限定与同案行为核对
-/
def check_e3984df81cb9_14 : Rule :=
  ⟨"未成年人的父母或者其他监护人", false, .forParty, "未成年人", "提供", "安全的家庭生活环境"⟩
theorem rule_e3984df81cb9_14 (e : Evidence) :
    review check_e3984df81cb9_14 e = .matched ↔ confirmed check_e3984df81cb9_14 e :=
  matched_iff check_e3984df81cb9_14 e
example : tests check_e3984df81cb9_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第四十八条（节选）　开展未成年人照护服务的机构和组织，应当对相关的从业人员进行岗前培训、监督管理，
对字限定与同案行为核对
-/
def check_e3984df81cb9_48 : Rule :=
  ⟨"开展未成年人照护服务的机构和组织，", false, .regarding, "相关的从业人员", "进行", "岗前培训、监督管理"⟩
theorem rule_e3984df81cb9_48 (e : Evidence) :
    review check_e3984df81cb9_48 e = .matched ↔ confirmed check_e3984df81cb9_48 e :=
  matched_iff check_e3984df81cb9_48 e
example : tests check_e3984df81cb9_48 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第四十四条（节选）　档案馆应当对重要电子档案进行异地备份，
对字限定与同案行为核对
-/
def check_a01d2347a516_44 : Rule :=
  ⟨"档案馆", false, .regarding, "重要电子档案", "进行", "异地备份"⟩
theorem rule_a01d2347a516_44 (e : Evidence) :
    review check_a01d2347a516_44 e = .matched ↔ confirmed check_a01d2347a516_44 e :=
  matched_iff check_a01d2347a516_44 e
example : tests check_a01d2347a516_44 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第五十条（节选）　档案主管部门应当与其他相关主管部门建立执法协作机制，
与字限定与同案行为核对
-/
def check_a01d2347a516_50 : Rule :=
  ⟨"档案主管部门", false, .withParty, "其他相关主管部门", "建立", "执法协作机制"⟩
theorem rule_a01d2347a516_50 (e : Evidence) :
    review check_a01d2347a516_50 e = .matched ↔ confirmed check_a01d2347a516_50 e :=
  matched_iff check_a01d2347a516_50 e
example : tests check_a01d2347a516_50 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《天津市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a
原文节选
第二十七条（节选）　市和区气象主管机构应当为气候资源开发利用项目的设计、勘察选址、建设和运行提供探测、评估和预报等技术指导服务。
为字限定与同案行为核对
-/
def check_b1d0296d60e2_27 : Rule :=
  ⟨"市和区气象主管机构", false, .forParty, "气候资源开发利用项目的设计、勘察选址、建设和运行", "提供", "探测、评估和预报等技术指导服务"⟩
theorem rule_b1d0296d60e2_27 (e : Evidence) :
    review check_b1d0296d60e2_27 e = .matched ↔ confirmed check_b1d0296d60e2_27 e :=
  matched_iff check_b1d0296d60e2_27 e
example : tests check_b1d0296d60e2_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第三十八条（节选）　市规划资源部门应当对测绘单位实行信用管理，
对字限定与同案行为核对
-/
def check_fdd73ddfb5d6_38 : Rule :=
  ⟨"市规划资源部门", false, .regarding, "测绘单位", "实行", "信用管理"⟩
theorem rule_fdd73ddfb5d6_38 (e : Evidence) :
    review check_fdd73ddfb5d6_38 e = .matched ↔ confirmed check_fdd73ddfb5d6_38 e :=
  matched_iff check_fdd73ddfb5d6_38 e
example : tests check_fdd73ddfb5d6_38 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第十六条（节选）　从事远洋渔业生产或者到周边国家协定水域从事渔业生产的，应当向市渔业主管部门提出申请，
向字限定与同案行为核对
-/
def check_d30e0f7c973c_16 : Rule :=
  ⟨"从事远洋渔业生产或者到周边国家协定水域从事渔业生产的，", false, .toward, "市渔业主管部门", "提出", "申请"⟩
theorem rule_d30e0f7c973c_16 (e : Evidence) :
    review check_d30e0f7c973c_16 e = .matched ↔ confirmed check_d30e0f7c973c_16 e :=
  matched_iff check_d30e0f7c973c_16 e
example : tests check_d30e0f7c973c_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第四十五条（节选）　物业服务企业在承接新建物业项目时，应当对物业管理区域内的房屋及其附属设施设备的共有部分进行查验，
对字限定与同案行为核对
-/
def check_d020bc3e5b24_45 : Rule :=
  ⟨"物业服务企业在承接新建物业项目时，", false, .regarding, "物业管理区域内的房屋及其附属设施设备的共有部分", "进行", "查验"⟩
theorem rule_d020bc3e5b24_45 (e : Evidence) :
    review check_d020bc3e5b24_45 e = .matched ↔ confirmed check_d020bc3e5b24_45 e :=
  matched_iff check_d020bc3e5b24_45 e
example : tests check_d020bc3e5b24_45 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第十六条（节选）　生态环境监测机构应当对其监测数据的真实性、准确性负责。
对字限定与同案行为核对
-/
def check_bff3b40f8659_16 : Rule :=
  ⟨"生态环境监测机构", false, .regarding, "其监测数据的真实性、准确性", "负责", ""⟩
theorem rule_bff3b40f8659_16 (e : Evidence) :
    review check_bff3b40f8659_16 e = .matched ↔ confirmed check_bff3b40f8659_16 e :=
  matched_iff check_bff3b40f8659_16 e
example : tests check_bff3b40f8659_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第三十一条（节选）　公共研究开发平台和科学技术中介、创新创业服务机构应当为中小企业的技术创新提供服务。
为字限定与同案行为核对
-/
def check_31d3ab42cd18_31 : Rule :=
  ⟨"公共研究开发平台和科学技术中介、创新创业服务机构", false, .forParty, "中小企业的技术创新", "提供", "服务"⟩
theorem rule_31d3ab42cd18_31 (e : Evidence) :
    review check_31d3ab42cd18_31 e = .matched ↔ confirmed check_31d3ab42cd18_31 e :=
  matched_iff check_31d3ab42cd18_31 e
example : tests check_31d3ab42cd18_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第三十七条（节选）　单位或者个人可以与绿地养护管理责任单位签订自愿认养协议，
与字限定与同案行为核对
-/
def check_99faa2112e8c_37 : Rule :=
  ⟨"单位或者个人", true, .withParty, "绿地养护管理责任单位", "签订", "自愿认养协议"⟩
theorem rule_99faa2112e8c_37 (e : Evidence) :
    review check_99faa2112e8c_37 e = .matched ↔ confirmed check_99faa2112e8c_37 e :=
  matched_iff check_99faa2112e8c_37 e
example : tests check_99faa2112e8c_37 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第十二条（节选）　市和区、县节能行政主管部门应当对下一级人民政府及本级人民政府有关部门节能工作进行指导监督，
对字限定与同案行为核对
-/
def check_bd5974a5473a_12 : Rule :=
  ⟨"市和区、县节能行政主管部门", false, .regarding, "下一级人民政府及本级人民政府有关部门节能工作", "进行", "指导监督"⟩
theorem rule_bd5974a5473a_12 (e : Evidence) :
    review check_bd5974a5473a_12 e = .matched ↔ confirmed check_bd5974a5473a_12 e :=
  matched_iff check_bd5974a5473a_12 e
example : tests check_bd5974a5473a_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第六条（节选）　市、区人民代表大会有关专门委员会依法开展监督工作，可以对相关领域部门预算草案、相关重点支出和重大投资项目、有关转移支付资金和政策开展调查研究，
对字限定与同案行为核对
-/
def check_83d7a4b95db2_6 : Rule :=
  ⟨"市、区人民代表大会有关专门委员会依法开展监督工作，", true, .regarding, "相关领域部门预算草案、相关重点支出和重大投资项目、有关转移支付资金和政策", "开展", "调查研究"⟩
theorem rule_83d7a4b95db2_6 (e : Evidence) :
    review check_83d7a4b95db2_6 e = .matched ↔ confirmed check_83d7a4b95db2_6 e :=
  matched_iff check_83d7a4b95db2_6 e
example : tests check_83d7a4b95db2_6 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第三十四条（节选）　对有严重不良行为的未成年人，未成年人的父母或者其他监护人、所在学校无力管教或者管教无效的，可以向教育行政部门提出申请，
向字限定与同案行为核对
-/
def check_7748fcb17c58_34 : Rule :=
  ⟨"对有严重不良行为的未成年人，未成年人的父母或者其他监护人、所在学校无力管教或者管教无效的，", true, .toward, "教育行政部门", "提出", "申请"⟩
theorem rule_7748fcb17c58_34 (e : Evidence) :
    review check_7748fcb17c58_34 e = .matched ↔ confirmed check_7748fcb17c58_34 e :=
  matched_iff check_7748fcb17c58_34 e
example : tests check_7748fcb17c58_34 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
