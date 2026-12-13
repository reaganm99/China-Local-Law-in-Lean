import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第二十九条（节选）　义乌试验区可以与国内外高等院校、科研院所开展国际贸易相关的合作办学，
与字限定与同案行为核对
-/
def check_f257573178d3_29 : Rule :=
  ⟨"义乌试验区", true, .withParty, "国内外高等院校、科研院所", "开展", "国际贸易相关的合作办学"⟩
theorem rule_f257573178d3_29 (e : Evidence) :
    review check_f257573178d3_29 e = .matched ↔ confirmed check_f257573178d3_29 e :=
  matched_iff check_f257573178d3_29 e
example : tests check_f257573178d3_29 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第十四条（节选）　主席团常务主席可以对属于主席团职权范围内的事项向主席团提出建议，
对字限定与同案行为核对
-/
def check_c378060d1ceb_14 : Rule :=
  ⟨"主席团常务主席", true, .regarding, "属于主席团职权范围内的事项向主席团", "提出", "建议"⟩
theorem rule_c378060d1ceb_14 (e : Evidence) :
    review check_c378060d1ceb_14 e = .matched ↔ confirmed check_c378060d1ceb_14 e :=
  matched_iff check_c378060d1ceb_14 e
example : tests check_c378060d1ceb_14 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第二十五条（节选）　主席团、省人民代表大会常务委员会、省人民代表大会各专门委员会、省人民政府或者代表十人以上联名，可以向省人民代表大会提出属于省人民代表大会职权范围内的议案。
向字限定与同案行为核对
-/
def check_c378060d1ceb_25 : Rule :=
  ⟨"主席团、省人民代表大会常务委员会、省人民代表大会各专门委员会、省人民政府或者代表十人以上联名，", true, .toward, "省人民代表大会", "提出", "属于省人民代表大会职权范围内的议案"⟩
theorem rule_c378060d1ceb_25 (e : Evidence) :
    review check_c378060d1ceb_25 e = .matched ↔ confirmed check_c378060d1ceb_25 e :=
  matched_iff check_c378060d1ceb_25 e
example : tests check_c378060d1ceb_25 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第五十一条（节选）　省人民代表大会常务委员会组成人员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长和省人民检察院检察长，可以向省人民代表大会提出辞职请求，
向字限定与同案行为核对
-/
def check_c378060d1ceb_51 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长和省人民检察院检察长，", true, .toward, "省人民代表大会", "提出", "辞职请求"⟩
theorem rule_c378060d1ceb_51 (e : Evidence) :
    review check_c378060d1ceb_51 e = .matched ↔ confirmed check_c378060d1ceb_51 e :=
  matched_iff check_c378060d1ceb_51 e
example : tests check_c378060d1ceb_51 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《浙江省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98
原文节选
第二十六条（节选）　文化、文物等部门应当对非国有图书馆、博物馆、美术馆、艺术馆等提供业务指导和帮助。
对字限定与同案行为核对
-/
def check_32640ccc1c9a_26 : Rule :=
  ⟨"文化、文物等部门", false, .regarding, "非国有图书馆、博物馆、美术馆、艺术馆等", "提供", "业务指导和帮助"⟩
theorem rule_32640ccc1c9a_26 (e : Evidence) :
    review check_32640ccc1c9a_26 e = .matched ↔ confirmed check_32640ccc1c9a_26 e :=
  matched_iff check_32640ccc1c9a_26 e
example : tests check_32640ccc1c9a_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第十四条（节选）　单位和个人经营或者使用农村集体资产的，应当与村集体经济组织签订书面合同，
与字限定与同案行为核对
-/
def check_5d5bd3105c82_14 : Rule :=
  ⟨"单位和个人经营或者使用农村集体资产的，", false, .withParty, "村集体经济组织", "签订", "书面合同"⟩
theorem rule_5d5bd3105c82_14 (e : Evidence) :
    review check_5d5bd3105c82_14 e = .matched ↔ confirmed check_5d5bd3105c82_14 e :=
  matched_iff check_5d5bd3105c82_14 e
example : tests check_5d5bd3105c82_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《浙江省台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9abfa3a1f7e
原文节选
第十一条（节选）　县级以上人民政府及有关部门应当为台湾青年创业就业提供政策解读、创业就业项目推荐、培训教育等服务，
为字限定与同案行为核对
-/
def check_68e78f9bb642_11 : Rule :=
  ⟨"县级以上人民政府及有关部门", false, .forParty, "台湾青年创业就业", "提供", "政策解读、创业就业项目推荐、培训教育等服务"⟩
theorem rule_68e78f9bb642_11 (e : Evidence) :
    review check_68e78f9bb642_11 e = .matched ↔ confirmed check_68e78f9bb642_11 e :=
  matched_iff check_68e78f9bb642_11 e
example : tests check_68e78f9bb642_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第三十条（节选）　省人民代表大会各专门委员会可以向常务委员会提出地方性法规案，
向字限定与同案行为核对
-/
def check_c36d7bfedabb_30 : Rule :=
  ⟨"省人民代表大会各专门委员会", true, .toward, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_c36d7bfedabb_30 (e : Evidence) :
    review check_c36d7bfedabb_30 e = .matched ↔ confirmed check_c36d7bfedabb_30 e :=
  matched_iff check_c36d7bfedabb_30 e
example : tests check_c36d7bfedabb_30 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第九十三条（节选）　省人民代表大会常务委员会法制工作委员会可以对省的地方性法规有关具体问题的询问进行研究后予以答复，
对字限定与同案行为核对
-/
def check_c36d7bfedabb_93 : Rule :=
  ⟨"省人民代表大会常务委员会法制工作委员会", true, .regarding, "省的地方性法规有关具体问题的询问", "进行", "研究后予以答复"⟩
theorem rule_c36d7bfedabb_93 (e : Evidence) :
    review check_c36d7bfedabb_93 e = .matched ↔ confirmed check_c36d7bfedabb_93 e :=
  matched_iff check_c36d7bfedabb_93 e
example : tests check_c36d7bfedabb_93 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第四十条（节选）　乡、民族乡、镇人民代表大会主席团或者县级人民代表大会常务委员会街道工作委员会，应当为本辖区内的各级人民代表大会代表执行代表职务提供服务保障。
为字限定与同案行为核对
-/
def check_476f77a6b93b_40 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会主席团或者县级人民代表大会常务委员会街道工作委员会，", false, .forParty, "本辖区内的各级人民代表大会代表执行代表职务", "提供", "服务保障"⟩
theorem rule_476f77a6b93b_40 (e : Evidence) :
    review check_476f77a6b93b_40 e = .matched ↔ confirmed check_476f77a6b93b_40 e :=
  matched_iff check_476f77a6b93b_40 e
example : tests check_476f77a6b93b_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第二十九条（节选）　县级以上人民政府农业、林业行政主管部门和乡（镇）人民政府应当为土地承包经营权流转创造条件，
为字限定与同案行为核对
-/
def check_368ae3638870_29 : Rule :=
  ⟨"县级以上人民政府农业、林业行政主管部门和乡（镇）人民政府", false, .forParty, "土地承包经营权流转", "创造", "条件"⟩
theorem rule_368ae3638870_29 (e : Evidence) :
    review check_368ae3638870_29 e = .matched ↔ confirmed check_368ae3638870_29 e :=
  matched_iff check_368ae3638870_29 e
example : tests check_368ae3638870_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第四十条（节选）　当事人不愿协商、调解或者协商、调解不成的，可以向农村土地承包纠纷仲裁委员会申请仲裁，
向字限定与同案行为核对
-/
def check_368ae3638870_40 : Rule :=
  ⟨"当事人不愿协商、调解或者协商、调解不成的，", true, .toward, "农村土地承包纠纷仲裁委员会", "申请", "仲裁"⟩
theorem rule_368ae3638870_40 (e : Evidence) :
    review check_368ae3638870_40 e = .matched ↔ confirmed check_368ae3638870_40 e :=
  matched_iff check_368ae3638870_40 e
example : tests check_368ae3638870_40 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第三十二条（节选）　有关主管机关、单位应当对本行业、本系统的审计整改工作加强监督指导，
对字限定与同案行为核对
-/
def check_0c47ceb99515_32 : Rule :=
  ⟨"有关主管机关、单位", false, .regarding, "本行业、本系统的审计整改工作", "加强", "监督指导"⟩
theorem rule_0c47ceb99515_32 (e : Evidence) :
    review check_0c47ceb99515_32 e = .matched ↔ confirmed check_0c47ceb99515_32 e :=
  matched_iff check_0c47ceb99515_32 e
example : tests check_0c47ceb99515_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第九条（节选）　工程勘察设计人员可以对其他单位工程勘察设计的技术问题提供咨询，
对字限定与同案行为核对
-/
def check_9a4dde59e5ff_9 : Rule :=
  ⟨"工程勘察设计人员", true, .regarding, "其他单位工程勘察设计的技术问题", "提供", "咨询"⟩
theorem rule_9a4dde59e5ff_9 (e : Evidence) :
    review check_9a4dde59e5ff_9 e = .matched ↔ confirmed check_9a4dde59e5ff_9 e :=
  matched_iff check_9a4dde59e5ff_9 e
example : tests check_9a4dde59e5ff_9 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第十条（节选）　未成年人的父母或者其他监护人应当对未成年人开展交通出行、健康上网和防欺凌、防溺水、防诈骗、防拐卖、防性侵、防性骚扰等方面的安全知识教育，
对字限定与同案行为核对
-/
def check_ccccba7c81f0_10 : Rule :=
  ⟨"未成年人的父母或者其他监护人", false, .regarding, "未成年人", "开展", "交通出行、健康上网和防欺凌、防溺水、防诈骗、防拐卖、防性侵、防性骚扰等方面的安全知识教育"⟩
theorem rule_ccccba7c81f0_10 (e : Evidence) :
    review check_ccccba7c81f0_10 e = .matched ↔ confirmed check_ccccba7c81f0_10 e :=
  matched_iff check_ccccba7c81f0_10 e
example : tests check_ccccba7c81f0_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第五十条（节选）　对不适合普通中学、中等职业学校教育的未成年学生，其父母或者其他监护人可以向教育行政部门提出申请，
向字限定与同案行为核对
-/
def check_ccccba7c81f0_50 : Rule :=
  ⟨"对不适合普通中学、中等职业学校教育的未成年学生，其父母或者其他监护人", true, .toward, "教育行政部门", "提出", "申请"⟩
theorem rule_ccccba7c81f0_50 (e : Evidence) :
    review check_ccccba7c81f0_50 e = .matched ↔ confirmed check_ccccba7c81f0_50 e :=
  matched_iff check_ccccba7c81f0_50 e
example : tests check_ccccba7c81f0_50 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文节选
第十五条（节选）　气象主管机构应当为保险机构发展天气指数保险、巨灾保险等提供必要的技术支持。
为字限定与同案行为核对
-/
def check_97c2d006f5e4_15 : Rule :=
  ⟨"气象主管机构", false, .forParty, "保险机构发展天气指数保险、巨灾保险等", "提供", "必要的技术支持"⟩
theorem rule_97c2d006f5e4_15 (e : Evidence) :
    review check_97c2d006f5e4_15 e = .matched ↔ confirmed check_97c2d006f5e4_15 e :=
  matched_iff check_97c2d006f5e4_15 e
example : tests check_97c2d006f5e4_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文节选
第二十三条（节选）　人民法院应当对法律援助案件的受援人先行作出缓收案件受理费及其他诉讼费的决定，
对字限定与同案行为核对
-/
def check_8bd008931384_23 : Rule :=
  ⟨"人民法院", false, .regarding, "法律援助案件的受援人先行", "作出", "缓收案件受理费及其他诉讼费的决定"⟩
theorem rule_8bd008931384_23 (e : Evidence) :
    review check_8bd008931384_23 e = .matched ↔ confirmed check_8bd008931384_23 e :=
  matched_iff check_8bd008931384_23 e
example : tests check_8bd008931384_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第十六条（节选）　根据国务院海洋主管部门批准的区域用海规划实施海域成片开发建设的，组织实施区域用海规划的人民政府或者其委托单位可以对依法取得海域使用权的用海项目整体实施填海、围海工程。
对字限定与同案行为核对
-/
def check_9f30a973ea2c_16 : Rule :=
  ⟨"根据国务院海洋主管部门批准的区域用海规划实施海域成片开发建设的，组织实施区域用海规划的人民政府或者其委托单位", true, .regarding, "依法取得海域使用权的用海项目整体", "实施", "填海、围海工程"⟩
theorem rule_9f30a973ea2c_16 (e : Evidence) :
    review check_9f30a973ea2c_16 e = .matched ↔ confirmed check_9f30a973ea2c_16 e :=
  matched_iff check_9f30a973ea2c_16 e
example : tests check_9f30a973ea2c_16 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第三十条（节选）　省人民政府应当与周边省、直辖市建立生态环境保护协作机制，
与字限定与同案行为核对
-/
def check_2f965052cd82_30 : Rule :=
  ⟨"省人民政府", false, .withParty, "周边省、直辖市", "建立", "生态环境保护协作机制"⟩
theorem rule_2f965052cd82_30 (e : Evidence) :
    review check_2f965052cd82_30 e = .matched ↔ confirmed check_2f965052cd82_30 e :=
  matched_iff check_2f965052cd82_30 e
example : tests check_2f965052cd82_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第四十五条（节选）　对从事技术开发和成果转化的科学技术人员，县级以上人民政府及其有关部门和用人单位应当将科技成果转化情况作为职称评聘、岗位聘用、项目申报和成果奖励的重要依据。
将字限定与同案行为核对
-/
def check_84498656d85e_45 : Rule :=
  ⟨"对从事技术开发和成果转化的科学技术人员，县级以上人民政府及其有关部门和用人单位", false, .object, "科技成果转化情况", "作为", "职称评聘、岗位聘用、项目申报和成果奖励的重要依据"⟩
theorem rule_84498656d85e_45 (e : Evidence) :
    review check_84498656d85e_45 e = .matched ↔ confirmed check_84498656d85e_45 e :=
  matched_iff check_84498656d85e_45 e
example : tests check_84498656d85e_45 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第二十七条（节选）　文化旅游、市场监督管理等部门应当对公共场所放置安全套、设置安全套自动售套机的工作加强指导和管理，
对字限定与同案行为核对
-/
def check_c27d52a2c860_27 : Rule :=
  ⟨"文化旅游、市场监督管理等部门", false, .regarding, "公共场所放置安全套、设置安全套自动售套机的工作", "加强", "指导和管理"⟩
theorem rule_c27d52a2c860_27 (e : Evidence) :
    review check_c27d52a2c860_27 e = .matched ↔ confirmed check_c27d52a2c860_27 e :=
  matched_iff check_c27d52a2c860_27 e
example : tests check_c27d52a2c860_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
