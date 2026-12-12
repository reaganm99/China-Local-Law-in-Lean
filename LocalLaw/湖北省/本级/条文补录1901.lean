import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第二十一条（节选）　鼓励企业、高等院校、科研院所及其他组织和个人设立各类创新创业孵化服务机构，为创新创业主体提供投融资、市场推广、加速成长等深度服务，搭建专业技术公共平台、中试基地等创新服务平台。
政策表述与事项
-/
def check_db4bbb9103b7_21 : Rule := ⟨"", [.encourage], .none, "企业、高等院校、科研院所及其他组织和个人设立各类创新创业孵化服务机构，为创新创业主体提供投融资、市场推广、加速成长等深度服务，搭建专业技术公共平台、中试基地等创新服务平台"⟩
theorem rule_db4bbb9103b7_21 (e : Evidence) (cs : List Claim) :
    review check_db4bbb9103b7_21 e cs = .matchesText ↔ applies check_db4bbb9103b7_21 e cs :=
  matches_iff check_db4bbb9103b7_21 e cs
example : tests check_db4bbb9103b7_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第二十三条（节选）　鼓励建设知识产权联盟和专利池，实现知识产权合作。
政策表述与事项
-/
def check_db4bbb9103b7_23 : Rule := ⟨"", [.encourage], .none, "建设知识产权联盟和专利池，实现知识产权合作"⟩
theorem rule_db4bbb9103b7_23 (e : Evidence) (cs : List Claim) :
    review check_db4bbb9103b7_23 e cs = .matchesText ↔ applies check_db4bbb9103b7_23 e cs :=
  matches_iff check_db4bbb9103b7_23 e cs
example : tests check_db4bbb9103b7_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第二十四条（节选）　支持示范区内企业、高等院校、科研院所、产业技术创新联盟以及个人，按照国家规定申报和承担国内外重大科技项目。
政策表述与事项
-/
def check_db4bbb9103b7_24 : Rule := ⟨"", [.support], .none, "示范区内企业、高等院校、科研院所、产业技术创新联盟以及个人，按照国家规定申报和承担国内外重大科技项目"⟩
theorem rule_db4bbb9103b7_24 (e : Evidence) (cs : List Claim) :
    review check_db4bbb9103b7_24 e cs = .matchesText ↔ applies check_db4bbb9103b7_24 e cs :=
  matches_iff check_db4bbb9103b7_24 e cs
example : tests check_db4bbb9103b7_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第二十八条（节选）　鼓励国内外市场主体在示范区设立风险投资机构，开展创新创业风险投资活动。
政策表述与事项
-/
def check_db4bbb9103b7_28 : Rule := ⟨"", [.encourage], .none, "国内外市场主体在示范区设立风险投资机构，开展创新创业风险投资活动"⟩
theorem rule_db4bbb9103b7_28 (e : Evidence) (cs : List Claim) :
    review check_db4bbb9103b7_28 e cs = .matchesText ↔ applies check_db4bbb9103b7_28 e cs :=
  matches_iff check_db4bbb9103b7_28 e cs
example : tests check_db4bbb9103b7_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第三十条（节选）　鼓励银行金融机构在示范区设立分支机构，开展股权质押和知识产权质押贷款等科技金融服务。
政策表述与事项
-/
def check_db4bbb9103b7_30 : Rule := ⟨"", [.encourage], .none, "银行金融机构在示范区设立分支机构，开展股权质押和知识产权质押贷款等科技金融服务"⟩
theorem rule_db4bbb9103b7_30 (e : Evidence) (cs : List Claim) :
    review check_db4bbb9103b7_30 e cs = .matchesText ↔ applies check_db4bbb9103b7_30 e cs :=
  matches_iff check_db4bbb9103b7_30 e cs
example : tests check_db4bbb9103b7_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第三十五条（节选）　支持国内外知名高等院校、科研院所、高端研究咨询机构在示范区合作建立人才培养机构，探索创新国际教育、人才合作模式，建设国际教育、人才合作试验区。
政策表述与事项
-/
def check_db4bbb9103b7_35 : Rule := ⟨"", [.support], .none, "国内外知名高等院校、科研院所、高端研究咨询机构在示范区合作建立人才培养机构，探索创新国际教育、人才合作模式，建设国际教育、人才合作试验区"⟩
theorem rule_db4bbb9103b7_35 (e : Evidence) (cs : List Claim) :
    review check_db4bbb9103b7_35 e cs = .matchesText ↔ applies check_db4bbb9103b7_35 e cs :=
  matches_iff check_db4bbb9103b7_35 e cs
example : tests check_db4bbb9103b7_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第三十九条（节选）　鼓励跨国公司在示范区内建立区域总部和研发中心，建立整合贸易、物流、结算等功能的营运中心。
政策表述与事项
-/
def check_db4bbb9103b7_39 : Rule := ⟨"", [.encourage], .none, "跨国公司在示范区内建立区域总部和研发中心，建立整合贸易、物流、结算等功能的营运中心"⟩
theorem rule_db4bbb9103b7_39 (e : Evidence) (cs : List Claim) :
    review check_db4bbb9103b7_39 e cs = .matchesText ↔ applies check_db4bbb9103b7_39 e cs :=
  matches_iff check_db4bbb9103b7_39 e cs
example : tests check_db4bbb9103b7_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第十七条（节选）　支持、引导自贸试验区内企业通过并购、参股、股权投资等形式开展境外投资或者设立境外研发机构。
政策表述与事项
-/
def check_42a3bf1a96dd_17 : Rule := ⟨"", [.support, .guide], .none, "自贸试验区内企业通过并购、参股、股权投资等形式开展境外投资或者设立境外研发机构"⟩
theorem rule_42a3bf1a96dd_17 (e : Evidence) (cs : List Claim) :
    review check_42a3bf1a96dd_17 e cs = .matchesText ↔ applies check_42a3bf1a96dd_17 e cs :=
  matches_iff check_42a3bf1a96dd_17 e cs
example : tests check_42a3bf1a96dd_17 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第二十七条（节选）　支持自贸试验区发挥多双边经贸合作机制作用，加强与境外的国际贸易投资合作。
政策表述与事项
-/
def check_42a3bf1a96dd_27 : Rule := ⟨"", [.support], .none, "自贸试验区发挥多双边经贸合作机制作用，加强与境外的国际贸易投资合作"⟩
theorem rule_42a3bf1a96dd_27 (e : Evidence) (cs : List Claim) :
    review check_42a3bf1a96dd_27 e cs = .matchesText ↔ applies check_42a3bf1a96dd_27 e cs :=
  matches_iff check_42a3bf1a96dd_27 e cs
example : tests check_42a3bf1a96dd_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第二十八条（节选）　支持自贸试验区扩大金融领域对外开放，增强金融服务功能，推进科技金融创新，健全金融风险防控体系。
政策表述与事项
-/
def check_42a3bf1a96dd_28 : Rule := ⟨"", [.support], .none, "自贸试验区扩大金融领域对外开放，增强金融服务功能，推进科技金融创新，健全金融风险防控体系"⟩
theorem rule_42a3bf1a96dd_28 (e : Evidence) (cs : List Claim) :
    review check_42a3bf1a96dd_28 e cs = .matchesText ↔ applies check_42a3bf1a96dd_28 e cs :=
  matches_iff check_42a3bf1a96dd_28 e cs
example : tests check_42a3bf1a96dd_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第四十二条（节选）　鼓励自贸试验区内的企业、高校院所在境外设立研发机构，参与国际科技项目合作。
政策表述与事项
-/
def check_42a3bf1a96dd_42 : Rule := ⟨"", [.encourage], .none, "自贸试验区内的企业、高校院所在境外设立研发机构，参与国际科技项目合作"⟩
theorem rule_42a3bf1a96dd_42 (e : Evidence) (cs : List Claim) :
    review check_42a3bf1a96dd_42 e cs = .matchesText ↔ applies check_42a3bf1a96dd_42 e cs :=
  matches_iff check_42a3bf1a96dd_42 e cs
example : tests check_42a3bf1a96dd_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第四十五条（节选）　支持中部、长江经济带其他地区在自贸试验区建设专属物流园，完善与中部、长江经济带其他地区集疏运体系和保税物流网络。
政策表述与事项
-/
def check_42a3bf1a96dd_45 : Rule := ⟨"", [.support], .none, "中部、长江经济带其他地区在自贸试验区建设专属物流园，完善与中部、长江经济带其他地区集疏运体系和保税物流网络"⟩
theorem rule_42a3bf1a96dd_45 (e : Evidence) (cs : List Claim) :
    review check_42a3bf1a96dd_45 e cs = .matchesText ↔ applies check_42a3bf1a96dd_45 e cs :=
  matches_iff check_42a3bf1a96dd_45 e cs
example : tests check_42a3bf1a96dd_45 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第五十四条（节选）　支持自贸试验区放宽企业住所登记条件，按照分类型分业态，推行住所信息申报制、一址多照、一照多址、集群注册、托管登记等便利化措施。
政策表述与事项
-/
def check_42a3bf1a96dd_54 : Rule := ⟨"", [.support], .none, "自贸试验区放宽企业住所登记条件，按照分类型分业态，推行住所信息申报制、一址多照、一照多址、集群注册、托管登记等便利化措施"⟩
theorem rule_42a3bf1a96dd_54 (e : Evidence) (cs : List Claim) :
    review check_42a3bf1a96dd_54 e cs = .matchesText ↔ applies check_42a3bf1a96dd_54 e cs :=
  matches_iff check_42a3bf1a96dd_54 e cs
example : tests check_42a3bf1a96dd_54 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第五十九条（节选）　鼓励和支持信用服务机构开发和创新信用产品，扩大信用服务领域和范围，参与国际合作，推动信用调查、信用评估、信用担保、信用保险等信用产品和服务在行政管理、公共服务、市场交易、生产生活中的应用。
政策表述与事项
-/
def check_42a3bf1a96dd_59 : Rule := ⟨"", [.encourage, .support], .none, "信用服务机构开发和创新信用产品，扩大信用服务领域和范围，参与国际合作，推动信用调查、信用评估、信用担保、信用保险等信用产品和服务在行政管理、公共服务、市场交易、生产生活中的应用"⟩
theorem rule_42a3bf1a96dd_59 (e : Evidence) (cs : List Claim) :
    review check_42a3bf1a96dd_59 e cs = .matchesText ↔ applies check_42a3bf1a96dd_59 e cs :=
  matches_iff check_42a3bf1a96dd_59 e cs
example : tests check_42a3bf1a96dd_59 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第四十四条（节选）　鼓励市场主体探索中医健康养生养老新模式，推动中医药与养老、旅游、文化、体育等健康产业融合发展，开发中医药健康服务项目，推广特色中医药养生健身活动。
政策表述与事项
-/
def check_b4d0975baf0a_44 : Rule := ⟨"", [.encourage], .none, "市场主体探索中医健康养生养老新模式，推动中医药与养老、旅游、文化、体育等健康产业融合发展，开发中医药健康服务项目，推广特色中医药养生健身活动"⟩
theorem rule_b4d0975baf0a_44 (e : Evidence) (cs : List Claim) :
    review check_b4d0975baf0a_44 e cs = .matchesText ↔ applies check_b4d0975baf0a_44 e cs :=
  matches_iff check_b4d0975baf0a_44 e cs
example : tests check_b4d0975baf0a_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第四十五条（节选）　支持中医药企业技术改造、上市融资和兼并重组，提高市场竞争力。
政策表述与事项
-/
def check_b4d0975baf0a_45 : Rule := ⟨"", [.support], .none, "中医药企业技术改造、上市融资和兼并重组，提高市场竞争力"⟩
theorem rule_b4d0975baf0a_45 (e : Evidence) (cs : List Claim) :
    review check_b4d0975baf0a_45 e cs = .matchesText ↔ applies check_b4d0975baf0a_45 e cs :=
  matches_iff check_b4d0975baf0a_45 e cs
example : tests check_b4d0975baf0a_45 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第四十四条（节选）　鼓励教师和校长在教育教学工作中创新教育思想、教育模式和教育方法，形成教学特色和办学风格。
政策表述与事项
-/
def check_ff0a24b463c4_44 : Rule := ⟨"", [.encourage], .none, "教师和校长在教育教学工作中创新教育思想、教育模式和教育方法，形成教学特色和办学风格"⟩
theorem rule_ff0a24b463c4_44 (e : Evidence) (cs : List Claim) :
    review check_ff0a24b463c4_44 e cs = .matchesText ↔ applies check_ff0a24b463c4_44 e cs :=
  matches_iff check_ff0a24b463c4_44 e cs
example : tests check_ff0a24b463c4_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第六条（节选）　鼓励、支持和引导企业事业单位、人民团体、社会组织和个人参与、服务乡村振兴，建立政府、市场、社会协同推进的机制。
政策表述与事项
-/
def check_e980e999d395_6 : Rule := ⟨"", [.encourage, .support, .guide], .none, "企业事业单位、人民团体、社会组织和个人参与、服务乡村振兴，建立政府、市场、社会协同推进的机制"⟩
theorem rule_e980e999d395_6 (e : Evidence) (cs : List Claim) :
    review check_e980e999d395_6 e cs = .matchesText ↔ applies check_e980e999d395_6 e cs :=
  matches_iff check_e980e999d395_6 e cs
example : tests check_e980e999d395_6 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文节选
第十条（节选）　鼓励和支持建设符合市场需求的人力资源服务产业园，以产业集聚区域为依托，形成人力资源公共服务枢纽基地和产业创新发展平台，发挥园区集聚产业、拓展服务、孵化企业、培育市场的功能。
政策表述与事项
-/
def check_e89c8cff8cf9_10 : Rule := ⟨"", [.encourage, .support], .none, "建设符合市场需求的人力资源服务产业园，以产业集聚区域为依托，形成人力资源公共服务枢纽基地和产业创新发展平台，发挥园区集聚产业、拓展服务、孵化企业、培育市场的功能"⟩
theorem rule_e89c8cff8cf9_10 (e : Evidence) (cs : List Claim) :
    review check_e89c8cff8cf9_10 e cs = .matchesText ↔ applies check_e89c8cff8cf9_10 e cs :=
  matches_iff check_e89c8cff8cf9_10 e cs
example : tests check_e89c8cff8cf9_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文节选
第十二条（节选）　鼓励和支持人力资源服务机构与企业、高等院校、科研机构等开展合作，促进人才的供求对接和合理配置。
政策表述与事项
-/
def check_e89c8cff8cf9_12 : Rule := ⟨"", [.encourage, .support], .none, "人力资源服务机构与企业、高等院校、科研机构等开展合作，促进人才的供求对接和合理配置"⟩
theorem rule_e89c8cff8cf9_12 (e : Evidence) (cs : List Claim) :
    review check_e89c8cff8cf9_12 e cs = .matchesText ↔ applies check_e89c8cff8cf9_12 e cs :=
  matches_iff check_e89c8cff8cf9_12 e cs
example : tests check_e89c8cff8cf9_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文节选
第十四条（节选）　鼓励和支持举办国际性和具有区域影响力的人力资源发展论坛、博览会等活动，搭建招才引智、交流展示和创新发展平台，发挥辐射带动作用，提升人力资源服务业影响力。
政策表述与事项
-/
def check_e89c8cff8cf9_14 : Rule := ⟨"", [.encourage, .support], .none, "举办国际性和具有区域影响力的人力资源发展论坛、博览会等活动，搭建招才引智、交流展示和创新发展平台，发挥辐射带动作用，提升人力资源服务业影响力"⟩
theorem rule_e89c8cff8cf9_14 (e : Evidence) (cs : List Claim) :
    review check_e89c8cff8cf9_14 e cs = .matchesText ↔ applies check_e89c8cff8cf9_14 e cs :=
  matches_iff check_e89c8cff8cf9_14 e cs
example : tests check_e89c8cff8cf9_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文节选
第三十六条（节选）　支持人力资源服务行业协会推进行业自律，参与行业相关理论研究、标准制定，搭建行业服务交流平台，加强行业诚信建设，促进行业公平竞争和服务质量提升。
政策表述与事项
-/
def check_e89c8cff8cf9_36 : Rule := ⟨"", [.support], .none, "人力资源服务行业协会推进行业自律，参与行业相关理论研究、标准制定，搭建行业服务交流平台，加强行业诚信建设，促进行业公平竞争和服务质量提升"⟩
theorem rule_e89c8cff8cf9_36 (e : Evidence) (cs : List Claim) :
    review check_e89c8cff8cf9_36 e cs = .matchesText ↔ applies check_e89c8cff8cf9_36 e cs :=
  matches_iff check_e89c8cff8cf9_36 e cs
example : tests check_e89c8cff8cf9_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第二十九条（节选）　支持茶叶生产经营主体构建线上线下相结合的现代营销体系，开展商业模式创新，拓宽销售渠道。
政策表述与事项
-/
def check_77bfe32ea24e_29 : Rule := ⟨"", [.support], .none, "茶叶生产经营主体构建线上线下相结合的现代营销体系，开展商业模式创新，拓宽销售渠道"⟩
theorem rule_77bfe32ea24e_29 (e : Evidence) (cs : List Claim) :
    review check_77bfe32ea24e_29 e cs = .matchesText ↔ applies check_77bfe32ea24e_29 e cs :=
  matches_iff check_77bfe32ea24e_29 e cs
example : tests check_77bfe32ea24e_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第六条（节选）　支持革命老区深化改革、扩大开放，运用市场机制，引进市场主体、项目和资金，促进革命老区发展。
政策表述与事项
-/
def check_c07c8100ec8d_6 : Rule := ⟨"", [.support], .none, "革命老区深化改革、扩大开放，运用市场机制，引进市场主体、项目和资金，促进革命老区发展"⟩
theorem rule_c07c8100ec8d_6 (e : Evidence) (cs : List Claim) :
    review check_c07c8100ec8d_6 e cs = .matchesText ↔ applies check_c07c8100ec8d_6 e cs :=
  matches_iff check_c07c8100ec8d_6 e cs
example : tests check_c07c8100ec8d_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第二十六条（节选）　鼓励企业事业单位、社会团体和个人参与革命老区经济建设，推进教育、科技、文化、卫生、体育等社会事业发展。
政策表述与事项
-/
def check_c07c8100ec8d_26 : Rule := ⟨"", [.encourage], .none, "企业事业单位、社会团体和个人参与革命老区经济建设，推进教育、科技、文化、卫生、体育等社会事业发展"⟩
theorem rule_c07c8100ec8d_26 (e : Evidence) (cs : List Claim) :
    review check_c07c8100ec8d_26 e cs = .matchesText ↔ applies check_c07c8100ec8d_26 e cs :=
  matches_iff check_c07c8100ec8d_26 e cs
example : tests check_c07c8100ec8d_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86cda3b30bb7
原文节选
第二十七条（节选）　鼓励各类学校和社会力量开展信息技术教育培训，培养信息化专业人才。
政策表述与事项
-/
def check_fc111b2819ed_27 : Rule := ⟨"", [.encourage], .none, "各类学校和社会力量开展信息技术教育培训，培养信息化专业人才"⟩
theorem rule_fc111b2819ed_27 (e : Evidence) (cs : List Claim) :
    review check_fc111b2819ed_27 e cs = .matchesText ↔ applies check_fc111b2819ed_27 e cs :=
  matches_iff check_fc111b2819ed_27 e cs
example : tests check_fc111b2819ed_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文节选
第十三条（节选）　鼓励在文化、商业、娱乐、旅游等项目综合开发时，建设全民健身设施。
政策表述与事项
-/
def check_6b7b02789fb2_13 : Rule := ⟨"", [.encourage], .none, "在文化、商业、娱乐、旅游等项目综合开发时，建设全民健身设施"⟩
theorem rule_6b7b02789fb2_13 (e : Evidence) (cs : List Claim) :
    review check_6b7b02789fb2_13 e cs = .matchesText ↔ applies check_6b7b02789fb2_13 e cs :=
  matches_iff check_6b7b02789fb2_13 e cs
example : tests check_6b7b02789fb2_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第五条（节选）　鼓励和支持社会公众参与改革，共同营造勇于改革、敢于创新、崇尚成功、允许试错、宽容失败的社会氛围。
政策表述与事项
-/
def check_48e33b1633c8_5 : Rule := ⟨"", [.encourage, .support], .none, "社会公众参与改革，共同营造勇于改革、敢于创新、崇尚成功、允许试错、宽容失败的社会氛围"⟩
theorem rule_48e33b1633c8_5 (e : Evidence) (cs : List Claim) :
    review check_48e33b1633c8_5 e cs = .matchesText ↔ applies check_48e33b1633c8_5 e cs :=
  matches_iff check_48e33b1633c8_5 e cs
example : tests check_48e33b1633c8_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第二十二条（节选）　鼓励和支持基层进行差别化探索，建立与基层改革实际需要相匹配的权责体系，为基层开展改革探索提供政策咨询和业务指导，发挥基层积极性和创造力。
政策表述与事项
-/
def check_48e33b1633c8_22 : Rule := ⟨"", [.encourage, .support], .none, "基层进行差别化探索，建立与基层改革实际需要相匹配的权责体系，为基层开展改革探索提供政策咨询和业务指导，发挥基层积极性和创造力"⟩
theorem rule_48e33b1633c8_22 (e : Evidence) (cs : List Claim) :
    review check_48e33b1633c8_22 e cs = .matchesText ↔ applies check_48e33b1633c8_22 e cs :=
  matches_iff check_48e33b1633c8_22 e cs
example : tests check_48e33b1633c8_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第三十六条（节选）　县级以上人民政府鼓励和支持公共图书馆与旅游景区、星级酒店和等级民宿等单位开展合作，探索科学、合理的文化旅游融合发展模式。
政策表述与事项
-/
def check_50741d75a530_36 : Rule := ⟨"县级以上人民政府", [.encourage, .support], .none, "公共图书馆与旅游景区、星级酒店和等级民宿等单位开展合作，探索科学、合理的文化旅游融合发展模式"⟩
theorem rule_50741d75a530_36 (e : Evidence) (cs : List Claim) :
    review check_50741d75a530_36 e cs = .matchesText ↔ applies check_50741d75a530_36 e cs :=
  matches_iff check_50741d75a530_36 e cs
example : tests check_50741d75a530_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第三十八条（节选）　鼓励和支持公共图书馆与高等院校、科研机构联合开展古籍保护基础性研究，发挥科技保护支撑作用，推动古籍保护关键技术突破和修复设备研发；
政策表述与事项
-/
def check_50741d75a530_38 : Rule := ⟨"", [.encourage, .support], .none, "公共图书馆与高等院校、科研机构联合开展古籍保护基础性研究，发挥科技保护支撑作用，推动古籍保护关键技术突破和修复设备研发"⟩
theorem rule_50741d75a530_38 (e : Evidence) (cs : List Claim) :
    review check_50741d75a530_38 e cs = .matchesText ↔ applies check_50741d75a530_38 e cs :=
  matches_iff check_50741d75a530_38 e cs
example : tests check_50741d75a530_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文节选
第十条（节选）　鼓励、支持公民、法人和其他组织，向公众提供公共文化设施和产品，开展公共文化活动和服务。
政策表述与事项
-/
def check_944564c8d6fe_10 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织，向公众提供公共文化设施和产品，开展公共文化活动和服务"⟩
theorem rule_944564c8d6fe_10 (e : Evidence) (cs : List Claim) :
    review check_944564c8d6fe_10 e cs = .matchesText ↔ applies check_944564c8d6fe_10 e cs :=
  matches_iff check_944564c8d6fe_10 e cs
example : tests check_944564c8d6fe_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文节选
第十九条（节选）　鼓励和支持公民、法人和其他组织兴建、捐建或者与政府部门合作建设公共文化设施，依法参与公共文化设施的运营和管理。
政策表述与事项
-/
def check_944564c8d6fe_19 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织兴建、捐建或者与政府部门合作建设公共文化设施，依法参与公共文化设施的运营和管理"⟩
theorem rule_944564c8d6fe_19 (e : Evidence) (cs : List Claim) :
    review check_944564c8d6fe_19 e cs = .matchesText ↔ applies check_944564c8d6fe_19 e cs :=
  matches_iff check_944564c8d6fe_19 e cs
example : tests check_944564c8d6fe_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文节选
第三十七条（节选）　鼓励和支持公民、法人和其他组织通过资助项目、赞助活动，提供设施、产品和服务等方式参与公共文化服务。
政策表述与事项
-/
def check_944564c8d6fe_37 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过资助项目、赞助活动，提供设施、产品和服务等方式参与公共文化服务"⟩
theorem rule_944564c8d6fe_37 (e : Evidence) (cs : List Claim) :
    review check_944564c8d6fe_37 e cs = .matchesText ↔ applies check_944564c8d6fe_37 e cs :=
  matches_iff check_944564c8d6fe_37 e cs
example : tests check_944564c8d6fe_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第二十三条（节选）　支持政府法律顾问、公职律师参与行政应诉、行政复议、行政裁决、行政调解等法律事务，为国家机关依法履职提供公共法律服务。
政策表述与事项
-/
def check_bd33d7233293_23 : Rule := ⟨"", [.support], .none, "政府法律顾问、公职律师参与行政应诉、行政复议、行政裁决、行政调解等法律事务，为国家机关依法履职提供公共法律服务"⟩
theorem rule_bd33d7233293_23 (e : Evidence) (cs : List Claim) :
    review check_bd33d7233293_23 e cs = .matchesText ↔ applies check_bd33d7233293_23 e cs :=
  matches_iff check_bd33d7233293_23 e cs
example : tests check_bd33d7233293_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cf4e96b0dd3
原文节选
第三十三条（节选）　鼓励依托公共法律服务实体平台，开展面向农村偏远地区的流动公共法律服务，拓展公共法律服务覆盖面。
政策表述与事项
-/
def check_bd33d7233293_33 : Rule := ⟨"", [.encourage], .none, "依托公共法律服务实体平台，开展面向农村偏远地区的流动公共法律服务，拓展公共法律服务覆盖面"⟩
theorem rule_bd33d7233293_33 (e : Evidence) (cs : List Claim) :
    review check_bd33d7233293_33 e cs = .matchesText ↔ applies check_bd33d7233293_33 e cs :=
  matches_iff check_bd33d7233293_33 e cs
example : tests check_bd33d7233293_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第十八条（节选）　支持和引导社会力量运营管理政府投资、资助的养老服务设施。
政策表述与事项
-/
def check_1fe3565e0c3c_18 : Rule := ⟨"", [.support, .guide], .none, "社会力量运营管理政府投资、资助的养老服务设施"⟩
theorem rule_1fe3565e0c3c_18 (e : Evidence) (cs : List Claim) :
    review check_1fe3565e0c3c_18 e cs = .matchesText ↔ applies check_1fe3565e0c3c_18 e cs :=
  matches_iff check_1fe3565e0c3c_18 e cs
example : tests check_1fe3565e0c3c_18 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第二十五条（节选）　支持乡镇福利院配齐工作人员，增加养老服务指导功能，将专业养老服务延伸至农村老年人家庭。
政策表述与事项
-/
def check_1fe3565e0c3c_25 : Rule := ⟨"", [.support], .none, "乡镇福利院配齐工作人员，增加养老服务指导功能，将专业养老服务延伸至农村老年人家庭"⟩
theorem rule_1fe3565e0c3c_25 (e : Evidence) (cs : List Claim) :
    review check_1fe3565e0c3c_25 e cs = .matchesText ↔ applies check_1fe3565e0c3c_25 e cs :=
  matches_iff check_1fe3565e0c3c_25 e cs
example : tests check_1fe3565e0c3c_25 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第二十六条（节选）　支持医疗卫生机构为老年人提供家庭病床、上门巡诊等医疗服务，并按照国家规定将相关服务项目纳入医保支付范围，合理确定医保支付标准。
政策表述与事项
-/
def check_1fe3565e0c3c_26 : Rule := ⟨"", [.support], .none, "医疗卫生机构为老年人提供家庭病床、上门巡诊等医疗服务，并按照国家规定将相关服务项目纳入医保支付范围，合理确定医保支付标准"⟩
theorem rule_1fe3565e0c3c_26 (e : Evidence) (cs : List Claim) :
    review check_1fe3565e0c3c_26 e cs = .matchesText ↔ applies check_1fe3565e0c3c_26 e cs :=
  matches_iff check_1fe3565e0c3c_26 e cs
example : tests check_1fe3565e0c3c_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第三十一条（节选）　支持社区引入专业养老服务机构、医疗卫生机构、教育机构、社会组织，发展社区嵌入式养老服务，收集和转介养老服务需求，推进社区公共服务设施综合利用，建设养老服务综合体。
政策表述与事项
-/
def check_1fe3565e0c3c_31 : Rule := ⟨"", [.support], .none, "社区引入专业养老服务机构、医疗卫生机构、教育机构、社会组织，发展社区嵌入式养老服务，收集和转介养老服务需求，推进社区公共服务设施综合利用，建设养老服务综合体"⟩
theorem rule_1fe3565e0c3c_31 (e : Evidence) (cs : List Claim) :
    review check_1fe3565e0c3c_31 e cs = .matchesText ↔ applies check_1fe3565e0c3c_31 e cs :=
  matches_iff check_1fe3565e0c3c_31 e cs
example : tests check_1fe3565e0c3c_31 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第三十二条（节选）　支持养老服务机构运营社区养老服务设施，为居家老年人提供助餐、助浴、助医、助洁、助行、助急或者照料护理等服务。
政策表述与事项
-/
def check_1fe3565e0c3c_32 : Rule := ⟨"", [.support], .none, "养老服务机构运营社区养老服务设施，为居家老年人提供助餐、助浴、助医、助洁、助行、助急或者照料护理等服务"⟩
theorem rule_1fe3565e0c3c_32 (e : Evidence) (cs : List Claim) :
    review check_1fe3565e0c3c_32 e cs = .matchesText ↔ applies check_1fe3565e0c3c_32 e cs :=
  matches_iff check_1fe3565e0c3c_32 e cs
example : tests check_1fe3565e0c3c_32 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第三十五条（节选）　鼓励和支持有条件的集体经济组织、村民委员会依法将集体经济收益，用于为本集体老年人提供养老服务。
政策表述与资格
-/
def check_1fe3565e0c3c_35 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "集体经济组织、村民委员会依法将集体经济收益，用于为本集体老年人提供养老服务"⟩
theorem rule_1fe3565e0c3c_35 (e : Evidence) (cs : List Claim) :
    review check_1fe3565e0c3c_35 e cs = .matchesText ↔ applies check_1fe3565e0c3c_35 e cs :=
  matches_iff check_1fe3565e0c3c_35 e cs
example : tests check_1fe3565e0c3c_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第四十七条（节选）　支持养老机构与医疗卫生机构通过签约等形式开展协议合作，建立康复病床、预约就诊、急诊就诊等医疗服务绿色通道，为老年人提供便捷就医服务。
政策表述与事项
-/
def check_1fe3565e0c3c_47 : Rule := ⟨"", [.support], .none, "养老机构与医疗卫生机构通过签约等形式开展协议合作，建立康复病床、预约就诊、急诊就诊等医疗服务绿色通道，为老年人提供便捷就医服务"⟩
theorem rule_1fe3565e0c3c_47 (e : Evidence) (cs : List Claim) :
    review check_1fe3565e0c3c_47 e cs = .matchesText ↔ applies check_1fe3565e0c3c_47 e cs :=
  matches_iff check_1fe3565e0c3c_47 e cs
example : tests check_1fe3565e0c3c_47 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第五十条（节选）　支持养老机构设立的医疗卫生机构与有关医疗卫生机构合作，依托互联网医院开展远程诊疗、慢性病管理、康复护理指导等服务，推进优质医疗资源扩容下沉。
政策表述与事项
-/
def check_1fe3565e0c3c_50 : Rule := ⟨"", [.support], .none, "养老机构设立的医疗卫生机构与有关医疗卫生机构合作，依托互联网医院开展远程诊疗、慢性病管理、康复护理指导等服务，推进优质医疗资源扩容下沉"⟩
theorem rule_1fe3565e0c3c_50 (e : Evidence) (cs : List Claim) :
    review check_1fe3565e0c3c_50 e cs = .matchesText ↔ applies check_1fe3565e0c3c_50 e cs :=
  matches_iff check_1fe3565e0c3c_50 e cs
example : tests check_1fe3565e0c3c_50 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第五十一条（节选）　支持医疗卫生机构为老年人提供中医健康咨询评估、干预调理、随访管理等治未病服务，并与养老服务机构开展合作，提供中医药服务。
政策表述与事项
-/
def check_1fe3565e0c3c_51 : Rule := ⟨"", [.support], .none, "医疗卫生机构为老年人提供中医健康咨询评估、干预调理、随访管理等治未病服务，并与养老服务机构开展合作，提供中医药服务"⟩
theorem rule_1fe3565e0c3c_51 (e : Evidence) (cs : List Claim) :
    review check_1fe3565e0c3c_51 e cs = .matchesText ↔ applies check_1fe3565e0c3c_51 e cs :=
  matches_iff check_1fe3565e0c3c_51 e cs
example : tests check_1fe3565e0c3c_51 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第六十九条（节选）　鼓励企业面向居家、社区、机构等场景，开发养老服务管理系统、为老服务平台等，为老年人提供健康管理、紧急救援、精神慰藉、服务预约、物品代购等服务。
政策表述与事项
-/
def check_1fe3565e0c3c_69 : Rule := ⟨"", [.encourage], .none, "企业面向居家、社区、机构等场景，开发养老服务管理系统、为老服务平台等，为老年人提供健康管理、紧急救援、精神慰藉、服务预约、物品代购等服务"⟩
theorem rule_1fe3565e0c3c_69 (e : Evidence) (cs : List Claim) :
    review check_1fe3565e0c3c_69 e cs = .matchesText ↔ applies check_1fe3565e0c3c_69 e cs :=
  matches_iff check_1fe3565e0c3c_69 e cs
example : tests check_1fe3565e0c3c_69 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第三十八条（节选）　鼓励和支持农产品生产经营者选用优质特色农产品品种，采用绿色生产技术和全程质量控制技术，生产绿色优质农产品。
政策表述与事项
-/
def check_c543ab12af9d_38 : Rule := ⟨"", [.encourage, .support], .none, "农产品生产经营者选用优质特色农产品品种，采用绿色生产技术和全程质量控制技术，生产绿色优质农产品"⟩
theorem rule_c543ab12af9d_38 (e : Evidence) (cs : List Claim) :
    review check_c543ab12af9d_38 e cs = .matchesText ↔ applies check_c543ab12af9d_38 e cs :=
  matches_iff check_c543ab12af9d_38 e cs
example : tests check_c543ab12af9d_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d44a3351fb
原文节选
第十条（节选）　鼓励科技人员依照国家有关规定通过技术转让、技术入股、技术咨询与服务等形式，加快农村可再生能源科技成果转化。
政策表述与事项
-/
def check_93db01053232_10 : Rule := ⟨"", [.encourage], .none, "科技人员依照国家有关规定通过技术转让、技术入股、技术咨询与服务等形式，加快农村可再生能源科技成果转化"⟩
theorem rule_93db01053232_10 (e : Evidence) (cs : List Claim) :
    review check_93db01053232_10 e cs = .matchesText ↔ applies check_93db01053232_10 e cs :=
  matches_iff check_93db01053232_10 e cs
example : tests check_93db01053232_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第三条（节选）　支持、引导承包方依法、自愿、有偿地进行土地承包经营权流转，促进生产要素的合理流动和优化配置，提高农业规模化经营水平。
政策表述与事项
-/
def check_5f82e110aae9_3 : Rule := ⟨"", [.support, .guide], .none, "承包方依法、自愿、有偿地进行土地承包经营权流转，促进生产要素的合理流动和优化配置，提高农业规模化经营水平"⟩
theorem rule_5f82e110aae9_3 (e : Evidence) (cs : List Claim) :
    review check_5f82e110aae9_3 e cs = .matchesText ↔ applies check_5f82e110aae9_3 e cs :=
  matches_iff check_5f82e110aae9_3 e cs
example : tests check_5f82e110aae9_3 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第十四条（节选）　鼓励开展扶贫领域的国际交流与合作，引进境外资金参与农村扶贫。
政策表述与事项
-/
def check_26c40f5c1c83_14 : Rule := ⟨"", [.encourage], .none, "开展扶贫领域的国际交流与合作，引进境外资金参与农村扶贫"⟩
theorem rule_26c40f5c1c83_14 (e : Evidence) (cs : List Claim) :
    review check_26c40f5c1c83_14 e cs = .matchesText ↔ applies check_26c40f5c1c83_14 e cs :=
  matches_iff check_26c40f5c1c83_14 e cs
example : tests check_26c40f5c1c83_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第十五条（节选）　鼓励分洪区内的居民到安全区（台）建房定居，有关部门应提供方便，给予优惠。
政策表述与事项
-/
def check_65e679f0a48d_15 : Rule := ⟨"", [.encourage], .none, "分洪区内的居民到安全区（台）建房定居，有关部门应提供方便，给予优惠"⟩
theorem rule_65e679f0a48d_15 (e : Evidence) (cs : List Claim) :
    review check_65e679f0a48d_15 e cs = .matchesText ↔ applies check_65e679f0a48d_15 e cs :=
  matches_iff check_65e679f0a48d_15 e cs
example : tests check_65e679f0a48d_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第二十七条（节选）　鼓励和支持华侨在本省依法设立研究开发机构，研究开发新技术、新产品、新工艺。
政策表述与事项
-/
def check_e4b29cf23f13_27 : Rule := ⟨"", [.encourage, .support], .none, "华侨在本省依法设立研究开发机构，研究开发新技术、新产品、新工艺"⟩
theorem rule_e4b29cf23f13_27 (e : Evidence) (cs : List Claim) :
    review check_e4b29cf23f13_27 e cs = .matchesText ↔ applies check_e4b29cf23f13_27 e cs :=
  matches_iff check_e4b29cf23f13_27 e cs
example : tests check_e4b29cf23f13_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第二十九条（节选）　鼓励和引导华侨在战略性新兴产业、现代服务业和现代农业等领域创新创业，参与本省经济和社会建设。
政策表述与事项
-/
def check_e4b29cf23f13_29 : Rule := ⟨"", [.encourage, .guide], .none, "华侨在战略性新兴产业、现代服务业和现代农业等领域创新创业，参与本省经济和社会建设"⟩
theorem rule_e4b29cf23f13_29 (e : Evidence) (cs : List Claim) :
    review check_e4b29cf23f13_29 e cs = .matchesText ↔ applies check_e4b29cf23f13_29 e cs :=
  matches_iff check_e4b29cf23f13_29 e cs
example : tests check_e4b29cf23f13_29 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第四十一条（节选）　鼓励居民使用节水型生活器具，循环利用水资源，提高生活用水效率。
政策表述与事项
-/
def check_8d89cff50cae_41 : Rule := ⟨"", [.encourage], .none, "居民使用节水型生活器具，循环利用水资源，提高生活用水效率"⟩
theorem rule_8d89cff50cae_41 (e : Evidence) (cs : List Claim) :
    review check_8d89cff50cae_41 e cs = .matchesText ↔ applies check_8d89cff50cae_41 e cs :=
  matches_iff check_8d89cff50cae_41 e cs
example : tests check_8d89cff50cae_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第三十四条（节选）　鼓励和支持工业企业采取改进设计、使用清洁能源和原料、采用先进工艺技术与设备等措施，促进清洁生产，综合治理废水、废气、废渣，从源头削减污染。
政策表述与事项
-/
def check_5be3f7717b57_34 : Rule := ⟨"", [.encourage, .support], .none, "工业企业采取改进设计、使用清洁能源和原料、采用先进工艺技术与设备等措施，促进清洁生产，综合治理废水、废气、废渣，从源头削减污染"⟩
theorem rule_5be3f7717b57_34 (e : Evidence) (cs : List Claim) :
    review check_5be3f7717b57_34 e cs = .matchesText ↔ applies check_5be3f7717b57_34 e cs :=
  matches_iff check_5be3f7717b57_34 e cs
example : tests check_5be3f7717b57_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第八十条（节选）　鼓励和支持社会资本投入大气环境保护，推行大气污染第三方防治，由排污者委托专业市场主体进行大气污染防治，提高大气污染防治专业化水平。
政策表述与事项
-/
def check_5be3f7717b57_80 : Rule := ⟨"", [.encourage, .support], .none, "社会资本投入大气环境保护，推行大气污染第三方防治，由排污者委托专业市场主体进行大气污染防治，提高大气污染防治专业化水平"⟩
theorem rule_5be3f7717b57_80 (e : Evidence) (cs : List Claim) :
    review check_5be3f7717b57_80 e cs = .matchesText ↔ applies check_5be3f7717b57_80 e cs :=
  matches_iff check_5be3f7717b57_80 e cs
example : tests check_5be3f7717b57_80 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第六条（节选）　鼓励和支持社会组织、志愿者和个人参与学校安全工作，维护学校安全。
政策表述与事项
-/
def check_baff3bd55a11_6 : Rule := ⟨"", [.encourage, .support], .none, "社会组织、志愿者和个人参与学校安全工作，维护学校安全"⟩
theorem rule_baff3bd55a11_6 (e : Evidence) (cs : List Claim) :
    review check_baff3bd55a11_6 e cs = .matchesText ↔ applies check_baff3bd55a11_6 e cs :=
  matches_iff check_baff3bd55a11_6 e cs
example : tests check_baff3bd55a11_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第二十二条（节选）　鼓励中小学校、幼儿园学生父母或者其他监护人、家长委员会参与学校安全工作，建立学校志愿者队伍，协助维护校园秩序。
政策表述与事项
-/
def check_baff3bd55a11_22 : Rule := ⟨"", [.encourage], .none, "中小学校、幼儿园学生父母或者其他监护人、家长委员会参与学校安全工作，建立学校志愿者队伍，协助维护校园秩序"⟩
theorem rule_baff3bd55a11_22 (e : Evidence) (cs : List Claim) :
    review check_baff3bd55a11_22 e cs = .matchesText ↔ applies check_baff3bd55a11_22 e cs :=
  matches_iff check_baff3bd55a11_22 e cs
example : tests check_baff3bd55a11_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754404adc21549
原文节选
第十七条（节选）　支持保险机构开发适应中小企业需求的保险产品，提高信用保险和贷款保证保险的覆盖率。
政策表述与事项
-/
def check_d76a19df33c5_17 : Rule := ⟨"", [.support], .none, "保险机构开发适应中小企业需求的保险产品，提高信用保险和贷款保证保险的覆盖率"⟩
theorem rule_d76a19df33c5_17 (e : Evidence) (cs : List Claim) :
    review check_d76a19df33c5_17 e cs = .matchesText ↔ applies check_d76a19df33c5_17 e cs :=
  matches_iff check_d76a19df33c5_17 e cs
example : tests check_d76a19df33c5_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cc1cc4f181194
原文节选
第十四条（节选）　支持企业与研究开发机构、高等院校、职业技术学校及科技中介服务机构联合建立实习实践等教学科研基地，共同培养科技成果转化人才。
政策表述与事项
-/
def check_3c92c55ac398_14 : Rule := ⟨"", [.support], .none, "企业与研究开发机构、高等院校、职业技术学校及科技中介服务机构联合建立实习实践等教学科研基地，共同培养科技成果转化人才"⟩
theorem rule_3c92c55ac398_14 (e : Evidence) (cs : List Claim) :
    review check_3c92c55ac398_14 e cs = .matchesText ↔ applies check_3c92c55ac398_14 e cs :=
  matches_iff check_3c92c55ac398_14 e cs
example : tests check_3c92c55ac398_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad848b5aaa
原文节选
第十一条（节选）　支持农民专业合作社发展的其他税收优惠政策，按照国家有关规定执行。
政策表述与事项
-/
def check_a62a4bae143c_11 : Rule := ⟨"", [.support], .none, "农民专业合作社发展的其他税收优惠政策，按照国家有关规定执行"⟩
theorem rule_a62a4bae143c_11 (e : Evidence) (cs : List Claim) :
    review check_a62a4bae143c_11 e cs = .matchesText ↔ applies check_a62a4bae143c_11 e cs :=
  matches_iff check_a62a4bae143c_11 e cs
example : tests check_a62a4bae143c_11 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第十六条（节选）　鼓励房地产开发企业开发普通居民住宅，逐步改善居民的居住条件。
政策表述与事项
-/
def check_fda55aeaff0f_16 : Rule := ⟨"", [.encourage], .none, "房地产开发企业开发普通居民住宅，逐步改善居民的居住条件"⟩
theorem rule_fda55aeaff0f_16 (e : Evidence) (cs : List Claim) :
    review check_fda55aeaff0f_16 e cs = .matchesText ↔ applies check_fda55aeaff0f_16 e cs :=
  matches_iff check_fda55aeaff0f_16 e cs
example : tests check_fda55aeaff0f_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第三十条（节选）　支持和鼓励社会组织、企事业单位或者公民个人向依法成立的奖励教师的基金组织捐助资金，对老师进行奖励。
政策表述与事项
-/
def check_db3efb96d407_30 : Rule := ⟨"", [.support, .encourage], .none, "社会组织、企事业单位或者公民个人向依法成立的奖励教师的基金组织捐助资金，对老师进行奖励"⟩
theorem rule_db3efb96d407_30 (e : Evidence) (cs : List Claim) :
    review check_db3efb96d407_30 e cs = .matchesText ↔ applies check_db3efb96d407_30 e cs :=
  matches_iff check_db3efb96d407_30 e cs
example : tests check_db3efb96d407_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第七条（节选）　鼓励开展烟叶种植科学研究和技术开发，提高烟叶质量。
政策表述与事项
-/
def check_2ebef7767791_7 : Rule := ⟨"", [.encourage], .none, "开展烟叶种植科学研究和技术开发，提高烟叶质量"⟩
theorem rule_2ebef7767791_7 (e : Evidence) (cs : List Claim) :
    review check_2ebef7767791_7 e cs = .matchesText ↔ applies check_2ebef7767791_7 e cs :=
  matches_iff check_2ebef7767791_7 e cs
example : tests check_2ebef7767791_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第十八条（节选）　鼓励为高龄、失能以及计划生育特殊家庭等行动不便或者确有困难的老年人，提供定期体检、上门巡诊、社区护理、家庭病床等基本医疗服务。
政策表述与事项
-/
def check_ae7d3f2562ee_18 : Rule := ⟨"", [.encourage], .none, "为高龄、失能以及计划生育特殊家庭等行动不便或者确有困难的老年人，提供定期体检、上门巡诊、社区护理、家庭病床等基本医疗服务"⟩
theorem rule_ae7d3f2562ee_18 (e : Evidence) (cs : List Claim) :
    review check_ae7d3f2562ee_18 e cs = .matchesText ↔ applies check_ae7d3f2562ee_18 e cs :=
  matches_iff check_ae7d3f2562ee_18 e cs
example : tests check_ae7d3f2562ee_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第十二条（节选）　鼓励农村普通高中因地制宜地开设职业教育课程，适当增加职业教育教学内容。
政策表述与事项
-/
def check_f1126cabf11c_12 : Rule := ⟨"", [.encourage], .none, "农村普通高中因地制宜地开设职业教育课程，适当增加职业教育教学内容"⟩
theorem rule_f1126cabf11c_12 (e : Evidence) (cs : List Claim) :
    review check_f1126cabf11c_12 e cs = .matchesText ↔ applies check_f1126cabf11c_12 e cs :=
  matches_iff check_f1126cabf11c_12 e cs
example : tests check_f1126cabf11c_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第十六条（节选）　鼓励职业学校和职业培训机构积极引进境外资金、人才、教材和设备，加强境内外交流和合作，学习借鉴先进的职业教育教学方法、管理手段、教育模式，提高职业教育的水平和质量。
政策表述与事项
-/
def check_f1126cabf11c_16 : Rule := ⟨"", [.encourage], .none, "职业学校和职业培训机构积极引进境外资金、人才、教材和设备，加强境内外交流和合作，学习借鉴先进的职业教育教学方法、管理手段、教育模式，提高职业教育的水平和质量"⟩
theorem rule_f1126cabf11c_16 (e : Evidence) (cs : List Claim) :
    review check_f1126cabf11c_16 e cs = .matchesText ↔ applies check_f1126cabf11c_16 e cs :=
  matches_iff check_f1126cabf11c_16 e cs
example : tests check_f1126cabf11c_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第十五条（节选）　鼓励企业与国际国内同行业先进企业能效指标进行对比分析，通过管理和技术等措施，达到更高能效水平。
政策表述与事项
-/
def check_60eb3371f326_15 : Rule := ⟨"", [.encourage], .none, "企业与国际国内同行业先进企业能效指标进行对比分析，通过管理和技术等措施，达到更高能效水平"⟩
theorem rule_60eb3371f326_15 (e : Evidence) (cs : List Claim) :
    review check_60eb3371f326_15 e cs = .matchesText ↔ applies check_60eb3371f326_15 e cs :=
  matches_iff check_60eb3371f326_15 e cs
example : tests check_60eb3371f326_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第二十九条（节选）　鼓励工业企业采用高效节能的电动机、锅炉、窑炉、风机、泵类等设备，采用热电联产、余热余压利用、洁净煤以及先进的用能监测和控制技术。
政策表述与事项
-/
def check_60eb3371f326_29 : Rule := ⟨"", [.encourage], .none, "工业企业采用高效节能的电动机、锅炉、窑炉、风机、泵类等设备，采用热电联产、余热余压利用、洁净煤以及先进的用能监测和控制技术"⟩
theorem rule_60eb3371f326_29 (e : Evidence) (cs : List Claim) :
    review check_60eb3371f326_29 e cs = .matchesText ↔ applies check_60eb3371f326_29 e cs :=
  matches_iff check_60eb3371f326_29 e cs
example : tests check_60eb3371f326_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1034b16579c
原文节选
第三十七条（节选）　鼓励企业采用新技术、新工艺、新设备、新材料，进行节能技术改造。
政策表述与事项
-/
def check_60eb3371f326_37 : Rule := ⟨"", [.encourage], .none, "企业采用新技术、新工艺、新设备、新材料，进行节能技术改造"⟩
theorem rule_60eb3371f326_37 (e : Evidence) (cs : List Claim) :
    review check_60eb3371f326_37 e cs = .matchesText ↔ applies check_60eb3371f326_37 e cs :=
  matches_iff check_60eb3371f326_37 e cs
example : tests check_60eb3371f326_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第五十三条（节选）　鼓励单位和个人在公安机关交通管理部门的组织下，提供道路交通安全志愿服务。
政策表述与事项
-/
def check_c95c89e21102_53 : Rule := ⟨"", [.encourage], .none, "单位和个人在公安机关交通管理部门的组织下，提供道路交通安全志愿服务"⟩
theorem rule_c95c89e21102_53 (e : Evidence) (cs : List Claim) :
    review check_c95c89e21102_53 e cs = .matchesText ↔ applies check_c95c89e21102_53 e cs :=
  matches_iff check_c95c89e21102_53 e cs
example : tests check_c95c89e21102_53 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第三十六条（节选）　鼓励国家机关、人民团体、企业事业单位、社会组织建立职工家长学校，宣传家庭教育方面的法律法规，组织开展家庭教育指导活动。
政策表述与事项
-/
def check_ab603a8d45d2_36 : Rule := ⟨"", [.encourage], .none, "国家机关、人民团体、企业事业单位、社会组织建立职工家长学校，宣传家庭教育方面的法律法规，组织开展家庭教育指导活动"⟩
theorem rule_ab603a8d45d2_36 (e : Evidence) (cs : List Claim) :
    review check_ab603a8d45d2_36 e cs = .matchesText ↔ applies check_ab603a8d45d2_36 e cs :=
  matches_iff check_ab603a8d45d2_36 e cs
example : tests check_ab603a8d45d2_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第四十一条（节选）　鼓励和支持家庭教育服务机构开展公益性的家庭教育服务活动，研发家庭教育服务新媒体产品。
政策表述与事项
-/
def check_ab603a8d45d2_41 : Rule := ⟨"", [.encourage, .support], .none, "家庭教育服务机构开展公益性的家庭教育服务活动，研发家庭教育服务新媒体产品"⟩
theorem rule_ab603a8d45d2_41 (e : Evidence) (cs : List Claim) :
    review check_ab603a8d45d2_41 e cs = .matchesText ↔ applies check_ab603a8d45d2_41 e cs :=
  matches_iff check_ab603a8d45d2_41 e cs
example : tests check_ab603a8d45d2_41 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第四十二条（节选）　鼓励和支持家庭教育服务机构建立行业自治组织，制定家庭教育服务行业团体标准，加强行业自律，组织家庭教育服务从业人员培训，提高家庭教育服务从业人员的业务能力。
政策表述与事项
-/
def check_ab603a8d45d2_42 : Rule := ⟨"", [.encourage, .support], .none, "家庭教育服务机构建立行业自治组织，制定家庭教育服务行业团体标准，加强行业自律，组织家庭教育服务从业人员培训，提高家庭教育服务从业人员的业务能力"⟩
theorem rule_ab603a8d45d2_42 (e : Evidence) (cs : List Claim) :
    review check_ab603a8d45d2_42 e cs = .matchesText ↔ applies check_ab603a8d45d2_42 e cs :=
  matches_iff check_ab603a8d45d2_42 e cs
example : tests check_ab603a8d45d2_42 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第四十一条（节选）　鼓励和支持金融保险机构参与平安建设，发挥防范灾害事故、整合社会服务资源、预防和减少矛盾纠纷等作用。
政策表述与事项
-/
def check_1f657c3caf6d_41 : Rule := ⟨"", [.encourage, .support], .none, "金融保险机构参与平安建设，发挥防范灾害事故、整合社会服务资源、预防和减少矛盾纠纷等作用"⟩
theorem rule_1f657c3caf6d_41 (e : Evidence) (cs : List Claim) :
    review check_1f657c3caf6d_41 e cs = .matchesText ↔ applies check_1f657c3caf6d_41 e cs :=
  matches_iff check_1f657c3caf6d_41 e cs
example : tests check_1f657c3caf6d_41 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第三十条（节选）　鼓励社会组织依法设立广播电视节目制作经营单位，投资制作优质广播电视节目和信息网络视听节目。
政策表述与事项
-/
def check_361ff688f952_30 : Rule := ⟨"", [.encourage], .none, "社会组织依法设立广播电视节目制作经营单位，投资制作优质广播电视节目和信息网络视听节目"⟩
theorem rule_361ff688f952_30 (e : Evidence) (cs : List Claim) :
    review check_361ff688f952_30 e cs = .matchesText ↔ applies check_361ff688f952_30 e cs :=
  matches_iff check_361ff688f952_30 e cs
example : tests check_361ff688f952_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第四十条（节选）　鼓励社会资本依法投入广播电视公共服务，拓宽公共服务资金来源渠道。
政策表述与事项
-/
def check_361ff688f952_40 : Rule := ⟨"", [.encourage], .none, "社会资本依法投入广播电视公共服务，拓宽公共服务资金来源渠道"⟩
theorem rule_361ff688f952_40 (e : Evidence) (cs : List Claim) :
    review check_361ff688f952_40 e cs = .matchesText ↔ applies check_361ff688f952_40 e cs :=
  matches_iff check_361ff688f952_40 e cs
example : tests check_361ff688f952_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第十一条（节选）　鼓励和支持开发区在管理工作中，推行政企分开、政资分开，实行管理机构与运营企业分离的制度，管理机构负责开发区的政策制定、发展规划、行政审批、投资促进、企业服务等工作，专业运营企业负责开发区的区域开发、投融资、基础设施建设、招商引资、专业服务等工作。
政策表述与事项
-/
def check_6bc1d3a5fdd7_11 : Rule := ⟨"", [.encourage, .support], .none, "开发区在管理工作中，推行政企分开、政资分开，实行管理机构与运营企业分离的制度，管理机构负责开发区的政策制定、发展规划、行政审批、投资促进、企业服务等工作，专业运营企业负责开发区的区域开发、投融资、基础设施建设、招商引资、专业服务等工作"⟩
theorem rule_6bc1d3a5fdd7_11 (e : Evidence) (cs : List Claim) :
    review check_6bc1d3a5fdd7_11 e cs = .matchesText ↔ applies check_6bc1d3a5fdd7_11 e cs :=
  matches_iff check_6bc1d3a5fdd7_11 e cs
example : tests check_6bc1d3a5fdd7_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第二十八条（节选）　支持开发区发展科技咨询、现代物流、知识产权服务、金融服务、法律服务、资产评估、信用评级、人力资源服务等服务业，为开发区的生产经营和创新创业活动提供服务。
政策表述与事项
-/
def check_6bc1d3a5fdd7_28 : Rule := ⟨"", [.support], .none, "开发区发展科技咨询、现代物流、知识产权服务、金融服务、法律服务、资产评估、信用评级、人力资源服务等服务业，为开发区的生产经营和创新创业活动提供服务"⟩
theorem rule_6bc1d3a5fdd7_28 (e : Evidence) (cs : List Claim) :
    review check_6bc1d3a5fdd7_28 e cs = .matchesText ↔ applies check_6bc1d3a5fdd7_28 e cs :=
  matches_iff check_6bc1d3a5fdd7_28 e cs
example : tests check_6bc1d3a5fdd7_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第二十条（节选）　支持有志愿服务需求的组织和个人，通过志愿服务组织获得志愿服务。
政策表述与事项
-/
def check_2ea001829bc1_20 : Rule := ⟨"", [.support], .none, "有志愿服务需求的组织和个人，通过志愿服务组织获得志愿服务"⟩
theorem rule_2ea001829bc1_20 (e : Evidence) (cs : List Claim) :
    review check_2ea001829bc1_20 e cs = .matchesText ↔ applies check_2ea001829bc1_20 e cs :=
  matches_iff check_2ea001829bc1_20 e cs
example : tests check_2ea001829bc1_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第二十六条（节选）　鼓励和支持企业、其他组织和个人运用自身资源或者智力、体力、技能等，开展慈善服务。
政策表述与事项
-/
def check_43035e93b678_26 : Rule := ⟨"", [.encourage, .support], .none, "企业、其他组织和个人运用自身资源或者智力、体力、技能等，开展慈善服务"⟩
theorem rule_43035e93b678_26 (e : Evidence) (cs : List Claim) :
    review check_43035e93b678_26 e cs = .matchesText ↔ applies check_43035e93b678_26 e cs :=
  matches_iff check_43035e93b678_26 e cs
example : tests check_43035e93b678_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第四十条（节选）　鼓励会展场所、体育场馆、车站、机场、公园、商场等公共场所、经营场所的经营者、管理者，为开展慈善活动提供场所和其他便利条件。
政策表述与事项
-/
def check_43035e93b678_40 : Rule := ⟨"", [.encourage], .none, "会展场所、体育场馆、车站、机场、公园、商场等公共场所、经营场所的经营者、管理者，为开展慈善活动提供场所和其他便利条件"⟩
theorem rule_43035e93b678_40 (e : Evidence) (cs : List Claim) :
    review check_43035e93b678_40 e cs = .matchesText ↔ applies check_43035e93b678_40 e cs :=
  matches_iff check_43035e93b678_40 e cs
example : tests check_43035e93b678_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第四十六条（节选）　支持慈善组织依法成立行业组织，建立健全行业规范，加强行业自律，提高慈善行业公信力。
政策表述与事项
-/
def check_43035e93b678_46 : Rule := ⟨"", [.support], .none, "慈善组织依法成立行业组织，建立健全行业规范，加强行业自律，提高慈善行业公信力"⟩
theorem rule_43035e93b678_46 (e : Evidence) (cs : List Claim) :
    review check_43035e93b678_46 e cs = .matchesText ↔ applies check_43035e93b678_46 e cs :=
  matches_iff check_43035e93b678_46 e cs
example : tests check_43035e93b678_46 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第三十六条（节选）　支持企业依法或者依照约定，自主或者委托他人利用其合法获取、持有的数据，开发数据产品或者提供数据服务。
政策表述与事项
-/
def check_20f8718c0a5b_36 : Rule := ⟨"", [.support], .none, "企业依法或者依照约定，自主或者委托他人利用其合法获取、持有的数据，开发数据产品或者提供数据服务"⟩
theorem rule_20f8718c0a5b_36 (e : Evidence) (cs : List Claim) :
    review check_20f8718c0a5b_36 e cs = .matchesText ↔ applies check_20f8718c0a5b_36 e cs :=
  matches_iff check_20f8718c0a5b_36 e cs
example : tests check_20f8718c0a5b_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第十六条（节选）　鼓励旅游企业与院校合作，加强旅游人才培训基地建设，开展旅游从业人员职业道德教育和技能培训，提高旅游从业人员素质。
政策表述与事项
-/
def check_f1ee77ccddae_16 : Rule := ⟨"", [.encourage], .none, "旅游企业与院校合作，加强旅游人才培训基地建设，开展旅游从业人员职业道德教育和技能培训，提高旅游从业人员素质"⟩
theorem rule_f1ee77ccddae_16 (e : Evidence) (cs : List Claim) :
    review check_f1ee77ccddae_16 e cs = .matchesText ↔ applies check_f1ee77ccddae_16 e cs :=
  matches_iff check_f1ee77ccddae_16 e cs
example : tests check_f1ee77ccddae_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第三十六条（节选）　鼓励旅行社针对老年人、残疾人旅游需求和未成年人健康成长，推出经济实惠的旅游产品和服务项目。
政策表述与事项
-/
def check_f1ee77ccddae_36 : Rule := ⟨"", [.encourage], .none, "旅行社针对老年人、残疾人旅游需求和未成年人健康成长，推出经济实惠的旅游产品和服务项目"⟩
theorem rule_f1ee77ccddae_36 (e : Evidence) (cs : List Claim) :
    review check_f1ee77ccddae_36 e cs = .matchesText ↔ applies check_f1ee77ccddae_36 e cs :=
  matches_iff check_f1ee77ccddae_36 e cs
example : tests check_f1ee77ccddae_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第三十八条（节选）　支持旅行社参与政府采购和服务外包，接受国家机关、企业事业单位和社会团体的委托，为有关公务活动提供交通、住宿、餐饮、会务等服务。
政策表述与事项
-/
def check_f1ee77ccddae_38 : Rule := ⟨"", [.support], .none, "旅行社参与政府采购和服务外包，接受国家机关、企业事业单位和社会团体的委托，为有关公务活动提供交通、住宿、餐饮、会务等服务"⟩
theorem rule_f1ee77ccddae_38 (e : Evidence) (cs : List Claim) :
    review check_f1ee77ccddae_38 e cs = .matchesText ↔ applies check_f1ee77ccddae_38 e cs :=
  matches_iff check_f1ee77ccddae_38 e cs
example : tests check_f1ee77ccddae_38 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第三十五条（节选）　鼓励和支持有条件的村（社区）通过编写村级史志、陈列展示等方式，加强档案资源的开发利用。
政策表述与资格
-/
def check_068a878dedaa_35 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "村（社区）通过编写村级史志、陈列展示等方式，加强档案资源的开发利用"⟩
theorem rule_068a878dedaa_35 (e : Evidence) (cs : List Claim) :
    review check_068a878dedaa_35 e cs = .matchesText ↔ applies check_068a878dedaa_35 e cs :=
  matches_iff check_068a878dedaa_35 e cs
example : tests check_068a878dedaa_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第三十九条（节选）　鼓励和支持档案馆和机关、团体、企业事业单位以及其他组织开展传统载体档案数字化工作，保证档案数字化成果的质量。
政策表述与事项
-/
def check_068a878dedaa_39 : Rule := ⟨"", [.encourage, .support], .none, "档案馆和机关、团体、企业事业单位以及其他组织开展传统载体档案数字化工作，保证档案数字化成果的质量"⟩
theorem rule_068a878dedaa_39 (e : Evidence) (cs : List Claim) :
    review check_068a878dedaa_39 e cs = .matchesText ↔ applies check_068a878dedaa_39 e cs :=
  matches_iff check_068a878dedaa_39 e cs
example : tests check_068a878dedaa_39 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第四十一条（节选）　鼓励和支持有条件的档案馆和机关、团体、企业事业单位以及其他组织按照国家和省有关规定建设数字档案馆（室），实现档案数字资源的收集、整理、保存和利用。
政策表述与资格
-/
def check_068a878dedaa_41 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "档案馆和机关、团体、企业事业单位以及其他组织按照国家和省有关规定建设数字档案馆（室），实现档案数字资源的收集、整理、保存和利用"⟩
theorem rule_068a878dedaa_41 (e : Evidence) (cs : List Claim) :
    review check_068a878dedaa_41 e cs = .matchesText ↔ applies check_068a878dedaa_41 e cs :=
  matches_iff check_068a878dedaa_41 e cs
example : tests check_068a878dedaa_41 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第二十四条（节选）　鼓励通过森林资源流转发展林业专业合作社、家庭林场、合作林场等林业专业合作组织，引进和培育龙头企业，促进林业产业化、规模化、市场化、集约化经营。
政策表述与事项
-/
def check_e2a8a2e390c8_24 : Rule := ⟨"", [.encourage], .none, "通过森林资源流转发展林业专业合作社、家庭林场、合作林场等林业专业合作组织，引进和培育龙头企业，促进林业产业化、规模化、市场化、集约化经营"⟩
theorem rule_e2a8a2e390c8_24 (e : Evidence) (cs : List Claim) :
    review check_e2a8a2e390c8_24 e cs = .matchesText ↔ applies check_e2a8a2e390c8_24 e cs :=
  matches_iff check_e2a8a2e390c8_24 e cs
example : tests check_e2a8a2e390c8_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第三十一条（节选）　鼓励对建筑屋顶等部位实施绿化，降低建筑能耗，其绿化面积可折算为建筑项目的绿化指标。
政策表述与事项
-/
def check_eb0208c26ead_31 : Rule := ⟨"", [.encourage], .none, "对建筑屋顶等部位实施绿化，降低建筑能耗，其绿化面积可折算为建筑项目的绿化指标"⟩
theorem rule_eb0208c26ead_31 (e : Evidence) (cs : List Claim) :
    review check_eb0208c26ead_31 e cs = .matchesText ↔ applies check_eb0208c26ead_31 e cs :=
  matches_iff check_eb0208c26ead_31 e cs
example : tests check_eb0208c26ead_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486a9020901d4
原文节选
第八条（节选）　鼓励公民、法人和其他组织参与气候资源保护和利用工作，合理利用气候资源，保护生态环境。
政策表述与事项
-/
def check_abc73e5515db_8 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织参与气候资源保护和利用工作，合理利用气候资源，保护生态环境"⟩
theorem rule_abc73e5515db_8 (e : Evidence) (cs : List Claim) :
    review check_abc73e5515db_8 e cs = .matchesText ↔ applies check_abc73e5515db_8 e cs :=
  matches_iff check_abc73e5515db_8 e cs
example : tests check_abc73e5515db_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第三十七条（节选）　鼓励、支持港口经营人使用清洁能源或者新能源作业设备和运输装备，配备岸基供电设施，采用清洁生产方式，建设绿色港口。
政策表述与事项
-/
def check_9e49b8e8a7f1_37 : Rule := ⟨"", [.encourage, .support], .none, "港口经营人使用清洁能源或者新能源作业设备和运输装备，配备岸基供电设施，采用清洁生产方式，建设绿色港口"⟩
theorem rule_9e49b8e8a7f1_37 (e : Evidence) (cs : List Claim) :
    review check_9e49b8e8a7f1_37 e cs = .matchesText ↔ applies check_9e49b8e8a7f1_37 e cs :=
  matches_iff check_9e49b8e8a7f1_37 e cs
example : tests check_9e49b8e8a7f1_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第二十九条（节选）　鼓励和支持汉江流域船舶采用或者升级改造为环保型动力，限期淘汰不能达到污染物排放标准的船舶。
政策表述与事项
-/
def check_c678db679fa1_29 : Rule := ⟨"", [.encourage, .support], .none, "汉江流域船舶采用或者升级改造为环保型动力，限期淘汰不能达到污染物排放标准的船舶"⟩
theorem rule_c678db679fa1_29 (e : Evidence) (cs : List Claim) :
    review check_c678db679fa1_29 e cs = .matchesText ↔ applies check_c678db679fa1_29 e cs :=
  matches_iff check_c678db679fa1_29 e cs
example : tests check_c678db679fa1_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第六十六条（节选）　鼓励和支持公众、环保志愿者和社会组织开展水环境保护法律法规和相关科学知识的宣传，参与汉江流域水环境保护和监督。
政策表述与事项
-/
def check_c678db679fa1_66 : Rule := ⟨"", [.encourage, .support], .none, "公众、环保志愿者和社会组织开展水环境保护法律法规和相关科学知识的宣传，参与汉江流域水环境保护和监督"⟩
theorem rule_c678db679fa1_66 (e : Evidence) (cs : List Claim) :
    review check_c678db679fa1_66 e cs = .matchesText ↔ applies check_c678db679fa1_66 e cs :=
  matches_iff check_c678db679fa1_66 e cs
example : tests check_c678db679fa1_66 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第六条（节选）　鼓励和支持开展制砂科学技术研究，推广应用先进适用的制砂技术、装备，发展现代、环保的砂石供应产业。
政策表述与事项
-/
def check_4eae8bf072a2_6 : Rule := ⟨"", [.encourage, .support], .none, "开展制砂科学技术研究，推广应用先进适用的制砂技术、装备，发展现代、环保的砂石供应产业"⟩
theorem rule_4eae8bf072a2_6 (e : Evidence) (cs : List Claim) :
    review check_4eae8bf072a2_6 e cs = .matchesText ↔ applies check_4eae8bf072a2_6 e cs :=
  matches_iff check_4eae8bf072a2_6 e cs
example : tests check_4eae8bf072a2_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第六条（节选）　鼓励在电力设施建设与保护过程中创新管理方法，采用新技术，推广先进适用的科学研究成果，提高电力设施运行的质量和效率。
政策表述与事项
-/
def check_1bdfdbe77caf_6 : Rule := ⟨"", [.encourage], .none, "在电力设施建设与保护过程中创新管理方法，采用新技术，推广先进适用的科学研究成果，提高电力设施运行的质量和效率"⟩
theorem rule_1bdfdbe77caf_6 (e : Evidence) (cs : List Claim) :
    review check_1bdfdbe77caf_6 e cs = .matchesText ↔ applies check_1bdfdbe77caf_6 e cs :=
  matches_iff check_1bdfdbe77caf_6 e cs
example : tests check_1bdfdbe77caf_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第六条（节选）　鼓励和支持运用大数据、物联网、人工智能等信息技术和科学管理手段，提高电梯安全性能和安全管理水平，增强事故防范和应急处置能力。
政策表述与事项
-/
def check_12ea15f0c5c4_6 : Rule := ⟨"", [.encourage, .support], .none, "运用大数据、物联网、人工智能等信息技术和科学管理手段，提高电梯安全性能和安全管理水平，增强事故防范和应急处置能力"⟩
theorem rule_12ea15f0c5c4_6 (e : Evidence) (cs : List Claim) :
    review check_12ea15f0c5c4_6 e cs = .matchesText ↔ applies check_12ea15f0c5c4_6 e cs :=
  matches_iff check_12ea15f0c5c4_6 e cs
example : tests check_12ea15f0c5c4_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第十八条（节选）　鼓励和支持公民、法人或者其他组织开展电梯安全志愿服务等活动，协助维护乘梯秩序，对遇到乘梯困难的乘用人给予帮助。
政策表述与事项
-/
def check_12ea15f0c5c4_18 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人或者其他组织开展电梯安全志愿服务等活动，协助维护乘梯秩序，对遇到乘梯困难的乘用人给予帮助"⟩
theorem rule_12ea15f0c5c4_18 (e : Evidence) (cs : List Claim) :
    review check_12ea15f0c5c4_18 e cs = .matchesText ↔ applies check_12ea15f0c5c4_18 e cs :=
  matches_iff check_12ea15f0c5c4_18 e cs
example : tests check_12ea15f0c5c4_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第三十八条（节选）　鼓励开展成片连片加装电梯，采取集中申报、集中办理审批、集中采购、统一维护保养等方式，降低建设和运行成本，提高既有住宅加装电梯工作效率。
政策表述与事项
-/
def check_12ea15f0c5c4_38 : Rule := ⟨"", [.encourage], .none, "开展成片连片加装电梯，采取集中申报、集中办理审批、集中采购、统一维护保养等方式，降低建设和运行成本，提高既有住宅加装电梯工作效率"⟩
theorem rule_12ea15f0c5c4_38 (e : Evidence) (cs : List Claim) :
    review check_12ea15f0c5c4_38 e cs = .matchesText ↔ applies check_12ea15f0c5c4_38 e cs :=
  matches_iff check_12ea15f0c5c4_38 e cs
example : tests check_12ea15f0c5c4_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第十二条（节选）　鼓励高等院校、科研机构根据企业技术改进和市场竞争需求，与企业联合开展订单式研发和投放式创新，创造符合产业需求的高价值专利。
政策表述与事项
-/
def check_770b46c47394_12 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构根据企业技术改进和市场竞争需求，与企业联合开展订单式研发和投放式创新，创造符合产业需求的高价值专利"⟩
theorem rule_770b46c47394_12 (e : Evidence) (cs : List Claim) :
    review check_770b46c47394_12 e cs = .matchesText ↔ applies check_770b46c47394_12 e cs :=
  matches_iff check_770b46c47394_12 e cs
example : tests check_770b46c47394_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第二十三条（节选）　鼓励和支持市场主体积极开展著作权贸易，建立完善著作权服务交易平台，促进著作权资源有效运用和价值转换，推动优秀作品著作权转化和输出。
政策表述与事项
-/
def check_770b46c47394_23 : Rule := ⟨"", [.encourage, .support], .none, "市场主体积极开展著作权贸易，建立完善著作权服务交易平台，促进著作权资源有效运用和价值转换，推动优秀作品著作权转化和输出"⟩
theorem rule_770b46c47394_23 (e : Evidence) (cs : List Claim) :
    review check_770b46c47394_23 e cs = .matchesText ↔ applies check_770b46c47394_23 e cs :=
  matches_iff check_770b46c47394_23 e cs
example : tests check_770b46c47394_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第二十四条（节选）　鼓励和支持依据法律法规规定或者合同约定持有或者处理数据的主体开展数据知识产权登记，促进数据知识产权通过许可、质押等方式运用。
政策表述与事项
-/
def check_770b46c47394_24 : Rule := ⟨"", [.encourage, .support], .none, "依据法律法规规定或者合同约定持有或者处理数据的主体开展数据知识产权登记，促进数据知识产权通过许可、质押等方式运用"⟩
theorem rule_770b46c47394_24 (e : Evidence) (cs : List Claim) :
    review check_770b46c47394_24 e cs = .matchesText ↔ applies check_770b46c47394_24 e cs :=
  matches_iff check_770b46c47394_24 e cs
example : tests check_770b46c47394_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第二十五条（节选）　鼓励和支持企业、高等院校、科研机构等单位参与标准制定，将具有自主知识产权的创新成果转化为国际标准、国家标准、行业标准、地方标准、团体标准，促进知识产权与标准融合创新。
政策表述与事项
-/
def check_770b46c47394_25 : Rule := ⟨"", [.encourage, .support], .none, "企业、高等院校、科研机构等单位参与标准制定，将具有自主知识产权的创新成果转化为国际标准、国家标准、行业标准、地方标准、团体标准，促进知识产权与标准融合创新"⟩
theorem rule_770b46c47394_25 (e : Evidence) (cs : List Claim) :
    review check_770b46c47394_25 e cs = .matchesText ↔ applies check_770b46c47394_25 e cs :=
  matches_iff check_770b46c47394_25 e cs
example : tests check_770b46c47394_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第三十五条（节选）　支持知识产权法院、知识产权审判庭建设，加强知识产权审判专门化。
政策表述与事项
-/
def check_770b46c47394_35 : Rule := ⟨"", [.support], .none, "知识产权法院、知识产权审判庭建设，加强知识产权审判专门化"⟩
theorem rule_770b46c47394_35 (e : Evidence) (cs : List Claim) :
    review check_770b46c47394_35 e cs = .matchesText ↔ applies check_770b46c47394_35 e cs :=
  matches_iff check_770b46c47394_35 e cs
example : tests check_770b46c47394_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第三十八条（节选）　鼓励和支持设立国际化、专业化知识产权仲裁中心、仲裁院等仲裁平台，建设专门的知识产权仲裁员队伍，提升知识产权纠纷仲裁能力。
政策表述与事项
-/
def check_770b46c47394_38 : Rule := ⟨"", [.encourage, .support], .none, "设立国际化、专业化知识产权仲裁中心、仲裁院等仲裁平台，建设专门的知识产权仲裁员队伍，提升知识产权纠纷仲裁能力"⟩
theorem rule_770b46c47394_38 (e : Evidence) (cs : List Claim) :
    review check_770b46c47394_38 e cs = .matchesText ↔ applies check_770b46c47394_38 e cs :=
  matches_iff check_770b46c47394_38 e cs
example : tests check_770b46c47394_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第四十九条（节选）　支持设立区域知识产权贸易、交易中心，充分发挥资源整合功能，为知识产权交易主体提供专业知识产权贸易服务。
政策表述与事项
-/
def check_770b46c47394_49 : Rule := ⟨"", [.support], .none, "设立区域知识产权贸易、交易中心，充分发挥资源整合功能，为知识产权交易主体提供专业知识产权贸易服务"⟩
theorem rule_770b46c47394_49 (e : Evidence) (cs : List Claim) :
    review check_770b46c47394_49 e cs = .matchesText ↔ applies check_770b46c47394_49 e cs :=
  matches_iff check_770b46c47394_49 e cs
example : tests check_770b46c47394_49 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第三十条（节选）　鼓励运用新技术、新材料、新方法对石家河遗址进行数据采集、数字展示和创新利用，提供多样化的文化产品和优质参观体验，提升遗址利用水平。
政策表述与事项
-/
def check_a11a0060db5d_30 : Rule := ⟨"", [.encourage], .none, "运用新技术、新材料、新方法对石家河遗址进行数据采集、数字展示和创新利用，提供多样化的文化产品和优质参观体验，提升遗址利用水平"⟩
theorem rule_a11a0060db5d_30 (e : Evidence) (cs : List Claim) :
    review check_a11a0060db5d_30 e cs = .matchesText ↔ applies check_a11a0060db5d_30 e cs :=
  matches_iff check_a11a0060db5d_30 e cs
example : tests check_a11a0060db5d_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第三十一条（节选）　鼓励、支持高等学校、科研机构和专家学者等开展石家河遗址相关的科学研究、学术交流与合作，挖掘遗址内涵和价值。
政策表述与事项
-/
def check_a11a0060db5d_31 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、科研机构和专家学者等开展石家河遗址相关的科学研究、学术交流与合作，挖掘遗址内涵和价值"⟩
theorem rule_a11a0060db5d_31 (e : Evidence) (cs : List Claim) :
    review check_a11a0060db5d_31 e cs = .matchesText ↔ applies check_a11a0060db5d_31 e cs :=
  matches_iff check_a11a0060db5d_31 e cs
example : tests check_a11a0060db5d_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省磷石膏污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d3c3337ddd
原文节选
第十三条（节选）　鼓励和支持产生磷石膏的企业和其他相关生产经营者综合利用磷石膏，开发和生产磷石膏综合利用产品，提高产品竞争力，拓展应用领域。
政策表述与事项
-/
def check_218f6b4eadcd_13 : Rule := ⟨"", [.encourage, .support], .none, "产生磷石膏的企业和其他相关生产经营者综合利用磷石膏，开发和生产磷石膏综合利用产品，提高产品竞争力，拓展应用领域"⟩
theorem rule_218f6b4eadcd_13 (e : Evidence) (cs : List Claim) :
    review check_218f6b4eadcd_13 e cs = .matchesText ↔ applies check_218f6b4eadcd_13 e cs :=
  matches_iff check_218f6b4eadcd_13 e cs
example : tests check_218f6b4eadcd_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第十条（节选）　鼓励和支持科研院所、高等院校、企业事业单位开展地方特色农作物、林木品种的收集、保存和提纯复壮，促进特色农林业发展。
政策表述与事项
-/
def check_359a14a5b043_10 : Rule := ⟨"", [.encourage, .support], .none, "科研院所、高等院校、企业事业单位开展地方特色农作物、林木品种的收集、保存和提纯复壮，促进特色农林业发展"⟩
theorem rule_359a14a5b043_10 (e : Evidence) (cs : List Claim) :
    review check_359a14a5b043_10 e cs = .matchesText ↔ applies check_359a14a5b043_10 e cs :=
  matches_iff check_359a14a5b043_10 e cs
example : tests check_359a14a5b043_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128054bdd46e9
原文节选
第二十一条（节选）　鼓励社会组织和个人建立科普活动场所，兴办科普事业。
政策表述与事项
-/
def check_b4ddbfb06af1_21 : Rule := ⟨"", [.encourage], .none, "社会组织和个人建立科普活动场所，兴办科普事业"⟩
theorem rule_b4ddbfb06af1_21 (e : Evidence) (cs : List Claim) :
    review check_b4ddbfb06af1_21 e cs = .matchesText ↔ applies check_b4ddbfb06af1_21 e cs :=
  matches_iff check_b4ddbfb06af1_21 e cs
example : tests check_b4ddbfb06af1_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第十四条（节选）　鼓励和支持各级老年大学、开放大学与乡镇人民政府（街道办事处）、村（居）民委员会、养老机构和企业事业单位等联合办学，合作开展老年教育服务。
政策表述与事项
-/
def check_f8543bf344ec_14 : Rule := ⟨"", [.encourage, .support], .none, "各级老年大学、开放大学与乡镇人民政府（街道办事处）、村（居）民委员会、养老机构和企业事业单位等联合办学，合作开展老年教育服务"⟩
theorem rule_f8543bf344ec_14 (e : Evidence) (cs : List Claim) :
    review check_f8543bf344ec_14 e cs = .matchesText ↔ applies check_f8543bf344ec_14 e cs :=
  matches_iff check_f8543bf344ec_14 e cs
example : tests check_f8543bf344ec_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第十六条（节选）　鼓励和支持各类养老机构建设老年学校或者学习点，提供养教结合的老年教育服务。
政策表述与事项
-/
def check_f8543bf344ec_16 : Rule := ⟨"", [.encourage, .support], .none, "各类养老机构建设老年学校或者学习点，提供养教结合的老年教育服务"⟩
theorem rule_f8543bf344ec_16 (e : Evidence) (cs : List Claim) :
    review check_f8543bf344ec_16 e cs = .matchesText ↔ applies check_f8543bf344ec_16 e cs :=
  matches_iff check_f8543bf344ec_16 e cs
example : tests check_f8543bf344ec_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第十八条（节选）　鼓励和支持企业、社会组织以及个人依法举办老年教育机构，或者通过投资、捐赠、设立老年教育基金、提供师资、开发课程等方式参与老年教育活动，提供老年教育服务。
政策表述与事项
-/
def check_f8543bf344ec_18 : Rule := ⟨"", [.encourage, .support], .none, "企业、社会组织以及个人依法举办老年教育机构，或者通过投资、捐赠、设立老年教育基金、提供师资、开发课程等方式参与老年教育活动，提供老年教育服务"⟩
theorem rule_f8543bf344ec_18 (e : Evidence) (cs : List Claim) :
    review check_f8543bf344ec_18 e cs = .matchesText ↔ applies check_f8543bf344ec_18 e cs :=
  matches_iff check_f8543bf344ec_18 e cs
example : tests check_f8543bf344ec_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文节选
第六条（节选）　县级以上人民政府鼓励和支持节约用水技术、工艺、产品的研发和推广，发展节水型工业、农业和服务业，培育和发展节约用水产业。
政策表述与事项
-/
def check_bc94d2a8ca32_6 : Rule := ⟨"县级以上人民政府", [.encourage, .support], .none, "节约用水技术、工艺、产品的研发和推广，发展节水型工业、农业和服务业，培育和发展节约用水产业"⟩
theorem rule_bc94d2a8ca32_6 (e : Evidence) (cs : List Claim) :
    review check_bc94d2a8ca32_6 e cs = .matchesText ↔ applies check_bc94d2a8ca32_6 e cs :=
  matches_iff check_bc94d2a8ca32_6 e cs
example : tests check_bc94d2a8ca32_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文节选
第二十七条（节选）　鼓励计划用水单位按照国家有关规定进行水权交易，对外转让节约的水量。
政策表述与事项
-/
def check_bc94d2a8ca32_27 : Rule := ⟨"", [.encourage], .none, "计划用水单位按照国家有关规定进行水权交易，对外转让节约的水量"⟩
theorem rule_bc94d2a8ca32_27 (e : Evidence) (cs : List Claim) :
    review check_bc94d2a8ca32_27 e cs = .matchesText ↔ applies check_bc94d2a8ca32_27 e cs :=
  matches_iff check_bc94d2a8ca32_27 e cs
example : tests check_bc94d2a8ca32_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第六条（节选）　鼓励和支持自然人、法人和非法人组织以捐赠财产、义务维护英雄烈士纪念设施、义务宣讲英雄烈士事迹和精神、帮扶英雄烈士遗属等公益活动的方式，参与英雄烈士保护工作。
政策表述与事项
-/
def check_ebb28f10c8a3_6 : Rule := ⟨"", [.encourage, .support], .none, "自然人、法人和非法人组织以捐赠财产、义务维护英雄烈士纪念设施、义务宣讲英雄烈士事迹和精神、帮扶英雄烈士遗属等公益活动的方式，参与英雄烈士保护工作"⟩
theorem rule_ebb28f10c8a3_6 (e : Evidence) (cs : List Claim) :
    review check_ebb28f10c8a3_6 e cs = .matchesText ↔ applies check_ebb28f10c8a3_6 e cs :=
  matches_iff check_ebb28f10c8a3_6 e cs
example : tests check_ebb28f10c8a3_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第二十五条（节选）　鼓励市（州）、县（市、区）人民政府建立英雄烈士纪念设施保护利用跨区域合作机制，加强相邻地区英雄烈士纪念设施保护利用的交流合作。
政策表述与事项
-/
def check_ebb28f10c8a3_25 : Rule := ⟨"", [.encourage], .none, "市（州）、县（市、区）人民政府建立英雄烈士纪念设施保护利用跨区域合作机制，加强相邻地区英雄烈士纪念设施保护利用的交流合作"⟩
theorem rule_ebb28f10c8a3_25 (e : Evidence) (cs : List Claim) :
    review check_ebb28f10c8a3_25 e cs = .matchesText ↔ applies check_ebb28f10c8a3_25 e cs :=
  matches_iff check_ebb28f10c8a3_25 e cs
example : tests check_ebb28f10c8a3_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501912f73dde75b04
原文节选
第十五条（节选）　鼓励和支持企业将产品或者服务纳入国家推行的认证体系，推行高端品质认证和新型服务认证，构建认证认可国际和区域合作机制，提升认证认可市场化、国际化水平。
政策表述与事项
-/
def check_6d187b069b10_15 : Rule := ⟨"", [.encourage, .support], .none, "企业将产品或者服务纳入国家推行的认证体系，推行高端品质认证和新型服务认证，构建认证认可国际和区域合作机制，提升认证认可市场化、国际化水平"⟩
theorem rule_6d187b069b10_15 (e : Evidence) (cs : List Claim) :
    review check_6d187b069b10_15 e cs = .matchesText ↔ applies check_6d187b069b10_15 e cs :=
  matches_iff check_6d187b069b10_15 e cs
example : tests check_6d187b069b10_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501912f73dde75b04
原文节选
第十六条（节选）　鼓励和支持企业、高等院校、科研机构对接产业发展需要，开展技术研究和装备研发，促进质量管理、技术、工作方法创新。
政策表述与事项
-/
def check_6d187b069b10_16 : Rule := ⟨"", [.encourage, .support], .none, "企业、高等院校、科研机构对接产业发展需要，开展技术研究和装备研发，促进质量管理、技术、工作方法创新"⟩
theorem rule_6d187b069b10_16 (e : Evidence) (cs : List Claim) :
    review check_6d187b069b10_16 e cs = .matchesText ↔ applies check_6d187b069b10_16 e cs :=
  matches_iff check_6d187b069b10_16 e cs
example : tests check_6d187b069b10_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501912f73dde75b04
原文节选
第三十一条（节选）　鼓励高等院校、科研机构、行业协会等加强品牌发展与传播理论研究，推动品牌价值评价和结果应用。
政策表述与事项
-/
def check_6d187b069b10_31 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构、行业协会等加强品牌发展与传播理论研究，推动品牌价值评价和结果应用"⟩
theorem rule_6d187b069b10_31 (e : Evidence) (cs : List Claim) :
    review check_6d187b069b10_31 e cs = .matchesText ↔ applies check_6d187b069b10_31 e cs :=
  matches_iff check_6d187b069b10_31 e cs
example : tests check_6d187b069b10_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501912f73dde75b04
原文节选
第三十三条（节选）　鼓励企业加大品牌建设投入，建立品牌培育管理体系，加强品牌设计、市场推广、品牌维护等能力建设，提高品牌全生命周期管理运营能力。
政策表述与事项
-/
def check_6d187b069b10_33 : Rule := ⟨"", [.encourage], .none, "企业加大品牌建设投入，建立品牌培育管理体系，加强品牌设计、市场推广、品牌维护等能力建设，提高品牌全生命周期管理运营能力"⟩
theorem rule_6d187b069b10_33 (e : Evidence) (cs : List Claim) :
    review check_6d187b069b10_33 e cs = .matchesText ↔ applies check_6d187b069b10_33 e cs :=
  matches_iff check_6d187b069b10_33 e cs
example : tests check_6d187b069b10_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869dad2286e
原文节选
第十五条（节选）　鼓励生产和使用用工业固体废弃物生产的新型建材产品，限制生产和使用实心粘土砖。
政策表述与事项
-/
def check_1e422418cc69_15 : Rule := ⟨"", [.encourage], .none, "生产和使用用工业固体废弃物生产的新型建材产品，限制生产和使用实心粘土砖"⟩
theorem rule_1e422418cc69_15 (e : Evidence) (cs : List Claim) :
    review check_1e422418cc69_15 e cs = .matchesText ↔ applies check_1e422418cc69_15 e cs :=
  matches_iff check_1e422418cc69_15 e cs
example : tests check_1e422418cc69_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb155d8aa63e8
原文节选
第六条（节选）　鼓励开展防雷科学技术和防雷新产品的研究、开发和推广应用，提高防雷技术水平。
政策表述与事项
-/
def check_0be4e1b69f9a_6 : Rule := ⟨"", [.encourage], .none, "开展防雷科学技术和防雷新产品的研究、开发和推广应用，提高防雷技术水平"⟩
theorem rule_0be4e1b69f9a_6 (e : Evidence) (cs : List Claim) :
    review check_0be4e1b69f9a_6 e cs = .matchesText ↔ applies check_0be4e1b69f9a_6 e cs :=
  matches_iff check_0be4e1b69f9a_6 e cs
example : tests check_0be4e1b69f9a_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第四十一条（节选）　鼓励和支持在有效保护的基础上，合理利用非物质文化遗产代表性项目，开发具有鲜明地域、民族特色和市场潜力的文化产品和文化服务。
政策表述与事项
-/
def check_2bdfbe7f95fd_41 : Rule := ⟨"", [.encourage, .support], .none, "在有效保护的基础上，合理利用非物质文化遗产代表性项目，开发具有鲜明地域、民族特色和市场潜力的文化产品和文化服务"⟩
theorem rule_2bdfbe7f95fd_41 (e : Evidence) (cs : List Claim) :
    review check_2bdfbe7f95fd_41 e cs = .matchesText ↔ applies check_2bdfbe7f95fd_41 e cs :=
  matches_iff check_2bdfbe7f95fd_41 e cs
example : tests check_2bdfbe7f95fd_41 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第四十八条（节选）　鼓励和支持依法开展非物质文化遗产代表性项目国内外的合作与交流，提高非物质文化遗产的影响力，弘扬中华民族优秀传统文化。
政策表述与事项
-/
def check_2bdfbe7f95fd_48 : Rule := ⟨"", [.encourage, .support], .none, "依法开展非物质文化遗产代表性项目国内外的合作与交流，提高非物质文化遗产的影响力，弘扬中华民族优秀传统文化"⟩
theorem rule_2bdfbe7f95fd_48 (e : Evidence) (cs : List Claim) :
    review check_2bdfbe7f95fd_48 e cs = .matchesText ↔ applies check_2bdfbe7f95fd_48 e cs :=
  matches_iff check_2bdfbe7f95fd_48 e cs
example : tests check_2bdfbe7f95fd_48 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第五十条（节选）　鼓励和支持以弘扬优秀非物质文化遗产为目的的文学艺术创作，有计划、有重点地开展优秀非物质文化遗产原始文献、典籍、资料的整理、翻译、出版和研究工作。
政策表述与事项
-/
def check_2bdfbe7f95fd_50 : Rule := ⟨"", [.encourage, .support], .none, "以弘扬优秀非物质文化遗产为目的的文学艺术创作，有计划、有重点地开展优秀非物质文化遗产原始文献、典籍、资料的整理、翻译、出版和研究工作"⟩
theorem rule_2bdfbe7f95fd_50 (e : Evidence) (cs : List Claim) :
    review check_2bdfbe7f95fd_50 e cs = .matchesText ↔ applies check_2bdfbe7f95fd_50 e cs :=
  matches_iff check_2bdfbe7f95fd_50 e cs
example : tests check_2bdfbe7f95fd_50 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第十五条（节选）　鼓励和支持志愿服务组织和志愿者参与预防未成年人犯罪工作，提供心理干预、家庭教育指导等志愿服务。
政策表述与事项
-/
def check_cfc90dae5a2f_15 : Rule := ⟨"", [.encourage, .support], .none, "志愿服务组织和志愿者参与预防未成年人犯罪工作，提供心理干预、家庭教育指导等志愿服务"⟩
theorem rule_cfc90dae5a2f_15 (e : Evidence) (cs : List Claim) :
    review check_cfc90dae5a2f_15 e cs = .matchesText ↔ applies check_cfc90dae5a2f_15 e cs :=
  matches_iff check_cfc90dae5a2f_15 e cs
example : tests check_cfc90dae5a2f_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第十七条（节选）　鼓励和支持高等学校、科研机构加强预防未成年人犯罪相关的学科建设、人才培养以及科学研究，开展国内外交流合作，为预防未成年人犯罪工作提供专业支撑。
政策表述与事项
-/
def check_cfc90dae5a2f_17 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、科研机构加强预防未成年人犯罪相关的学科建设、人才培养以及科学研究，开展国内外交流合作，为预防未成年人犯罪工作提供专业支撑"⟩
theorem rule_cfc90dae5a2f_17 (e : Evidence) (cs : List Claim) :
    review check_cfc90dae5a2f_17 e cs = .matchesText ↔ applies check_cfc90dae5a2f_17 e cs :=
  matches_iff check_cfc90dae5a2f_17 e cs
example : tests check_cfc90dae5a2f_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第三十二条（节选）　鼓励有条件的国家机关、人民团体、社会组织、企业事业单位建立青少年法治教育基地，对未成年人开展法治教育。
政策表述与资格
-/
def check_cfc90dae5a2f_32 : Rule := ⟨"", [.encourage], .qualification "有条件的", "国家机关、人民团体、社会组织、企业事业单位建立青少年法治教育基地，对未成年人开展法治教育"⟩
theorem rule_cfc90dae5a2f_32 (e : Evidence) (cs : List Claim) :
    review check_cfc90dae5a2f_32 e cs = .matchesText ↔ applies check_cfc90dae5a2f_32 e cs :=
  matches_iff check_cfc90dae5a2f_32 e cs
example : tests check_cfc90dae5a2f_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第十一条（节选）　鼓励和支持食品生产经营者运用物联网、云计算等现代信息技术建设追溯体系，对食品生产、贮存、运输和销售等环节进行全程的质量控制和追踪，提升食品安全管理水平，保障食品安全。
政策表述与事项
-/
def check_73230c315ebb_11 : Rule := ⟨"", [.encourage, .support], .none, "食品生产经营者运用物联网、云计算等现代信息技术建设追溯体系，对食品生产、贮存、运输和销售等环节进行全程的质量控制和追踪，提升食品安全管理水平，保障食品安全"⟩
theorem rule_73230c315ebb_11 (e : Evidence) (cs : List Claim) :
    review check_73230c315ebb_11 e cs = .matchesText ↔ applies check_73230c315ebb_11 e cs :=
  matches_iff check_73230c315ebb_11 e cs
example : tests check_73230c315ebb_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第二十一条（节选）　鼓励餐饮服务提供者通过设立透明式、开放式、视频监控式厨房等形式，展示食品加工制作过程，接受社会监督。
政策表述与事项
-/
def check_73230c315ebb_21 : Rule := ⟨"", [.encourage], .none, "餐饮服务提供者通过设立透明式、开放式、视频监控式厨房等形式，展示食品加工制作过程，接受社会监督"⟩
theorem rule_73230c315ebb_21 (e : Evidence) (cs : List Claim) :
    review check_73230c315ebb_21 e cs = .matchesText ↔ applies check_73230c315ebb_21 e cs :=
  matches_iff check_73230c315ebb_21 e cs
example : tests check_73230c315ebb_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第五十七条（节选）　鼓励和支持高等院校、科研院所和第三方食品检验机构，研究、开发、应用食品安全科学检测方法。
政策表述与事项
-/
def check_73230c315ebb_57 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、科研院所和第三方食品检验机构，研究、开发、应用食品安全科学检测方法"⟩
theorem rule_73230c315ebb_57 (e : Evidence) (cs : List Claim) :
    review check_73230c315ebb_57 e cs = .matchesText ↔ applies check_73230c315ebb_57 e cs :=
  matches_iff check_73230c315ebb_57 e cs
example : tests check_73230c315ebb_57 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第五十二条（节选）　支持设立国家公园生态保护基金会，接受社会捐赠资金等。
政策表述与事项
-/
def check_c51764d30e3d_52 : Rule := ⟨"", [.support], .none, "设立国家公园生态保护基金会，接受社会捐赠资金等"⟩
theorem rule_c51764d30e3d_52 (e : Evidence) (cs : List Claim) :
    review check_c51764d30e3d_52 e cs = .matchesText ↔ applies check_c51764d30e3d_52 e cs :=
  matches_iff check_c51764d30e3d_52 e cs
example : tests check_c51764d30e3d_52 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
