import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第二十七条（节选）　鼓励餐饮经营者提供合理分量饭菜，增加小份菜品，并且为消费者打包剩余食品提供便利。
政策表述与事项
-/
def check_1cbc7a1b3f49_27 : Rule := ⟨"", [.encourage], .none, "餐饮经营者提供合理分量饭菜，增加小份菜品，并且为消费者打包剩余食品提供便利"⟩
theorem rule_1cbc7a1b3f49_27 (e : Evidence) (cs : List Claim) :
    review check_1cbc7a1b3f49_27 e cs = .matchesText ↔ applies check_1cbc7a1b3f49_27 e cs :=
  matches_iff check_1cbc7a1b3f49_27 e cs
example : tests check_1cbc7a1b3f49_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第六十二条（节选）　支持环境卫生、循环经济、物业服务、旅游旅馆、餐饮烹饪、家政服务、商业零售等相关行业协会制定行业自律规范，开展行业培训，共同参与和推进生活垃圾治理工作。
政策表述与事项
-/
def check_1cbc7a1b3f49_62 : Rule := ⟨"", [.support], .none, "环境卫生、循环经济、物业服务、旅游旅馆、餐饮烹饪、家政服务、商业零售等相关行业协会制定行业自律规范，开展行业培训，共同参与和推进生活垃圾治理工作"⟩
theorem rule_1cbc7a1b3f49_62 (e : Evidence) (cs : List Claim) :
    review check_1cbc7a1b3f49_62 e cs = .matchesText ↔ applies check_1cbc7a1b3f49_62 e cs :=
  matches_iff check_1cbc7a1b3f49_62 e cs
example : tests check_1cbc7a1b3f49_62 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第四条（节选）　本市倡导尊重知识、崇尚创新、诚信守法、公平竞争的知识产权文化理念，加强知识普及和文化宣传，增强全社会知识产权保护意识，营造有利于促进知识产权高质量发展的人文社会环境。
政策表述与事项
-/
def check_37cf4ece56e5_4 : Rule := ⟨"本市", [.advocate], .none, "尊重知识、崇尚创新、诚信守法、公平竞争的知识产权文化理念，加强知识普及和文化宣传，增强全社会知识产权保护意识，营造有利于促进知识产权高质量发展的人文社会环境"⟩
theorem rule_37cf4ece56e5_4 (e : Evidence) (cs : List Claim) :
    review check_37cf4ece56e5_4 e cs = .matchesText ↔ applies check_37cf4ece56e5_4 e cs :=
  matches_iff check_37cf4ece56e5_4 e cs
example : tests check_37cf4ece56e5_4 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第三十一条（节选）　鼓励市场主体在交易、投资、合作等市场活动中，作出不侵犯他人知识产权的承诺，并约定违反相应承诺的责任。
政策表述与事项
-/
def check_37cf4ece56e5_31 : Rule := ⟨"", [.encourage], .none, "市场主体在交易、投资、合作等市场活动中，作出不侵犯他人知识产权的承诺，并约定违反相应承诺的责任"⟩
theorem rule_37cf4ece56e5_31 (e : Evidence) (cs : List Claim) :
    review check_37cf4ece56e5_31 e cs = .matchesText ↔ applies check_37cf4ece56e5_31 e cs :=
  matches_iff check_37cf4ece56e5_31 e cs
example : tests check_37cf4ece56e5_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第三十六条（节选）　支持企业、高等院校、科研机构等成立产业知识产权联盟，构建专利池，提高专利创造、运用、保护和管理的能力。
政策表述与事项
-/
def check_37cf4ece56e5_36 : Rule := ⟨"", [.support], .none, "企业、高等院校、科研机构等成立产业知识产权联盟，构建专利池，提高专利创造、运用、保护和管理的能力"⟩
theorem rule_37cf4ece56e5_36 (e : Evidence) (cs : List Claim) :
    review check_37cf4ece56e5_36 e cs = .matchesText ↔ applies check_37cf4ece56e5_36 e cs :=
  matches_iff check_37cf4ece56e5_36 e cs
example : tests check_37cf4ece56e5_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第三十七条（节选）　支持版权产业发展，建立数字出版精品库。
政策表述与事项
-/
def check_37cf4ece56e5_37 : Rule := ⟨"", [.support], .none, "版权产业发展，建立数字出版精品库"⟩
theorem rule_37cf4ece56e5_37 (e : Evidence) (cs : List Claim) :
    review check_37cf4ece56e5_37 e cs = .matchesText ↔ applies check_37cf4ece56e5_37 e cs :=
  matches_iff check_37cf4ece56e5_37 e cs
example : tests check_37cf4ece56e5_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第四十条（节选）　支持企业、高等院校、科研机构加强知识产权管理机构建设，建立健全覆盖全类型、全流程的知识产权管理制度，促进知识产权与科技创新、成果转化、产业发展的融合。
政策表述与事项
-/
def check_37cf4ece56e5_40 : Rule := ⟨"", [.support], .none, "企业、高等院校、科研机构加强知识产权管理机构建设，建立健全覆盖全类型、全流程的知识产权管理制度，促进知识产权与科技创新、成果转化、产业发展的融合"⟩
theorem rule_37cf4ece56e5_40 (e : Evidence) (cs : List Claim) :
    review check_37cf4ece56e5_40 e cs = .matchesText ↔ applies check_37cf4ece56e5_40 e cs :=
  matches_iff check_37cf4ece56e5_40 e cs
example : tests check_37cf4ece56e5_40 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第四十一条（节选）　支持评估机构、知识产权服务机构等探索符合知识产权特点的评估方法，开展知识产权价值评估服务，为知识产权质押融资等金融活动提供参考。
政策表述与事项
-/
def check_37cf4ece56e5_41 : Rule := ⟨"", [.support], .none, "评估机构、知识产权服务机构等探索符合知识产权特点的评估方法，开展知识产权价值评估服务，为知识产权质押融资等金融活动提供参考"⟩
theorem rule_37cf4ece56e5_41 (e : Evidence) (cs : List Claim) :
    review check_37cf4ece56e5_41 e cs = .matchesText ↔ applies check_37cf4ece56e5_41 e cs :=
  matches_iff check_37cf4ece56e5_41 e cs
example : tests check_37cf4ece56e5_41 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第四十三条（节选）　鼓励市场主体设立股权投资基金，投资战略性新兴产业领域现有核心知识产权、具有行业前景和技术趋势的前沿技术。
政策表述与事项
-/
def check_37cf4ece56e5_43 : Rule := ⟨"", [.encourage], .none, "市场主体设立股权投资基金，投资战略性新兴产业领域现有核心知识产权、具有行业前景和技术趋势的前沿技术"⟩
theorem rule_37cf4ece56e5_43 (e : Evidence) (cs : List Claim) :
    review check_37cf4ece56e5_43 e cs = .matchesText ↔ applies check_37cf4ece56e5_43 e cs :=
  matches_iff check_37cf4ece56e5_43 e cs
example : tests check_37cf4ece56e5_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第四十八条（节选）　鼓励高等院校加强知识产权人才培养，开设知识产权相关专业和课程，开展知识产权学历教育，培养复合型、应用型、国际化知识产权人才。
政策表述与事项
-/
def check_37cf4ece56e5_48 : Rule := ⟨"", [.encourage], .none, "高等院校加强知识产权人才培养，开设知识产权相关专业和课程，开展知识产权学历教育，培养复合型、应用型、国际化知识产权人才"⟩
theorem rule_37cf4ece56e5_48 (e : Evidence) (cs : List Claim) :
    review check_37cf4ece56e5_48 e cs = .matchesText ↔ applies check_37cf4ece56e5_48 e cs :=
  matches_iff check_37cf4ece56e5_48 e cs
example : tests check_37cf4ece56e5_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第五十三条（节选）　支持仲裁机构加强知识产权纠纷仲裁服务能力建设，为当事人提供专业、优质、高效的仲裁服务。
政策表述与事项
-/
def check_37cf4ece56e5_53 : Rule := ⟨"", [.support], .none, "仲裁机构加强知识产权纠纷仲裁服务能力建设，为当事人提供专业、优质、高效的仲裁服务"⟩
theorem rule_37cf4ece56e5_53 (e : Evidence) (cs : List Claim) :
    review check_37cf4ece56e5_53 e cs = .matchesText ↔ applies check_37cf4ece56e5_53 e cs :=
  matches_iff check_37cf4ece56e5_53 e cs
example : tests check_37cf4ece56e5_53 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第三十八条（节选）　本市鼓励开展禁毒科学技术研究，开发、引进、推广先进的禁毒技术、装备和方法。
政策表述与事项
-/
def check_ea0d759128f0_38 : Rule := ⟨"本市", [.encourage], .none, "开展禁毒科学技术研究，开发、引进、推广先进的禁毒技术、装备和方法"⟩
theorem rule_ea0d759128f0_38 (e : Evidence) (cs : List Claim) :
    review check_ea0d759128f0_38 e cs = .matchesText ↔ applies check_ea0d759128f0_38 e cs :=
  matches_iff check_ea0d759128f0_38 e cs
example : tests check_ea0d759128f0_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第四十四条（节选）　鼓励和支持社会资本投资现代种业创新，扶持种子企业扩大规模，提高竞争力；
政策表述与事项
-/
def check_ea7d5f1b9db0_44 : Rule := ⟨"", [.encourage, .support], .none, "社会资本投资现代种业创新，扶持种子企业扩大规模，提高竞争力"⟩
theorem rule_ea7d5f1b9db0_44 (e : Evidence) (cs : List Claim) :
    review check_ea7d5f1b9db0_44 e cs = .matchesText ↔ applies check_ea7d5f1b9db0_44 e cs :=
  matches_iff check_ea7d5f1b9db0_44 e cs
example : tests check_ea7d5f1b9db0_44 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第五十条（节选）　鼓励种子科研机构、高等院校、种子企业与农民专业合作社、家庭农场、集体林场、农户开展合作，建立利益联结机制，带动农民增收致富。
政策表述与事项
-/
def check_ea7d5f1b9db0_50 : Rule := ⟨"", [.encourage], .none, "种子科研机构、高等院校、种子企业与农民专业合作社、家庭农场、集体林场、农户开展合作，建立利益联结机制，带动农民增收致富"⟩
theorem rule_ea7d5f1b9db0_50 (e : Evidence) (cs : List Claim) :
    review check_ea7d5f1b9db0_50 e cs = .matchesText ↔ applies check_ea7d5f1b9db0_50 e cs :=
  matches_iff check_ea7d5f1b9db0_50 e cs
example : tests check_ea7d5f1b9db0_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第二十条（节选）　引导单位和家庭日常储备适量应急物资。
政策表述与事项
-/
def check_d0d3c410d074_20 : Rule := ⟨"", [.guide], .none, "单位和家庭日常储备适量应急物资"⟩
theorem rule_d0d3c410d074_20 (e : Evidence) (cs : List Claim) :
    review check_d0d3c410d074_20 e cs = .matchesText ↔ applies check_d0d3c410d074_20 e cs :=
  matches_iff check_d0d3c410d074_20 e cs
example : tests check_d0d3c410d074_20 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第七条（节选）　本市鼓励统计社会服务机构和行业协会发展，为统计工作提供服务。
政策表述与事项
-/
def check_a87a2afb3323_7 : Rule := ⟨"本市", [.encourage], .none, "统计社会服务机构和行业协会发展，为统计工作提供服务"⟩
theorem rule_a87a2afb3323_7 (e : Evidence) (cs : List Claim) :
    review check_a87a2afb3323_7 e cs = .matchesText ↔ applies check_a87a2afb3323_7 e cs :=
  matches_iff check_a87a2afb3323_7 e cs
example : tests check_a87a2afb3323_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第九条（节选）　本市鼓励和支持绿化科学技术的基础研究和转化应用，选育、引进适应本市自然条件、节水耐旱及兼顾冬季绿化美化效果的植物品种。
政策表述与事项
-/
def check_0073d439641f_9 : Rule := ⟨"本市", [.encourage, .support], .none, "绿化科学技术的基础研究和转化应用，选育、引进适应本市自然条件、节水耐旱及兼顾冬季绿化美化效果的植物品种"⟩
theorem rule_0073d439641f_9 (e : Evidence) (cs : List Claim) :
    review check_0073d439641f_9 e cs = .matchesText ↔ applies check_0073d439641f_9 e cs :=
  matches_iff check_0073d439641f_9 e cs
example : tests check_0073d439641f_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第二十九条（节选）　本市鼓励和支持兴办各类老年学校，为老年人参加学习创造条件。
政策表述与事项
-/
def check_e5aafec255f5_29 : Rule := ⟨"本市", [.encourage, .support], .none, "兴办各类老年学校，为老年人参加学习创造条件"⟩
theorem rule_e5aafec255f5_29 (e : Evidence) (cs : List Claim) :
    review check_e5aafec255f5_29 e cs = .matchesText ↔ applies check_e5aafec255f5_29 e cs :=
  matches_iff check_e5aafec255f5_29 e cs
example : tests check_e5aafec255f5_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第八条（节选）　本市鼓励自动驾驶汽车相关行业协会等社会组织开展行业自律管理，研究制定团体标准、伦理规范，组织会员交流合作，建立争议协商机制。
政策表述与事项
-/
def check_ef82b6b0f7fb_8 : Rule := ⟨"本市", [.encourage], .none, "自动驾驶汽车相关行业协会等社会组织开展行业自律管理，研究制定团体标准、伦理规范，组织会员交流合作，建立争议协商机制"⟩
theorem rule_ef82b6b0f7fb_8 (e : Evidence) (cs : List Claim) :
    review check_ef82b6b0f7fb_8 e cs = .matchesText ↔ applies check_ef82b6b0f7fb_8 e cs :=
  matches_iff check_ef82b6b0f7fb_8 e cs
example : tests check_ef82b6b0f7fb_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第十四条（节选）　本市支持企业、高等学校、科研机构和行业协会等制定或者参与制定自动驾驶汽车相关企业标准、团体标准，参与制定相关国际标准、国家标准、行业标准和地方标准；
政策表述与事项
-/
def check_ef82b6b0f7fb_14 : Rule := ⟨"本市", [.support], .none, "企业、高等学校、科研机构和行业协会等制定或者参与制定自动驾驶汽车相关企业标准、团体标准，参与制定相关国际标准、国家标准、行业标准和地方标准"⟩
theorem rule_ef82b6b0f7fb_14 (e : Evidence) (cs : List Claim) :
    review check_ef82b6b0f7fb_14 e cs = .matchesText ↔ applies check_ef82b6b0f7fb_14 e cs :=
  matches_iff check_ef82b6b0f7fb_14 e cs
example : tests check_ef82b6b0f7fb_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第十五条（节选）　鼓励自动驾驶汽车产业链各类参与主体建立数据开发利用的合作机制，开发数据服务产品，提供市场化、社会化的应用和服务。
政策表述与事项
-/
def check_ef82b6b0f7fb_15 : Rule := ⟨"", [.encourage], .none, "自动驾驶汽车产业链各类参与主体建立数据开发利用的合作机制，开发数据服务产品，提供市场化、社会化的应用和服务"⟩
theorem rule_ef82b6b0f7fb_15 (e : Evidence) (cs : List Claim) :
    review check_ef82b6b0f7fb_15 e cs = .matchesText ↔ applies check_ef82b6b0f7fb_15 e cs :=
  matches_iff check_ef82b6b0f7fb_15 e cs
example : tests check_ef82b6b0f7fb_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第二十条（节选）　本市鼓励和支持经营主体建设符合国家和本市有关规定，满足自动驾驶需求的低时延、高可靠通信网络。
政策表述与事项
-/
def check_ef82b6b0f7fb_20 : Rule := ⟨"本市", [.encourage, .support], .none, "经营主体建设符合国家和本市有关规定，满足自动驾驶需求的低时延、高可靠通信网络"⟩
theorem rule_ef82b6b0f7fb_20 (e : Evidence) (cs : List Claim) :
    review check_ef82b6b0f7fb_20 e cs = .matchesText ↔ applies check_ef82b6b0f7fb_20 e cs :=
  matches_iff check_ef82b6b0f7fb_20 e cs
example : tests check_ef82b6b0f7fb_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第二十一条（节选）　本市鼓励和支持地图测绘相关企业事业单位按照国家有关规定探索自动驾驶高精度地图安全应用，开展地图要素提取技术、数据实时更新技术、快速审图技术、地理信息安全技术应用以及地图数据传输等业务。
政策表述与事项
-/
def check_ef82b6b0f7fb_21 : Rule := ⟨"本市", [.encourage, .support], .none, "地图测绘相关企业事业单位按照国家有关规定探索自动驾驶高精度地图安全应用，开展地图要素提取技术、数据实时更新技术、快速审图技术、地理信息安全技术应用以及地图数据传输等业务"⟩
theorem rule_ef82b6b0f7fb_21 (e : Evidence) (cs : List Claim) :
    review check_ef82b6b0f7fb_21 e cs = .matchesText ↔ applies check_ef82b6b0f7fb_21 e cs :=
  matches_iff check_ef82b6b0f7fb_21 e cs
example : tests check_ef82b6b0f7fb_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第四十二条（节选）　鼓励保险机构自主开发或者与自动驾驶汽车相关企业合作开发适应自动驾驶汽车特点的保险产品，为自动驾驶汽车相关企业和消费者提供保险服务。
政策表述与事项
-/
def check_ef82b6b0f7fb_42 : Rule := ⟨"", [.encourage], .none, "保险机构自主开发或者与自动驾驶汽车相关企业合作开发适应自动驾驶汽车特点的保险产品，为自动驾驶汽车相关企业和消费者提供保险服务"⟩
theorem rule_ef82b6b0f7fb_42 (e : Evidence) (cs : List Claim) :
    review check_ef82b6b0f7fb_42 e cs = .matchesText ↔ applies check_ef82b6b0f7fb_42 e cs :=
  matches_iff check_ef82b6b0f7fb_42 e cs
example : tests check_ef82b6b0f7fb_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第四十四条（节选）　鼓励非居民用水户收集、循环使用或者回收使用设备冷却水、空调冷却水、锅炉冷凝水，循环利用率不低于国家和本市规定的标准。
政策表述与事项
-/
def check_a06122e15e49_44 : Rule := ⟨"", [.encourage], .none, "非居民用水户收集、循环使用或者回收使用设备冷却水、空调冷却水、锅炉冷凝水，循环利用率不低于国家和本市规定的标准"⟩
theorem rule_a06122e15e49_44 (e : Evidence) (cs : List Claim) :
    review check_a06122e15e49_44 e cs = .matchesText ↔ applies check_a06122e15e49_44 e cs :=
  matches_iff check_a06122e15e49_44 e cs
example : tests check_a06122e15e49_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第四十八条（节选）　鼓励和支持高等院校、科研院所、企事业单位、社会组织和个人开展先进适用的节水技术、工艺、设备和产品的研究开发和推广应用，培育和发展节水产业，充分发挥节水科技创新的支撑作用。
政策表述与事项
-/
def check_a06122e15e49_48 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、科研院所、企事业单位、社会组织和个人开展先进适用的节水技术、工艺、设备和产品的研究开发和推广应用，培育和发展节水产业，充分发挥节水科技创新的支撑作用"⟩
theorem rule_a06122e15e49_48 (e : Evidence) (cs : List Claim) :
    review check_a06122e15e49_48 e cs = .matchesText ↔ applies check_a06122e15e49_48 e cs :=
  matches_iff check_a06122e15e49_48 e cs
example : tests check_a06122e15e49_48 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第四十九条（节选）　支持节水服务企业开展节水咨询、设计、检测、认证、审计、水平衡测试、技术改造、运行管理等服务，提高节水服务市场化、专业化、规范化能力，改善服务质量。
政策表述与事项
-/
def check_a06122e15e49_49 : Rule := ⟨"", [.support], .none, "节水服务企业开展节水咨询、设计、检测、认证、审计、水平衡测试、技术改造、运行管理等服务，提高节水服务市场化、专业化、规范化能力，改善服务质量"⟩
theorem rule_a06122e15e49_49 (e : Evidence) (cs : List Claim) :
    review check_a06122e15e49_49 e cs = .matchesText ↔ applies check_a06122e15e49_49 e cs :=
  matches_iff check_a06122e15e49_49 e cs
example : tests check_a06122e15e49_49 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第五十一条（节选）　鼓励和支持供水单位、非居民用水户、居民委员会、村民委员会、物业服务人、农村管水组织、城镇供水协会、排水协会等组织开展节水宣传教育和培训等活动，健全节水社会化服务体系。
政策表述与事项
-/
def check_a06122e15e49_51 : Rule := ⟨"", [.encourage, .support], .none, "供水单位、非居民用水户、居民委员会、村民委员会、物业服务人、农村管水组织、城镇供水协会、排水协会等组织开展节水宣传教育和培训等活动，健全节水社会化服务体系"⟩
theorem rule_a06122e15e49_51 (e : Evidence) (cs : List Claim) :
    review check_a06122e15e49_51 e cs = .matchesText ↔ applies check_a06122e15e49_51 e cs :=
  matches_iff check_a06122e15e49_51 e cs
example : tests check_a06122e15e49_51 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第九条（节选）　本市鼓励开展长城保护的科学研究，推广先进适用的长城保护技术，提高长城保护的科学技术水平。
政策表述与事项
-/
def check_d89de885c8e2_9 : Rule := ⟨"本市", [.encourage], .none, "开展长城保护的科学研究，推广先进适用的长城保护技术，提高长城保护的科学技术水平"⟩
theorem rule_d89de885c8e2_9 (e : Evidence) (cs : List Claim) :
    review check_d89de885c8e2_9 e cs = .matchesText ↔ applies check_d89de885c8e2_9 e cs :=
  matches_iff check_d89de885c8e2_9 e cs
example : tests check_d89de885c8e2_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第三十四条（节选）　鼓励高等院校、科研机构和专家学者等通过资源调查、科学研究和学术交流等多种方式，发掘长城的历史、艺术、科学价值。
政策表述与事项
-/
def check_d89de885c8e2_34 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构和专家学者等通过资源调查、科学研究和学术交流等多种方式，发掘长城的历史、艺术、科学价值"⟩
theorem rule_d89de885c8e2_34 (e : Evidence) (cs : List Claim) :
    review check_d89de885c8e2_34 e cs = .matchesText ↔ applies check_d89de885c8e2_34 e cs :=
  matches_iff check_d89de885c8e2_34 e cs
example : tests check_d89de885c8e2_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第四十五条（节选）　鼓励具备医疗急救专业技能的个人在急救人员到达前，对急、危、重患者实施紧急现场救护，其紧急现场救护行为受法律保护。
政策表述与事项
-/
def check_07bdbb0617bb_45 : Rule := ⟨"", [.encourage], .none, "具备医疗急救专业技能的个人在急救人员到达前，对急、危、重患者实施紧急现场救护，其紧急现场救护行为受法律保护"⟩
theorem rule_07bdbb0617bb_45 (e : Evidence) (cs : List Claim) :
    review check_07bdbb0617bb_45 e cs = .matchesText ↔ applies check_07bdbb0617bb_45 e cs :=
  matches_iff check_07bdbb0617bb_45 e cs
example : tests check_07bdbb0617bb_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第四十七条（节选）　鼓励企事业单位、社会组织利用互联网技术宣传普及急救知识、统筹利用社会急救资源，提高社会急救能力。
政策表述与事项
-/
def check_07bdbb0617bb_47 : Rule := ⟨"", [.encourage], .none, "企事业单位、社会组织利用互联网技术宣传普及急救知识、统筹利用社会急救资源，提高社会急救能力"⟩
theorem rule_07bdbb0617bb_47 (e : Evidence) (cs : List Claim) :
    review check_07bdbb0617bb_47 e cs = .matchesText ↔ applies check_07bdbb0617bb_47 e cs :=
  matches_iff check_07bdbb0617bb_47 e cs
example : tests check_07bdbb0617bb_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第十五条（节选）　本市鼓励公民、法人和其他组织依法进行非物质文化遗产调查，并将调查报告、实物图片、资料复制件等送交文化和旅游主管部门。
政策表述与事项
-/
def check_b5d83e6244aa_15 : Rule := ⟨"本市", [.encourage], .none, "公民、法人和其他组织依法进行非物质文化遗产调查，并将调查报告、实物图片、资料复制件等送交文化和旅游主管部门"⟩
theorem rule_b5d83e6244aa_15 (e : Evidence) (cs : List Claim) :
    review check_b5d83e6244aa_15 e cs = .matchesText ↔ applies check_b5d83e6244aa_15 e cs :=
  matches_iff check_b5d83e6244aa_15 e cs
example : tests check_b5d83e6244aa_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第四十九条（节选）　本市鼓励公民、法人和其他组织通过举办活动、资助项目、提供场所、开展研究、提供中介服务、参加志愿服务、提供法律服务等方式，参与非物质文化遗产的传播、合理利用和发展；
政策表述与事项
-/
def check_b5d83e6244aa_49 : Rule := ⟨"本市", [.encourage], .none, "公民、法人和其他组织通过举办活动、资助项目、提供场所、开展研究、提供中介服务、参加志愿服务、提供法律服务等方式，参与非物质文化遗产的传播、合理利用和发展"⟩
theorem rule_b5d83e6244aa_49 (e : Evidence) (cs : List Claim) :
    review check_b5d83e6244aa_49 e cs = .matchesText ↔ applies check_b5d83e6244aa_49 e cs :=
  matches_iff check_b5d83e6244aa_49 e cs
example : tests check_b5d83e6244aa_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第五十一条（节选）　本市鼓励公民、法人和其他组织将其所有的非物质文化遗产相关资料、实物捐赠给本市的收藏研究机构、公共文化机构等，或者委托其收藏、保管、展出。
政策表述与事项
-/
def check_b5d83e6244aa_51 : Rule := ⟨"本市", [.encourage], .none, "公民、法人和其他组织将其所有的非物质文化遗产相关资料、实物捐赠给本市的收藏研究机构、公共文化机构等，或者委托其收藏、保管、展出"⟩
theorem rule_b5d83e6244aa_51 (e : Evidence) (cs : List Claim) :
    review check_b5d83e6244aa_51 e cs = .matchesText ↔ applies check_b5d83e6244aa_51 e cs :=
  matches_iff check_b5d83e6244aa_51 e cs
example : tests check_b5d83e6244aa_51 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
