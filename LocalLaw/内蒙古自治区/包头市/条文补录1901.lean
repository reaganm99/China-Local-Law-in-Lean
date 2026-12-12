import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《包头市五当召保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b
原文节选
第五条（节选）　鼓励社会力量参与五当召的保护，开展多种形式的合作与交流。
政策表述与事项
-/
def check_4028106d266e_5 : Rule := ⟨"", [.encourage], .none, "社会力量参与五当召的保护，开展多种形式的合作与交流"⟩
theorem rule_4028106d266e_5 (e : Evidence) (cs : List Claim) :
    review check_4028106d266e_5 e cs = .matchesText ↔ applies check_4028106d266e_5 e cs :=
  matches_iff check_4028106d266e_5 e cs
example : tests check_4028106d266e_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第六条（节选）　鼓励和支持工业园区发挥引领示范作用，为优化营商环境探索有益经验。
政策表述与事项
-/
def check_bdab6769688f_6 : Rule := ⟨"", [.encourage, .support], .none, "工业园区发挥引领示范作用，为优化营商环境探索有益经验"⟩
theorem rule_bdab6769688f_6 (e : Evidence) (cs : List Claim) :
    review check_bdab6769688f_6 e cs = .matchesText ↔ applies check_bdab6769688f_6 e cs :=
  matches_iff check_bdab6769688f_6 e cs
example : tests check_bdab6769688f_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第四十四条（节选）　支持市场主体建立健全环境社会治理体系，开展环境社会治理实践，提升社会形象和声誉。
政策表述与事项
-/
def check_bdab6769688f_44 : Rule := ⟨"", [.support], .none, "市场主体建立健全环境社会治理体系，开展环境社会治理实践，提升社会形象和声誉"⟩
theorem rule_bdab6769688f_44 (e : Evidence) (cs : List Claim) :
    review check_bdab6769688f_44 e cs = .matchesText ↔ applies check_bdab6769688f_44 e cs :=
  matches_iff check_bdab6769688f_44 e cs
example : tests check_bdab6769688f_44 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
原文节选
第四条（节选）　鼓励、支持再生水生产、利用的科学研究和技术开发，引进和推广新技术、新工艺、新设备，积极拓展再生水利用领域和规模，促进再生水节约集约、高效利用。
政策表述与事项
-/
def check_17accc1d7e15_4 : Rule := ⟨"", [.encourage, .support], .none, "再生水生产、利用的科学研究和技术开发，引进和推广新技术、新工艺、新设备，积极拓展再生水利用领域和规模，促进再生水节约集约、高效利用"⟩
theorem rule_17accc1d7e15_4 (e : Evidence) (cs : List Claim) :
    review check_17accc1d7e15_4 e cs = .matchesText ↔ applies check_17accc1d7e15_4 e cs :=
  matches_iff check_17accc1d7e15_4 e cs
example : tests check_17accc1d7e15_4 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第六条（节选）　本市鼓励推广新技术、新能源、新装备，加强城市公共汽车客运智慧化建设，推进物联网、大数据、移动互联网等现代信息技术在城市公共汽车客运规划、建设、运营服务和管理方面的应用。
政策表述与事项
-/
def check_843d252c2bb0_6 : Rule := ⟨"本市", [.encourage], .none, "推广新技术、新能源、新装备，加强城市公共汽车客运智慧化建设，推进物联网、大数据、移动互联网等现代信息技术在城市公共汽车客运规划、建设、运营服务和管理方面的应用"⟩
theorem rule_843d252c2bb0_6 (e : Evidence) (cs : List Claim) :
    review check_843d252c2bb0_6 e cs = .matchesText ↔ applies check_843d252c2bb0_6 e cs :=
  matches_iff check_843d252c2bb0_6 e cs
example : tests check_843d252c2bb0_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
原文节选
第十九条（节选）　鼓励和支持国家机关、企业事业单位、社会组织利用本单位场所、设施设立爱心服务点，为环卫工人、园林工人、快递从业人员和其他户外工作人员免费提供饮用水、饭菜加热、遮风避雨等便利服务。
政策表述与事项
-/
def check_c2caa68dc84c_19 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企业事业单位、社会组织利用本单位场所、设施设立爱心服务点，为环卫工人、园林工人、快递从业人员和其他户外工作人员免费提供饮用水、饭菜加热、遮风避雨等便利服务"⟩
theorem rule_c2caa68dc84c_19 (e : Evidence) (cs : List Claim) :
    review check_c2caa68dc84c_19 e cs = .matchesText ↔ applies check_c2caa68dc84c_19 e cs :=
  matches_iff check_c2caa68dc84c_19 e cs
example : tests check_c2caa68dc84c_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
原文节选
第二十条（节选）　鼓励和支持国家机关、企业事业单位、社会组织广泛开展形势政策宣传解读，主动为群众排忧解难，推动文明行为促进工作落到实处。
政策表述与事项
-/
def check_c2caa68dc84c_20 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企业事业单位、社会组织广泛开展形势政策宣传解读，主动为群众排忧解难，推动文明行为促进工作落到实处"⟩
theorem rule_c2caa68dc84c_20 (e : Evidence) (cs : List Claim) :
    review check_c2caa68dc84c_20 e cs = .matchesText ↔ applies check_c2caa68dc84c_20 e cs :=
  matches_iff check_c2caa68dc84c_20 e cs
example : tests check_c2caa68dc84c_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第三十五条（节选）　鼓励国家机关、企业事业单位成立志愿服务组织，开展志愿服务活动。
政策表述与事项
-/
def check_194f17f0e88d_35 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位成立志愿服务组织，开展志愿服务活动"⟩
theorem rule_194f17f0e88d_35 (e : Evidence) (cs : List Claim) :
    review check_194f17f0e88d_35 e cs = .matchesText ↔ applies check_194f17f0e88d_35 e cs :=
  matches_iff check_194f17f0e88d_35 e cs
example : tests check_194f17f0e88d_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第二十七条（节选）　鼓励、支持和引导教育机构、社会团体和其他组织及个人通过举办家长学校、教育讲座等形式开展家庭教育指导，为父母或者其他监护人教育未成年人提供服务。
政策表述与事项
-/
def check_99d6c6655cee_27 : Rule := ⟨"", [.encourage, .support, .guide], .none, "教育机构、社会团体和其他组织及个人通过举办家长学校、教育讲座等形式开展家庭教育指导，为父母或者其他监护人教育未成年人提供服务"⟩
theorem rule_99d6c6655cee_27 (e : Evidence) (cs : List Claim) :
    review check_99d6c6655cee_27 e cs = .matchesText ↔ applies check_99d6c6655cee_27 e cs :=
  matches_iff check_99d6c6655cee_27 e cs
example : tests check_99d6c6655cee_27 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《包头市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704
原文节选
第七条（节选）　鼓励残疾人自尊、自信、自强、自立，为社会主义建设贡献力量。
政策表述与事项
-/
def check_b020486b7c59_7 : Rule := ⟨"", [.encourage], .none, "残疾人自尊、自信、自强、自立，为社会主义建设贡献力量"⟩
theorem rule_b020486b7c59_7 (e : Evidence) (cs : List Claim) :
    review check_b020486b7c59_7 e cs = .matchesText ↔ applies check_b020486b7c59_7 e cs :=
  matches_iff check_b020486b7c59_7 e cs
example : tests check_b020486b7c59_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第六条（节选）　鼓励和支持科研机构、高等院校、企业和社会组织共同参与气象灾害防御科学技术研究、技术创新、技术推广及相关装备、产品研发，推动人工智能、大数据等数智化建设与气象深度融合，加强早期预警等国际合作与交流，提高气象灾害防御的科技水平。
政策表述与事项
-/
def check_fbcaefad7311_6 : Rule := ⟨"", [.encourage, .support], .none, "科研机构、高等院校、企业和社会组织共同参与气象灾害防御科学技术研究、技术创新、技术推广及相关装备、产品研发，推动人工智能、大数据等数智化建设与气象深度融合，加强早期预警等国际合作与交流，提高气象灾害防御的科技水平"⟩
theorem rule_fbcaefad7311_6 (e : Evidence) (cs : List Claim) :
    review check_fbcaefad7311_6 e cs = .matchesText ↔ applies check_fbcaefad7311_6 e cs :=
  matches_iff check_fbcaefad7311_6 e cs
example : tests check_fbcaefad7311_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第二十六条（节选）　鼓励和支持保险机构开展气象灾害保险业务，推出适合本地气象灾害特点的产品和服务。
政策表述与事项
-/
def check_fbcaefad7311_26 : Rule := ⟨"", [.encourage, .support], .none, "保险机构开展气象灾害保险业务，推出适合本地气象灾害特点的产品和服务"⟩
theorem rule_fbcaefad7311_26 (e : Evidence) (cs : List Claim) :
    review check_fbcaefad7311_26 e cs = .matchesText ↔ applies check_fbcaefad7311_26 e cs :=
  matches_iff check_fbcaefad7311_26 e cs
example : tests check_fbcaefad7311_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第六条（节选）　鼓励开展燃气科学技术研究，推广安全、环保、节能的先进技术。
政策表述与事项
-/
def check_7ab5320e6888_6 : Rule := ⟨"", [.encourage], .none, "开展燃气科学技术研究，推广安全、环保、节能的先进技术"⟩
theorem rule_7ab5320e6888_6 (e : Evidence) (cs : List Claim) :
    review check_7ab5320e6888_6 e cs = .matchesText ↔ applies check_7ab5320e6888_6 e cs :=
  matches_iff check_7ab5320e6888_6 e cs
example : tests check_7ab5320e6888_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
