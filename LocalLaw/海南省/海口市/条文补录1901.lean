import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文节选
第十七条（节选）　鼓励原住村（居）民在传统村落内居住，从事当地特色产业的生产经营等相关活动，促进传统村落原有形态、生活方式的延续传承。
政策表述与事项
-/
def check_4ad65a9a9418_17 : Rule := ⟨"", [.encourage], .none, "原住村（居）民在传统村落内居住，从事当地特色产业的生产经营等相关活动，促进传统村落原有形态、生活方式的延续传承"⟩
theorem rule_4ad65a9a9418_17 (e : Evidence) (cs : List Claim) :
    review check_4ad65a9a9418_17 e cs = .matchesText ↔ applies check_4ad65a9a9418_17 e cs :=
  matches_iff check_4ad65a9a9418_17 e cs
example : tests check_4ad65a9a9418_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e2a2a22121f48
原文节选
第四条（节选）　鼓励利用海南自由贸易港政策，培育和引进会展业市场主体和品牌会展，推动产业创新协同、融合联动，扩大会展业的综合带动效应，增强会展业便利贸易、引领消费、拉动产业、促进投资的功能。
政策表述与事项
-/
def check_a0e81457488b_4 : Rule := ⟨"", [.encourage], .none, "利用海南自由贸易港政策，培育和引进会展业市场主体和品牌会展，推动产业创新协同、融合联动，扩大会展业的综合带动效应，增强会展业便利贸易、引领消费、拉动产业、促进投资的功能"⟩
theorem rule_a0e81457488b_4 (e : Evidence) (cs : List Claim) :
    review check_a0e81457488b_4 e cs = .matchesText ↔ applies check_a0e81457488b_4 e cs :=
  matches_iff check_a0e81457488b_4 e cs
example : tests check_a0e81457488b_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文节选
第八条（节选）　鼓励相关行业协会、动物保护组织和其他社会组织依法参与养犬管理活动，制定行业规范，开展宣传教育。
政策表述与事项
-/
def check_46551f9efa12_8 : Rule := ⟨"", [.encourage], .none, "相关行业协会、动物保护组织和其他社会组织依法参与养犬管理活动，制定行业规范，开展宣传教育"⟩
theorem rule_46551f9efa12_8 (e : Evidence) (cs : List Claim) :
    review check_46551f9efa12_8 e cs = .matchesText ↔ applies check_46551f9efa12_8 e cs :=
  matches_iff check_46551f9efa12_8 e cs
example : tests check_46551f9efa12_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市农村人居环境整治规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9b11816b49ca
原文节选
第十三条（节选）　支持村民委员会通过栽植水生植物、建设植物隔离带或者小微湿地，对农田沟渠、堰塘等排灌系统进行生态化改造。
政策表述与事项
-/
def check_11d69a996a9d_13 : Rule := ⟨"", [.support], .none, "村民委员会通过栽植水生植物、建设植物隔离带或者小微湿地，对农田沟渠、堰塘等排灌系统进行生态化改造"⟩
theorem rule_11d69a996a9d_13 (e : Evidence) (cs : List Claim) :
    review check_11d69a996a9d_13 e cs = .matchesText ↔ applies check_11d69a996a9d_13 e cs :=
  matches_iff check_11d69a996a9d_13 e cs
example : tests check_11d69a996a9d_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第七条（节选）　鼓励出租汽车经营者通过兼并、重组等方式，组建符合现代企业制度要求的出租汽车经营企业，实行规模化、集约化经营。
政策表述与事项
-/
def check_eb2336caf7cb_7 : Rule := ⟨"", [.encourage], .none, "出租汽车经营者通过兼并、重组等方式，组建符合现代企业制度要求的出租汽车经营企业，实行规模化、集约化经营"⟩
theorem rule_eb2336caf7cb_7 (e : Evidence) (cs : List Claim) :
    review check_eb2336caf7cb_7 e cs = .matchesText ↔ applies check_eb2336caf7cb_7 e cs :=
  matches_iff check_eb2336caf7cb_7 e cs
example : tests check_eb2336caf7cb_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第三十三条（节选）　鼓励、引导历史建筑的合理利用，在符合保护要求的基础上，设立博物馆、陈列馆、非物质文化遗产馆等展示性、传承性的场馆，开展文化创意、文化体验、文化研究或者举办相关展览活动，展示和传播历史文化。
政策表述与事项
-/
def check_606fdc3be4c2_33 : Rule := ⟨"", [.encourage, .guide], .none, "历史建筑的合理利用，在符合保护要求的基础上，设立博物馆、陈列馆、非物质文化遗产馆等展示性、传承性的场馆，开展文化创意、文化体验、文化研究或者举办相关展览活动，展示和传播历史文化"⟩
theorem rule_606fdc3be4c2_33 (e : Evidence) (cs : List Claim) :
    review check_606fdc3be4c2_33 e cs = .matchesText ↔ applies check_606fdc3be4c2_33 e cs :=
  matches_iff check_606fdc3be4c2_33 e cs
example : tests check_606fdc3be4c2_33 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b99e50ca1319
原文节选
第五条（节选）　倡导家庭成员与老年人共同生活或者就近居住。
政策表述与事项
-/
def check_53b99561f587_5 : Rule := ⟨"", [.advocate], .none, "家庭成员与老年人共同生活或者就近居住"⟩
theorem rule_53b99561f587_5 (e : Evidence) (cs : List Claim) :
    review check_53b99561f587_5 e cs = .matchesText ↔ applies check_53b99561f587_5 e cs :=
  matches_iff check_53b99561f587_5 e cs
example : tests check_53b99561f587_5 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b99e50ca1319
原文节选
第八条（节选）　鼓励居（村）民委员会对闲置的公共服务设施进行改造，用于居家养老服务。
政策表述与事项
-/
def check_53b99561f587_8 : Rule := ⟨"", [.encourage], .none, "居（村）民委员会对闲置的公共服务设施进行改造，用于居家养老服务"⟩
theorem rule_53b99561f587_8 (e : Evidence) (cs : List Claim) :
    review check_53b99561f587_8 e cs = .matchesText ↔ applies check_53b99561f587_8 e cs :=
  matches_iff check_53b99561f587_8 e cs
example : tests check_53b99561f587_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b99e50ca1319
原文节选
第十一条（节选）　鼓励和引导老年人家庭对其住宅以及日常生活设施进行适老化改造。
政策表述与事项
-/
def check_53b99561f587_11 : Rule := ⟨"", [.encourage, .guide], .none, "老年人家庭对其住宅以及日常生活设施进行适老化改造"⟩
theorem rule_53b99561f587_11 (e : Evidence) (cs : List Claim) :
    review check_53b99561f587_11 e cs = .matchesText ↔ applies check_53b99561f587_11 e cs :=
  matches_iff check_53b99561f587_11 e cs
example : tests check_53b99561f587_11 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第二十七条（节选）　鼓励和支持国家机关、企业事业单位、人民团体、社会组织等成立志愿服务队伍，开展专业志愿服务活动。
政策表述与事项
-/
def check_fd2b0c6a2d57_27 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企业事业单位、人民团体、社会组织等成立志愿服务队伍，开展专业志愿服务活动"⟩
theorem rule_fd2b0c6a2d57_27 (e : Evidence) (cs : List Claim) :
    review check_fd2b0c6a2d57_27 e cs = .matchesText ↔ applies check_fd2b0c6a2d57_27 e cs :=
  matches_iff check_fd2b0c6a2d57_27 e cs
example : tests check_fd2b0c6a2d57_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第三十七条（节选）　鼓励、引导志愿服务与社会工作机构、社会工作专业人员在社区工作等服务领域有效结合，提升志愿服务专业化水平。
政策表述与事项
-/
def check_fd2b0c6a2d57_37 : Rule := ⟨"", [.encourage, .guide], .none, "志愿服务与社会工作机构、社会工作专业人员在社区工作等服务领域有效结合，提升志愿服务专业化水平"⟩
theorem rule_fd2b0c6a2d57_37 (e : Evidence) (cs : List Claim) :
    review check_fd2b0c6a2d57_37 e cs = .matchesText ↔ applies check_fd2b0c6a2d57_37 e cs :=
  matches_iff check_fd2b0c6a2d57_37 e cs
example : tests check_fd2b0c6a2d57_37 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第三十八条（节选）　鼓励保险机构设置符合志愿服务特点的保险产品，为志愿者、志愿服务组织提供优惠的保险服务。
政策表述与事项
-/
def check_fd2b0c6a2d57_38 : Rule := ⟨"", [.encourage], .none, "保险机构设置符合志愿服务特点的保险产品，为志愿者、志愿服务组织提供优惠的保险服务"⟩
theorem rule_fd2b0c6a2d57_38 (e : Evidence) (cs : List Claim) :
    review check_fd2b0c6a2d57_38 e cs = .matchesText ↔ applies check_fd2b0c6a2d57_38 e cs :=
  matches_iff check_fd2b0c6a2d57_38 e cs
example : tests check_fd2b0c6a2d57_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第十四条（节选）　鼓励社会组织、社会服务机构和从事公共服务的企业将依法收集、存储的相关数据，依法向市级政务信息共享交换平台提供，用于数据的共享和开放。
政策表述与事项
-/
def check_43fca26123dc_14 : Rule := ⟨"", [.encourage], .none, "社会组织、社会服务机构和从事公共服务的企业将依法收集、存储的相关数据，依法向市级政务信息共享交换平台提供，用于数据的共享和开放"⟩
theorem rule_43fca26123dc_14 (e : Evidence) (cs : List Claim) :
    review check_43fca26123dc_14 e cs = .matchesText ↔ applies check_43fca26123dc_14 e cs :=
  matches_iff check_43fca26123dc_14 e cs
example : tests check_43fca26123dc_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第二十七条（节选）　鼓励和支持智慧社区建设、物业小区数字化改造，建设智慧服务平台，推广智慧应用，实现便民服务、社区关怀救助等智能化；
政策表述与事项
-/
def check_43fca26123dc_27 : Rule := ⟨"", [.encourage, .support], .none, "智慧社区建设、物业小区数字化改造，建设智慧服务平台，推广智慧应用，实现便民服务、社区关怀救助等智能化"⟩
theorem rule_43fca26123dc_27 (e : Evidence) (cs : List Claim) :
    review check_43fca26123dc_27 e cs = .matchesText ↔ applies check_43fca26123dc_27 e cs :=
  matches_iff check_43fca26123dc_27 e cs
example : tests check_43fca26123dc_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市江东新区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b8081c6676a65
原文节选
第七条（节选）　鼓励和支持在江东新区开发利用太阳能等可再生能源，开展绿色低碳循环技术创新，实施碳排放控制。
政策表述与事项
-/
def check_12485d76007f_7 : Rule := ⟨"", [.encourage, .support], .none, "在江东新区开发利用太阳能等可再生能源，开展绿色低碳循环技术创新，实施碳排放控制"⟩
theorem rule_12485d76007f_7 (e : Evidence) (cs : List Claim) :
    review check_12485d76007f_7 e cs = .matchesText ↔ applies check_12485d76007f_7 e cs :=
  matches_iff check_12485d76007f_7 e cs
example : tests check_12485d76007f_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市湾长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dece86b434c0f
原文节选
第二十一条（节选）　鼓励、引导自然人、法人或者其他组织以志愿服务、捐赠等形式积极参与湾长制实施以及海湾管理保护相关工作。
政策表述与事项
-/
def check_cf4085c03796_21 : Rule := ⟨"", [.encourage, .guide], .none, "自然人、法人或者其他组织以志愿服务、捐赠等形式积极参与湾长制实施以及海湾管理保护相关工作"⟩
theorem rule_cf4085c03796_21 (e : Evidence) (cs : List Claim) :
    review check_cf4085c03796_21 e cs = .matchesText ↔ applies check_cf4085c03796_21 e cs :=
  matches_iff check_cf4085c03796_21 e cs
example : tests check_cf4085c03796_21 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市湿地保护若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880
原文节选
第十六条（节选）　鼓励、支持农村集体经济组织或者农民依法在集体土地上恢复或者建设湿地，改善农村生态环境。
政策表述与事项
-/
def check_0ce9a4b9a5e4_16 : Rule := ⟨"", [.encourage, .support], .none, "农村集体经济组织或者农民依法在集体土地上恢复或者建设湿地，改善农村生态环境"⟩
theorem rule_0ce9a4b9a5e4_16 (e : Evidence) (cs : List Claim) :
    review check_0ce9a4b9a5e4_16 e cs = .matchesText ↔ applies check_0ce9a4b9a5e4_16 e cs :=
  matches_iff check_0ce9a4b9a5e4_16 e cs
example : tests check_0ce9a4b9a5e4_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文节选
第七条（节选）　鼓励参加电梯安全责任保险，提高事故赔付能力。
政策表述与事项
-/
def check_fd313632330b_7 : Rule := ⟨"", [.encourage], .none, "参加电梯安全责任保险，提高事故赔付能力"⟩
theorem rule_fd313632330b_7 (e : Evidence) (cs : List Claim) :
    review check_fd313632330b_7 e cs = .matchesText ↔ applies check_fd313632330b_7 e cs :=
  matches_iff check_fd313632330b_7 e cs
example : tests check_fd313632330b_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第四条（节选）　鼓励和支持科普的对外交流与合作，交流有关信息和研究成果,借鉴国际先进科普理念和实践经验，促进本市科普工作整体水平的提高。
政策表述与事项
-/
def check_beea3571e9a6_4 : Rule := ⟨"", [.encourage, .support], .none, "科普的对外交流与合作，交流有关信息和研究成果,借鉴国际先进科普理念和实践经验，促进本市科普工作整体水平的提高"⟩
theorem rule_beea3571e9a6_4 (e : Evidence) (cs : List Claim) :
    review check_beea3571e9a6_4 e cs = .matchesText ↔ applies check_beea3571e9a6_4 e cs :=
  matches_iff check_beea3571e9a6_4 e cs
example : tests check_beea3571e9a6_4 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第三十九条（节选）　鼓励和支持境内外企业、社会组织、个人依法设立科普基金，投资建设科普场馆、设施，捐赠财物资助科普事业。
政策表述与事项
-/
def check_beea3571e9a6_39 : Rule := ⟨"", [.encourage, .support], .none, "境内外企业、社会组织、个人依法设立科普基金，投资建设科普场馆、设施，捐赠财物资助科普事业"⟩
theorem rule_beea3571e9a6_39 (e : Evidence) (cs : List Claim) :
    review check_beea3571e9a6_39 e cs = .matchesText ↔ applies check_beea3571e9a6_39 e cs :=
  matches_iff check_beea3571e9a6_39 e cs
example : tests check_beea3571e9a6_39 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第十二条（节选）　支持建设农业科技示范展示基地、省级现代农业产业技术体系示范基地等，推进农业新品种、新技术、新装备的研发、测试和示范应用，加快培育壮大热带特色高效农业产业。
政策表述与事项
-/
def check_199af14e04bf_12 : Rule := ⟨"", [.support], .none, "建设农业科技示范展示基地、省级现代农业产业技术体系示范基地等，推进农业新品种、新技术、新装备的研发、测试和示范应用，加快培育壮大热带特色高效农业产业"⟩
theorem rule_199af14e04bf_12 (e : Evidence) (cs : List Claim) :
    review check_199af14e04bf_12 e cs = .matchesText ↔ applies check_199af14e04bf_12 e cs :=
  matches_iff check_199af14e04bf_12 e cs
example : tests check_199af14e04bf_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第十四条（节选）　鼓励、支持企业与高等学校、研发机构等联合开展产学研用协同创新，围绕战略性新兴产业、未来产业和传统产业转型升级的核心环节，推动重点产业的关键共性技术、前沿技术、现代工程技术攻关，促进创新链与产业链的深度融合，提升科技创新力、产业竞争力。
政策表述与事项
-/
def check_199af14e04bf_14 : Rule := ⟨"", [.encourage, .support], .none, "企业与高等学校、研发机构等联合开展产学研用协同创新，围绕战略性新兴产业、未来产业和传统产业转型升级的核心环节，推动重点产业的关键共性技术、前沿技术、现代工程技术攻关，促进创新链与产业链的深度融合，提升科技创新力、产业竞争力"⟩
theorem rule_199af14e04bf_14 (e : Evidence) (cs : List Claim) :
    review check_199af14e04bf_14 e cs = .matchesText ↔ applies check_199af14e04bf_14 e cs :=
  matches_iff check_199af14e04bf_14 e cs
example : tests check_199af14e04bf_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第二十八条（节选）　支持首台（套）重大技术装备、首批次新材料、首版次软件推广应用，促进科技创新产品规模化应用。
政策表述与事项
-/
def check_199af14e04bf_28 : Rule := ⟨"", [.support], .none, "首台（套）重大技术装备、首批次新材料、首版次软件推广应用，促进科技创新产品规模化应用"⟩
theorem rule_199af14e04bf_28 (e : Evidence) (cs : List Claim) :
    review check_199af14e04bf_28 e cs = .matchesText ↔ applies check_199af14e04bf_28 e cs :=
  matches_iff check_199af14e04bf_28 e cs
example : tests check_199af14e04bf_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2ac2cdce1d82
原文节选
第二十四条（节选）　鼓励在旅游景区、公园、广场、公交站台等公共场所以及设施规划建设中，体现本市的非物质文化遗产代表性项目特色文化元素。
政策表述与事项
-/
def check_52658ddc8f99_24 : Rule := ⟨"", [.encourage], .none, "在旅游景区、公园、广场、公交站台等公共场所以及设施规划建设中，体现本市的非物质文化遗产代表性项目特色文化元素"⟩
theorem rule_52658ddc8f99_24 (e : Evidence) (cs : List Claim) :
    review check_52658ddc8f99_24 e cs = .matchesText ↔ applies check_52658ddc8f99_24 e cs :=
  matches_iff check_52658ddc8f99_24 e cs
example : tests check_52658ddc8f99_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市革命历史文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a
原文节选
第十八条（节选）　鼓励组织和个人以琼崖革命、解放海南岛战役等革命历史文化为素材，创作文学、影视、音乐、舞蹈、戏剧、美术、书法等文艺作品。
政策表述与事项
-/
def check_b695aa2c037e_18 : Rule := ⟨"", [.encourage], .none, "组织和个人以琼崖革命、解放海南岛战役等革命历史文化为素材，创作文学、影视、音乐、舞蹈、戏剧、美术、书法等文艺作品"⟩
theorem rule_b695aa2c037e_18 (e : Evidence) (cs : List Claim) :
    review check_b695aa2c037e_18 e cs = .matchesText ↔ applies check_b695aa2c037e_18 e cs :=
  matches_iff check_b695aa2c037e_18 e cs
example : tests check_b695aa2c037e_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海口市革命历史文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a
原文节选
第十九条（节选）　鼓励国家机关、企业事业单位、人民团体、村民委员会、居民委员会和其他社会组织利用中共琼崖第一次代表大会旧址、琼崖工农红军云龙改编旧址、解放海南岛战役烈士陵园、冯白驹故居、李硕勋烈士纪念亭、李向群烈士纪念广场、秀英炮台等革命历史文化遗存开展相关的主题教育活动。
政策表述与事项
-/
def check_b695aa2c037e_19 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位、人民团体、村民委员会、居民委员会和其他社会组织利用中共琼崖第一次代表大会旧址、琼崖工农红军云龙改编旧址、解放海南岛战役烈士陵园、冯白驹故居、李硕勋烈士纪念亭、李向群烈士纪念广场、秀英炮台等革命历史文化遗存开展相关的主题教育活动"⟩
theorem rule_b695aa2c037e_19 (e : Evidence) (cs : List Claim) :
    review check_b695aa2c037e_19 e cs = .matchesText ↔ applies check_b695aa2c037e_19 e cs :=
  matches_iff check_b695aa2c037e_19 e cs
example : tests check_b695aa2c037e_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
