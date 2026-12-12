import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第四十三条（节选）　鼓励纠纷化解单位、组织利用互联网和其他新技术，通过在线咨询、在线调解等方式化解纠纷。
政策表述与事项
-/
def check_626c251a338b_43 : Rule := ⟨"", [.encourage], .none, "纠纷化解单位、组织利用互联网和其他新技术，通过在线咨询、在线调解等方式化解纠纷"⟩
theorem rule_626c251a338b_43 (e : Evidence) (cs : List Claim) :
    review check_626c251a338b_43 e cs = .matchesText ↔ applies check_626c251a338b_43 e cs :=
  matches_iff check_626c251a338b_43 e cs
example : tests check_626c251a338b_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第三十条（节选）　鼓励和支持开展红色资源理论、应用研究及宣传交流，挖掘阐释红色资源的精神内涵和时代价值，为传承弘扬红色文化提供理论支撑。
政策表述与事项
-/
def check_0896c3aaf8a9_30 : Rule := ⟨"", [.encourage, .support], .none, "开展红色资源理论、应用研究及宣传交流，挖掘阐释红色资源的精神内涵和时代价值，为传承弘扬红色文化提供理论支撑"⟩
theorem rule_0896c3aaf8a9_30 (e : Evidence) (cs : List Claim) :
    review check_0896c3aaf8a9_30 e cs = .matchesText ↔ applies check_0896c3aaf8a9_30 e cs :=
  matches_iff check_0896c3aaf8a9_30 e cs
example : tests check_0896c3aaf8a9_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第三十一条（节选）　鼓励依法收集利用口述历史、回忆记录等材料，整理提炼相关的红色故事和崇高精神。
政策表述与事项
-/
def check_0896c3aaf8a9_31 : Rule := ⟨"", [.encourage], .none, "依法收集利用口述历史、回忆记录等材料，整理提炼相关的红色故事和崇高精神"⟩
theorem rule_0896c3aaf8a9_31 (e : Evidence) (cs : List Claim) :
    review check_0896c3aaf8a9_31 e cs = .matchesText ↔ applies check_0896c3aaf8a9_31 e cs :=
  matches_iff check_0896c3aaf8a9_31 e cs
example : tests check_0896c3aaf8a9_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第三十二条（节选）　鼓励运用现代科技手段展览展示红色资源，增强生动性、互动性和体验性。
政策表述与事项
-/
def check_0896c3aaf8a9_32 : Rule := ⟨"", [.encourage], .none, "运用现代科技手段展览展示红色资源，增强生动性、互动性和体验性"⟩
theorem rule_0896c3aaf8a9_32 (e : Evidence) (cs : List Claim) :
    review check_0896c3aaf8a9_32 e cs = .matchesText ↔ applies check_0896c3aaf8a9_32 e cs :=
  matches_iff check_0896c3aaf8a9_32 e cs
example : tests check_0896c3aaf8a9_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第三十三条（节选）　鼓励创新传播方式，拓展传播渠道，增强传播效果。
政策表述与事项
-/
def check_0896c3aaf8a9_33 : Rule := ⟨"", [.encourage], .none, "创新传播方式，拓展传播渠道，增强传播效果"⟩
theorem rule_0896c3aaf8a9_33 (e : Evidence) (cs : List Claim) :
    review check_0896c3aaf8a9_33 e cs = .matchesText ↔ applies check_0896c3aaf8a9_33 e cs :=
  matches_iff check_0896c3aaf8a9_33 e cs
example : tests check_0896c3aaf8a9_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第三十四条（节选）　鼓励文艺工作者、文艺团体和演出经营单位等采取群众喜闻乐见的形式，开展红色主题文艺作品创作、展演展映展播等活动。
政策表述与事项
-/
def check_0896c3aaf8a9_34 : Rule := ⟨"", [.encourage], .none, "文艺工作者、文艺团体和演出经营单位等采取群众喜闻乐见的形式，开展红色主题文艺作品创作、展演展映展播等活动"⟩
theorem rule_0896c3aaf8a9_34 (e : Evidence) (cs : List Claim) :
    review check_0896c3aaf8a9_34 e cs = .matchesText ↔ applies check_0896c3aaf8a9_34 e cs :=
  matches_iff check_0896c3aaf8a9_34 e cs
example : tests check_0896c3aaf8a9_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第四十三条（节选）　鼓励各级各类高校、科研机构和史志、档案等相关单位开展跨行政区域红色文化合作研究，提升四川在全国红色文化领域的影响力。
政策表述与事项
-/
def check_0896c3aaf8a9_43 : Rule := ⟨"", [.encourage], .none, "各级各类高校、科研机构和史志、档案等相关单位开展跨行政区域红色文化合作研究，提升四川在全国红色文化领域的影响力"⟩
theorem rule_0896c3aaf8a9_43 (e : Evidence) (cs : List Claim) :
    review check_0896c3aaf8a9_43 e cs = .matchesText ↔ applies check_0896c3aaf8a9_43 e cs :=
  matches_iff check_0896c3aaf8a9_43 e cs
example : tests check_0896c3aaf8a9_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第四十四条（节选）　鼓励支持文化和旅游、广播电视、新闻出版、电影、教育等部门和文艺团体加强省内外合作协作，共同打造红色文艺精品。
政策表述与事项
-/
def check_0896c3aaf8a9_44 : Rule := ⟨"", [.encourage, .support], .none, "文化和旅游、广播电视、新闻出版、电影、教育等部门和文艺团体加强省内外合作协作，共同打造红色文艺精品"⟩
theorem rule_0896c3aaf8a9_44 (e : Evidence) (cs : List Claim) :
    review check_0896c3aaf8a9_44 e cs = .matchesText ↔ applies check_0896c3aaf8a9_44 e cs :=
  matches_iff check_0896c3aaf8a9_44 e cs
example : tests check_0896c3aaf8a9_44 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第四十五条（节选）　鼓励各类档案馆、博物馆、纪念馆、图书馆、美术馆和方志馆等加强红色资源的省内外馆际交流，通过组建合作联盟、开展巡展联展等方式，促进协作共享。
政策表述与事项
-/
def check_0896c3aaf8a9_45 : Rule := ⟨"", [.encourage], .none, "各类档案馆、博物馆、纪念馆、图书馆、美术馆和方志馆等加强红色资源的省内外馆际交流，通过组建合作联盟、开展巡展联展等方式，促进协作共享"⟩
theorem rule_0896c3aaf8a9_45 (e : Evidence) (cs : List Claim) :
    review check_0896c3aaf8a9_45 e cs = .matchesText ↔ applies check_0896c3aaf8a9_45 e cs :=
  matches_iff check_0896c3aaf8a9_45 e cs
example : tests check_0896c3aaf8a9_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第十条（节选）　鼓励以不违背他人意愿、不损害他人合法权益的方式，按照自愿、无偿、平等、诚信、合法的原则为老年人提供志愿服务。
政策表述与方式
-/
def check_8a406e4094cf_10 : Rule := ⟨"", [.encourage], .method "以不违背他人意愿、不损害他人合法权益的方式", "按照自愿、无偿、平等、诚信、合法的原则为老年人提供志愿服务"⟩
theorem rule_8a406e4094cf_10 (e : Evidence) (cs : List Claim) :
    review check_8a406e4094cf_10 e cs = .matchesText ↔ applies check_8a406e4094cf_10 e cs :=
  matches_iff check_8a406e4094cf_10 e cs
example : tests check_8a406e4094cf_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第三十九条（节选）　鼓励和支持社会力量兴办养老机构和其他养老服务组织，运营政府投资建设的养老服务设施。
政策表述与事项
-/
def check_8a406e4094cf_39 : Rule := ⟨"", [.encourage, .support], .none, "社会力量兴办养老机构和其他养老服务组织，运营政府投资建设的养老服务设施"⟩
theorem rule_8a406e4094cf_39 (e : Evidence) (cs : List Claim) :
    review check_8a406e4094cf_39 e cs = .matchesText ↔ applies check_8a406e4094cf_39 e cs :=
  matches_iff check_8a406e4094cf_39 e cs
example : tests check_8a406e4094cf_39 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第四十二条（节选）　支持高等院校、职业院校和职业培训机构设置养老服务相关专业或者培训项目，培养养老服务专业人才。
政策表述与事项
-/
def check_8a406e4094cf_42 : Rule := ⟨"", [.support], .none, "高等院校、职业院校和职业培训机构设置养老服务相关专业或者培训项目，培养养老服务专业人才"⟩
theorem rule_8a406e4094cf_42 (e : Evidence) (cs : List Claim) :
    review check_8a406e4094cf_42 e cs = .matchesText ↔ applies check_8a406e4094cf_42 e cs :=
  matches_iff check_8a406e4094cf_42 e cs
example : tests check_8a406e4094cf_42 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第四十六条（节选）　鼓励有条件的医疗机构和养老机构设立安宁疗护中心，为生命末期老年患者提供临终关怀服务。
政策表述与资格
-/
def check_8a406e4094cf_46 : Rule := ⟨"", [.encourage], .qualification "有条件的", "医疗机构和养老机构设立安宁疗护中心，为生命末期老年患者提供临终关怀服务"⟩
theorem rule_8a406e4094cf_46 (e : Evidence) (cs : List Claim) :
    review check_8a406e4094cf_46 e cs = .matchesText ↔ applies check_8a406e4094cf_46 e cs :=
  matches_iff check_8a406e4094cf_46 e cs
example : tests check_8a406e4094cf_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第六十条（节选）　鼓励老年人在自愿和量力的情况下发挥自身优势和专长，依法参与各类社会活动。
政策表述与事项
-/
def check_8a406e4094cf_60 : Rule := ⟨"", [.encourage], .none, "老年人在自愿和量力的情况下发挥自身优势和专长，依法参与各类社会活动"⟩
theorem rule_8a406e4094cf_60 (e : Evidence) (cs : List Claim) :
    review check_8a406e4094cf_60 e cs = .matchesText ↔ applies check_8a406e4094cf_60 e cs :=
  matches_iff check_8a406e4094cf_60 e cs
example : tests check_8a406e4094cf_60 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第十一条（节选）　支持职业学校和职业培训机构开展跨校、跨区域合作，促进资源共享、优势互补。
政策表述与事项
-/
def check_3198c03cb11b_11 : Rule := ⟨"", [.support], .none, "职业学校和职业培训机构开展跨校、跨区域合作，促进资源共享、优势互补"⟩
theorem rule_3198c03cb11b_11 (e : Evidence) (cs : List Claim) :
    review check_3198c03cb11b_11 e cs = .matchesText ↔ applies check_3198c03cb11b_11 e cs :=
  matches_iff check_3198c03cb11b_11 e cs
example : tests check_3198c03cb11b_11 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第二十一条（节选）　引导行业、职业学校等按照规定建设地方特色教材、行业适用教材、校本专业教材。
政策表述与事项
-/
def check_3198c03cb11b_21 : Rule := ⟨"", [.guide], .none, "行业、职业学校等按照规定建设地方特色教材、行业适用教材、校本专业教材"⟩
theorem rule_3198c03cb11b_21 (e : Evidence) (cs : List Claim) :
    review check_3198c03cb11b_21 e cs = .matchesText ↔ applies check_3198c03cb11b_21 e cs :=
  matches_iff check_3198c03cb11b_21 e cs
example : tests check_3198c03cb11b_21 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第二十二条（节选）　鼓励职业学校、职业培训机构利用现代信息技术推动人才培养模式改革，开发职业教育专业教学资源库、精品在线开放课程等学习资源，创新教学方式和学校管理方式，推动职业教育信息化建设与融合应用，推进职业教育数字化。
政策表述与事项
-/
def check_3198c03cb11b_22 : Rule := ⟨"", [.encourage], .none, "职业学校、职业培训机构利用现代信息技术推动人才培养模式改革，开发职业教育专业教学资源库、精品在线开放课程等学习资源，创新教学方式和学校管理方式，推动职业教育信息化建设与融合应用，推进职业教育数字化"⟩
theorem rule_3198c03cb11b_22 (e : Evidence) (cs : List Claim) :
    review check_3198c03cb11b_22 e cs = .matchesText ↔ applies check_3198c03cb11b_22 e cs :=
  matches_iff check_3198c03cb11b_22 e cs
example : tests check_3198c03cb11b_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第三十九条（节选）　支持职业学校按照本省规定的教职工配备标准，面向社会和企业自主聘用具有相应专业职业资格的经营管理人员、专业技术人员、高技能人才等担任兼职教师，并保障职业学校兼职教师待遇。
政策表述与事项
-/
def check_3198c03cb11b_39 : Rule := ⟨"", [.support], .none, "职业学校按照本省规定的教职工配备标准，面向社会和企业自主聘用具有相应专业职业资格的经营管理人员、专业技术人员、高技能人才等担任兼职教师，并保障职业学校兼职教师待遇"⟩
theorem rule_3198c03cb11b_39 (e : Evidence) (cs : List Claim) :
    review check_3198c03cb11b_39 e cs = .matchesText ↔ applies check_3198c03cb11b_39 e cs :=
  matches_iff check_3198c03cb11b_39 e cs
example : tests check_3198c03cb11b_39 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第五十三条（节选）　鼓励职业学校与企业联合招收学生，以工学结合的方式开展人才培养。
政策表述与事项
-/
def check_3198c03cb11b_53 : Rule := ⟨"", [.encourage], .none, "职业学校与企业联合招收学生，以工学结合的方式开展人才培养"⟩
theorem rule_3198c03cb11b_53 (e : Evidence) (cs : List Claim) :
    review check_3198c03cb11b_53 e cs = .matchesText ↔ applies check_3198c03cb11b_53 e cs :=
  matches_iff check_3198c03cb11b_53 e cs
example : tests check_3198c03cb11b_53 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第十三条（节选）　鼓励企事业单位和社会团体参与国际标准化活动，承担国际标准组织技术机构职责、担任领导职务。
政策表述与事项
-/
def check_c52b15759124_13 : Rule := ⟨"", [.encourage], .none, "企事业单位和社会团体参与国际标准化活动，承担国际标准组织技术机构职责、担任领导职务"⟩
theorem rule_c52b15759124_13 (e : Evidence) (cs : List Claim) :
    review check_c52b15759124_13 e cs = .matchesText ↔ applies check_c52b15759124_13 e cs :=
  matches_iff check_c52b15759124_13 e cs
example : tests check_c52b15759124_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第二十四条（节选）　鼓励企事业单位加强品牌文化建设，提升品牌研发、策划营销能力，建立健全品牌管理体系。
政策表述与事项
-/
def check_c52b15759124_24 : Rule := ⟨"", [.encourage], .none, "企事业单位加强品牌文化建设，提升品牌研发、策划营销能力，建立健全品牌管理体系"⟩
theorem rule_c52b15759124_24 (e : Evidence) (cs : List Claim) :
    review check_c52b15759124_24 e cs = .matchesText ↔ applies check_c52b15759124_24 e cs :=
  matches_iff check_c52b15759124_24 e cs
example : tests check_c52b15759124_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第二十八条（节选）　鼓励企业实施首席质量官制度和首席技师制度，推广应用先进质量管理理念、方法和工具，提升企业质量管理水平。
政策表述与事项
-/
def check_c52b15759124_28 : Rule := ⟨"", [.encourage], .none, "企业实施首席质量官制度和首席技师制度，推广应用先进质量管理理念、方法和工具，提升企业质量管理水平"⟩
theorem rule_c52b15759124_28 (e : Evidence) (cs : List Claim) :
    review check_c52b15759124_28 e cs = .matchesText ↔ applies check_c52b15759124_28 e cs :=
  matches_iff check_c52b15759124_28 e cs
example : tests check_c52b15759124_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第三十七条（节选）　鼓励可能产生电磁辐射污染的单位配套建设电磁辐射在线监测设施、设备，向社会公布监测数据。
政策表述与事项
-/
def check_a693e8884dc3_37 : Rule := ⟨"", [.encourage], .none, "可能产生电磁辐射污染的单位配套建设电磁辐射在线监测设施、设备，向社会公布监测数据"⟩
theorem rule_a693e8884dc3_37 (e : Evidence) (cs : List Claim) :
    review check_a693e8884dc3_37 e cs = .matchesText ↔ applies check_a693e8884dc3_37 e cs :=
  matches_iff check_a693e8884dc3_37 e cs
example : tests check_a693e8884dc3_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第七条（节选）　鼓励道路运输科技进步，推广清洁能源汽车和先进运输方式，促进节能减排。
政策表述与事项
-/
def check_64d4165d6897_7 : Rule := ⟨"", [.encourage], .none, "道路运输科技进步，推广清洁能源汽车和先进运输方式，促进节能减排"⟩
theorem rule_64d4165d6897_7 (e : Evidence) (cs : List Claim) :
    review check_64d4165d6897_7 e cs = .matchesText ↔ applies check_64d4165d6897_7 e cs :=
  matches_iff check_64d4165d6897_7 e cs
example : tests check_64d4165d6897_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第六条（节选）　县级以上地方人民政府鼓励和支持酒类生产者传承传统酿造工艺，运用新技术、新装备，促进产业发展。
政策表述与事项
-/
def check_c970b2b2d406_6 : Rule := ⟨"县级以上地方人民政府", [.encourage, .support], .none, "酒类生产者传承传统酿造工艺，运用新技术、新装备，促进产业发展"⟩
theorem rule_c970b2b2d406_6 (e : Evidence) (cs : List Claim) :
    review check_c970b2b2d406_6 e cs = .matchesText ↔ applies check_c970b2b2d406_6 e cs :=
  matches_iff check_c970b2b2d406_6 e cs
example : tests check_c970b2b2d406_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第八条（节选）　鼓励单位和个人通过成立公益性组织、提供技术或者志愿服务等方式，在阆中古城保护管理机构指导下依法参与古城保护工作。
政策表述与事项
-/
def check_0ee331bcb530_8 : Rule := ⟨"", [.encourage], .none, "单位和个人通过成立公益性组织、提供技术或者志愿服务等方式，在阆中古城保护管理机构指导下依法参与古城保护工作"⟩
theorem rule_0ee331bcb530_8 (e : Evidence) (cs : List Claim) :
    review check_0ee331bcb530_8 e cs = .matchesText ↔ applies check_0ee331bcb530_8 e cs :=
  matches_iff check_0ee331bcb530_8 e cs
example : tests check_0ee331bcb530_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第九条（节选）　鼓励阆中古城保护区内村民委员会、居民委员会制定村规民约或者居民公约，对阆中古城保护工作作出约定。
政策表述与事项
-/
def check_0ee331bcb530_9 : Rule := ⟨"", [.encourage], .none, "阆中古城保护区内村民委员会、居民委员会制定村规民约或者居民公约，对阆中古城保护工作作出约定"⟩
theorem rule_0ee331bcb530_9 (e : Evidence) (cs : List Claim) :
    review check_0ee331bcb530_9 e cs = .matchesText ↔ applies check_0ee331bcb530_9 e cs :=
  matches_iff check_0ee331bcb530_9 e cs
example : tests check_0ee331bcb530_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第四十九条（节选）　鼓励在不改变其主要传统生产方式、传统工艺流程和核心技艺基础上，探索手工技艺与现代科技、工艺装备的有机融合，提高传统工艺的传承和再创造能力，加强成果转化。
政策表述与事项
-/
def check_250e377c926c_49 : Rule := ⟨"", [.encourage], .none, "在不改变其主要传统生产方式、传统工艺流程和核心技艺基础上，探索手工技艺与现代科技、工艺装备的有机融合，提高传统工艺的传承和再创造能力，加强成果转化"⟩
theorem rule_250e377c926c_49 (e : Evidence) (cs : List Claim) :
    review check_250e377c926c_49 e cs = .matchesText ↔ applies check_250e377c926c_49 e cs :=
  matches_iff check_250e377c926c_49 e cs
example : tests check_250e377c926c_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第五十条（节选）　鼓励在保护非物质文化遗产核心价值的基础上，对非物质文化遗产进行再创造，促进非物质文化遗产走进现代生活，实现可持续发展。
政策表述与事项
-/
def check_250e377c926c_50 : Rule := ⟨"", [.encourage], .none, "在保护非物质文化遗产核心价值的基础上，对非物质文化遗产进行再创造，促进非物质文化遗产走进现代生活，实现可持续发展"⟩
theorem rule_250e377c926c_50 (e : Evidence) (cs : List Claim) :
    review check_250e377c926c_50 e cs = .matchesText ↔ applies check_250e377c926c_50 e cs :=
  matches_iff check_250e377c926c_50 e cs
example : tests check_250e377c926c_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第五十七条（节选）　鼓励和支持公民、法人和其他组织参与非物质文化遗产的利用与发展，依法开展代表性项目对外交流与贸易，提高非物质文化遗产的影响力，弘扬中华民族优秀传统文化。
政策表述与事项
-/
def check_250e377c926c_57 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织参与非物质文化遗产的利用与发展，依法开展代表性项目对外交流与贸易，提高非物质文化遗产的影响力，弘扬中华民族优秀传统文化"⟩
theorem rule_250e377c926c_57 (e : Evidence) (cs : List Claim) :
    review check_250e377c926c_57 e cs = .matchesText ↔ applies check_250e377c926c_57 e cs :=
  matches_iff check_250e377c926c_57 e cs
example : tests check_250e377c926c_57 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第十三条（节选）　鼓励社会资本依法有序进入食品安全专业化服务领域，构建多元化投入保障机制。
政策表述与事项
-/
def check_d040942681ff_13 : Rule := ⟨"", [.encourage], .none, "社会资本依法有序进入食品安全专业化服务领域，构建多元化投入保障机制"⟩
theorem rule_d040942681ff_13 (e : Evidence) (cs : List Claim) :
    review check_d040942681ff_13 e cs = .matchesText ↔ applies check_d040942681ff_13 e cs :=
  matches_iff check_d040942681ff_13 e cs
example : tests check_d040942681ff_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2
原文节选
第二十七条（节选）　支持有条件的地方实施生态种植、生态加工和生态管护模式，提升高标准农田生态价值，促进高标准农田可持续利用。
政策表述与资格
-/
def check_fb28649ae4bb_27 : Rule := ⟨"", [.support], .qualification "有条件的", "地方实施生态种植、生态加工和生态管护模式，提升高标准农田生态价值，促进高标准农田可持续利用"⟩
theorem rule_fb28649ae4bb_27 (e : Evidence) (cs : List Claim) :
    review check_fb28649ae4bb_27 e cs = .matchesText ↔ applies check_fb28649ae4bb_27 e cs :=
  matches_iff check_fb28649ae4bb_27 e cs
example : tests check_fb28649ae4bb_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第十二条（节选）　鼓励、引导国内外经济组织依法投资建设高速公路。
政策表述与事项
-/
def check_e5669cdbddaf_12 : Rule := ⟨"", [.encourage, .guide], .none, "国内外经济组织依法投资建设高速公路"⟩
theorem rule_e5669cdbddaf_12 (e : Evidence) (cs : List Claim) :
    review check_e5669cdbddaf_12 e cs = .matchesText ↔ applies check_e5669cdbddaf_12 e cs :=
  matches_iff check_e5669cdbddaf_12 e cs
example : tests check_e5669cdbddaf_12 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第四十条（节选）　支持东部新区发展跨境电商、海外仓、市场采购贸易等外贸新业态新模式，探索创新服务模式，聚集和延伸服务贸易产业链。
政策表述与事项
-/
def check_422eb1c415b2_40 : Rule := ⟨"", [.support], .none, "东部新区发展跨境电商、海外仓、市场采购贸易等外贸新业态新模式，探索创新服务模式，聚集和延伸服务贸易产业链"⟩
theorem rule_422eb1c415b2_40 (e : Evidence) (cs : List Claim) :
    review check_422eb1c415b2_40 e cs = .matchesText ↔ applies check_422eb1c415b2_40 e cs :=
  matches_iff check_422eb1c415b2_40 e cs
example : tests check_422eb1c415b2_40 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第五十三条（节选）　支持东部新区创新用人机制，细化完善人才分类评价、职称评审、岗位管理、薪酬待遇等措施，围绕主导产业引进急需紧缺人才。
政策表述与事项
-/
def check_422eb1c415b2_53 : Rule := ⟨"", [.support], .none, "东部新区创新用人机制，细化完善人才分类评价、职称评审、岗位管理、薪酬待遇等措施，围绕主导产业引进急需紧缺人才"⟩
theorem rule_422eb1c415b2_53 (e : Evidence) (cs : List Claim) :
    review check_422eb1c415b2_53 e cs = .matchesText ↔ applies check_422eb1c415b2_53 e cs :=
  matches_iff check_422eb1c415b2_53 e cs
example : tests check_422eb1c415b2_53 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第二十二条（节选）　鼓励和引导企业联合高等院校和科研院所，承担市场导向明确的科技项目。
政策表述与事项
-/
def check_98d30541d00d_22 : Rule := ⟨"", [.encourage, .guide], .none, "企业联合高等院校和科研院所，承担市场导向明确的科技项目"⟩
theorem rule_98d30541d00d_22 (e : Evidence) (cs : List Claim) :
    review check_98d30541d00d_22 e cs = .matchesText ↔ applies check_98d30541d00d_22 e cs :=
  matches_iff check_98d30541d00d_22 e cs
example : tests check_98d30541d00d_22 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第二十四条（节选）　支持专业性和综合性中试基地建设，为科技成果实现工业化、规模化提供投产前试验或者试生产服务。
政策表述与事项
-/
def check_98d30541d00d_24 : Rule := ⟨"", [.support], .none, "专业性和综合性中试基地建设，为科技成果实现工业化、规模化提供投产前试验或者试生产服务"⟩
theorem rule_98d30541d00d_24 (e : Evidence) (cs : List Claim) :
    review check_98d30541d00d_24 e cs = .matchesText ↔ applies check_98d30541d00d_24 e cs :=
  matches_iff check_98d30541d00d_24 e cs
example : tests check_98d30541d00d_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第三十二条（节选）　支持境内外各类创业投资机构在示范区设立分支机构，开展投资活动。
政策表述与事项
-/
def check_98d30541d00d_32 : Rule := ⟨"", [.support], .none, "境内外各类创业投资机构在示范区设立分支机构，开展投资活动"⟩
theorem rule_98d30541d00d_32 (e : Evidence) (cs : List Claim) :
    review check_98d30541d00d_32 e cs = .matchesText ↔ applies check_98d30541d00d_32 e cs :=
  matches_iff check_98d30541d00d_32 e cs
example : tests check_98d30541d00d_32 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第三十七条（节选）　支持示范区引进高层次人才和急需紧缺人才，吸引年轻创业者。
政策表述与事项
-/
def check_98d30541d00d_37 : Rule := ⟨"", [.support], .none, "示范区引进高层次人才和急需紧缺人才，吸引年轻创业者"⟩
theorem rule_98d30541d00d_37 (e : Evidence) (cs : List Claim) :
    review check_98d30541d00d_37 e cs = .matchesText ↔ applies check_98d30541d00d_37 e cs :=
  matches_iff check_98d30541d00d_37 e cs
example : tests check_98d30541d00d_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第四十三条（节选）　支持示范区整合对外交流和经贸合作资源，建设开放战略通道和对外合作平台，建立与国际贸易投资通行规则相衔接、更便利的制度体系和监管服务模式。
政策表述与事项
-/
def check_98d30541d00d_43 : Rule := ⟨"", [.support], .none, "示范区整合对外交流和经贸合作资源，建设开放战略通道和对外合作平台，建立与国际贸易投资通行规则相衔接、更便利的制度体系和监管服务模式"⟩
theorem rule_98d30541d00d_43 (e : Evidence) (cs : List Claim) :
    review check_98d30541d00d_43 e cs = .matchesText ↔ applies check_98d30541d00d_43 e cs :=
  matches_iff check_98d30541d00d_43 e cs
example : tests check_98d30541d00d_43 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第四十七条（节选）　鼓励示范区与其他国家和地区的科技园区、跨国公司交流合作，建设离岸创新创业及人才基地，推动人才交流、协同创新和产业合作。
政策表述与事项
-/
def check_98d30541d00d_47 : Rule := ⟨"", [.encourage], .none, "示范区与其他国家和地区的科技园区、跨国公司交流合作，建设离岸创新创业及人才基地，推动人才交流、协同创新和产业合作"⟩
theorem rule_98d30541d00d_47 (e : Evidence) (cs : List Claim) :
    review check_98d30541d00d_47 e cs = .matchesText ↔ applies check_98d30541d00d_47 e cs :=
  matches_iff check_98d30541d00d_47 e cs
example : tests check_98d30541d00d_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
