import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文节选
第十二条（节选）　鼓励企业应用工业互联网、云计算、大数据、人工智能等新一代信息技术与生产经营全过程、全要素深度融合，开展新技术、新产品、新场景应用示范，推动设计、生产、管理、服务等全流程智能升级。
政策表述与事项
-/
def check_0d83127593f6_12 : Rule := ⟨"", [.encourage], .none, "企业应用工业互联网、云计算、大数据、人工智能等新一代信息技术与生产经营全过程、全要素深度融合，开展新技术、新产品、新场景应用示范，推动设计、生产、管理、服务等全流程智能升级"⟩
theorem rule_0d83127593f6_12 (e : Evidence) (cs : List Claim) :
    review check_0d83127593f6_12 e cs = .matchesText ↔ applies check_0d83127593f6_12 e cs :=
  matches_iff check_0d83127593f6_12 e cs
example : tests check_0d83127593f6_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文节选
第十四条（节选）　鼓励产业链中的企业协同联动，围绕主导产品创新迭代、重大共性技术攻关、数据协同处理和赋能等，加强与省内外创新联合体对接，开展产业链协同化改造，建立上下游分工合作、互融共生、利益共享的一体化技术改造新模式。
政策表述与事项
-/
def check_0d83127593f6_14 : Rule := ⟨"", [.encourage], .none, "产业链中的企业协同联动，围绕主导产品创新迭代、重大共性技术攻关、数据协同处理和赋能等，加强与省内外创新联合体对接，开展产业链协同化改造，建立上下游分工合作、互融共生、利益共享的一体化技术改造新模式"⟩
theorem rule_0d83127593f6_14 (e : Evidence) (cs : List Claim) :
    review check_0d83127593f6_14 e cs = .matchesText ↔ applies check_0d83127593f6_14 e cs :=
  matches_iff check_0d83127593f6_14 e cs
example : tests check_0d83127593f6_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文节选
第十六条（节选）　引导企业采用先进技术，开展生产工艺流程优化改造，提高质量在线监测、产品全生命周期质量追溯能力，提升产品合格率和可靠性。
政策表述与事项
-/
def check_0d83127593f6_16 : Rule := ⟨"", [.guide], .none, "企业采用先进技术，开展生产工艺流程优化改造，提高质量在线监测、产品全生命周期质量追溯能力，提升产品合格率和可靠性"⟩
theorem rule_0d83127593f6_16 (e : Evidence) (cs : List Claim) :
    review check_0d83127593f6_16 e cs = .matchesText ↔ applies check_0d83127593f6_16 e cs :=
  matches_iff check_0d83127593f6_16 e cs
example : tests check_0d83127593f6_16 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文节选
第十七条（节选）　鼓励支持企业在技术改造实施过程中推行绿色设计，建设绿色工厂，打造绿色供应链。
政策表述与事项
-/
def check_0d83127593f6_17 : Rule := ⟨"", [.encourage, .support], .none, "企业在技术改造实施过程中推行绿色设计，建设绿色工厂，打造绿色供应链"⟩
theorem rule_0d83127593f6_17 (e : Evidence) (cs : List Claim) :
    review check_0d83127593f6_17 e cs = .matchesText ↔ applies check_0d83127593f6_17 e cs :=
  matches_iff check_0d83127593f6_17 e cs
example : tests check_0d83127593f6_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文节选
第十九条（节选）　鼓励和支持中小微企业针对生产线、设备、工艺、技术、材料、产品等，实施投入小、见效快的微技改。
政策表述与事项
-/
def check_0d83127593f6_19 : Rule := ⟨"", [.encourage, .support], .none, "中小微企业针对生产线、设备、工艺、技术、材料、产品等，实施投入小、见效快的微技改"⟩
theorem rule_0d83127593f6_19 (e : Evidence) (cs : List Claim) :
    review check_0d83127593f6_19 e cs = .matchesText ↔ applies check_0d83127593f6_19 e cs :=
  matches_iff check_0d83127593f6_19 e cs
example : tests check_0d83127593f6_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文节选
第二十九条（节选）　鼓励和支持企业建立完善高技能人才引进、培养和使用机制，改善企业科技人员和技能型人才待遇，激励职工开展技术创新和技术改进。
政策表述与事项
-/
def check_0d83127593f6_29 : Rule := ⟨"", [.encourage, .support], .none, "企业建立完善高技能人才引进、培养和使用机制，改善企业科技人员和技能型人才待遇，激励职工开展技术创新和技术改进"⟩
theorem rule_0d83127593f6_29 (e : Evidence) (cs : List Claim) :
    review check_0d83127593f6_29 e cs = .matchesText ↔ applies check_0d83127593f6_29 e cs :=
  matches_iff check_0d83127593f6_29 e cs
example : tests check_0d83127593f6_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文节选
第三十一条（节选）　鼓励和支持行业协会、中介机构和其他社会组织发挥专业优势，建立完善知识产权、科技成果转化、试验检测等公共服务平台，为企业技术改造提供服务。
政策表述与事项
-/
def check_0d83127593f6_31 : Rule := ⟨"", [.encourage, .support], .none, "行业协会、中介机构和其他社会组织发挥专业优势，建立完善知识产权、科技成果转化、试验检测等公共服务平台，为企业技术改造提供服务"⟩
theorem rule_0d83127593f6_31 (e : Evidence) (cs : List Claim) :
    review check_0d83127593f6_31 e cs = .matchesText ↔ applies check_0d83127593f6_31 e cs :=
  matches_iff check_0d83127593f6_31 e cs
example : tests check_0d83127593f6_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第十九条（节选）　支持科技研发资源开放共享，完善研发资源共享服务平台。
政策表述与事项
-/
def check_41a42e14d482_19 : Rule := ⟨"", [.support], .none, "科技研发资源开放共享，完善研发资源共享服务平台"⟩
theorem rule_41a42e14d482_19 (e : Evidence) (cs : List Claim) :
    review check_41a42e14d482_19 e cs = .matchesText ↔ applies check_41a42e14d482_19 e cs :=
  matches_iff check_41a42e14d482_19 e cs
example : tests check_41a42e14d482_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第二十四条（节选）　鼓励传统村落在延续传统生产生活方式的基础上，积极发展特色种植业、养殖业、林果业、加工业、观光休闲农业以及其他符合地方特色优势的农业产业。
政策表述与事项
-/
def check_0d3a89d2005b_24 : Rule := ⟨"", [.encourage], .none, "传统村落在延续传统生产生活方式的基础上，积极发展特色种植业、养殖业、林果业、加工业、观光休闲农业以及其他符合地方特色优势的农业产业"⟩
theorem rule_0d3a89d2005b_24 (e : Evidence) (cs : List Claim) :
    review check_0d3a89d2005b_24 e cs = .matchesText ↔ applies check_0d3a89d2005b_24 e cs :=
  matches_iff check_0d3a89d2005b_24 e cs
example : tests check_0d3a89d2005b_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第二十八条（节选）　鼓励、支持农村集体经济组织和村民以农村土地经营权、传统建筑、房屋、资金、劳务等入股的方式，参与传统村落保护发展，合理享有传统村落保护利用收益。
政策表述与事项
-/
def check_0d3a89d2005b_28 : Rule := ⟨"", [.encourage, .support], .none, "农村集体经济组织和村民以农村土地经营权、传统建筑、房屋、资金、劳务等入股的方式，参与传统村落保护发展，合理享有传统村落保护利用收益"⟩
theorem rule_0d3a89d2005b_28 (e : Evidence) (cs : List Claim) :
    review check_0d3a89d2005b_28 e cs = .matchesText ↔ applies check_0d3a89d2005b_28 e cs :=
  matches_iff check_0d3a89d2005b_28 e cs
example : tests check_0d3a89d2005b_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第十条（节选）　鼓励利用政府储备用地、待建土地、空闲厂区、边角空地、桥下空间等闲置场地，在符合安全规定的前提下，设置临时停车设施。
政策表述与事项
-/
def check_69a74300a38c_10 : Rule := ⟨"", [.encourage], .none, "利用政府储备用地、待建土地、空闲厂区、边角空地、桥下空间等闲置场地，在符合安全规定的前提下，设置临时停车设施"⟩
theorem rule_69a74300a38c_10 (e : Evidence) (cs : List Claim) :
    review check_69a74300a38c_10 e cs = .matchesText ↔ applies check_69a74300a38c_10 e cs :=
  matches_iff check_69a74300a38c_10 e cs
example : tests check_69a74300a38c_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第二十九条（节选）　鼓励住宅小区业主通过业主大会制定住宅小区停车规约，实现住宅小区停车管理和服务自治。
政策表述与事项
-/
def check_69a74300a38c_29 : Rule := ⟨"", [.encourage], .none, "住宅小区业主通过业主大会制定住宅小区停车规约，实现住宅小区停车管理和服务自治"⟩
theorem rule_69a74300a38c_29 (e : Evidence) (cs : List Claim) :
    review check_69a74300a38c_29 e cs = .matchesText ↔ applies check_69a74300a38c_29 e cs :=
  matches_iff check_69a74300a38c_29 e cs
example : tests check_69a74300a38c_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第十二条（节选）　鼓励在农村公路建设中应用新技术、新材料、新工艺、新设备，合理使用环保工艺和环保材料，推动资源循环利用。
政策表述与事项
-/
def check_896bd4a8338d_12 : Rule := ⟨"", [.encourage], .none, "在农村公路建设中应用新技术、新材料、新工艺、新设备，合理使用环保工艺和环保材料，推动资源循环利用"⟩
theorem rule_896bd4a8338d_12 (e : Evidence) (cs : List Claim) :
    review check_896bd4a8338d_12 e cs = .matchesText ↔ applies check_896bd4a8338d_12 e cs :=
  matches_iff check_896bd4a8338d_12 e cs
example : tests check_896bd4a8338d_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第四十八条（节选）　鼓励区（市）人民政府将农村公路建设和一定时期的养护进行捆绑招标，将农村公路与产业、园区、乡村旅游等经营性项目共同开发，运营收益用于农村公路养护。
政策表述与事项
-/
def check_896bd4a8338d_48 : Rule := ⟨"", [.encourage], .none, "区（市）人民政府将农村公路建设和一定时期的养护进行捆绑招标，将农村公路与产业、园区、乡村旅游等经营性项目共同开发，运营收益用于农村公路养护"⟩
theorem rule_896bd4a8338d_48 (e : Evidence) (cs : List Claim) :
    review check_896bd4a8338d_48 e cs = .matchesText ↔ applies check_896bd4a8338d_48 e cs :=
  matches_iff check_896bd4a8338d_48 e cs
example : tests check_896bd4a8338d_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第八条（节选）　鼓励建立园林绿化行业协会，加强行业自律。
政策表述与事项
-/
def check_51c709f4ad2e_8 : Rule := ⟨"", [.encourage], .none, "建立园林绿化行业协会，加强行业自律"⟩
theorem rule_51c709f4ad2e_8 (e : Evidence) (cs : List Claim) :
    review check_51c709f4ad2e_8 e cs = .matchesText ↔ applies check_51c709f4ad2e_8 e cs :=
  matches_iff check_51c709f4ad2e_8 e cs
example : tests check_51c709f4ad2e_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第十九条（节选）　鼓励以居民住宅楼、桥柱、围栏、棚架、墙体等为载体，在符合公共安全的情况下，实施垂直绿化、屋顶绿化等立体绿化。
政策表述与事项
-/
def check_51c709f4ad2e_19 : Rule := ⟨"", [.encourage], .none, "以居民住宅楼、桥柱、围栏、棚架、墙体等为载体，在符合公共安全的情况下，实施垂直绿化、屋顶绿化等立体绿化"⟩
theorem rule_51c709f4ad2e_19 (e : Evidence) (cs : List Claim) :
    review check_51c709f4ad2e_19 e cs = .matchesText ↔ applies check_51c709f4ad2e_19 e cs :=
  matches_iff check_51c709f4ad2e_19 e cs
example : tests check_51c709f4ad2e_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第三十一条（节选）　鼓励利用大运河沿线历史遗留的老作坊、旧厂房等工业设施，探索活化利用模式，打造具有生产流程体验、历史人文与科普教育、特色产品推广等功能的大运河工业旅游项目。
政策表述与事项
-/
def check_fbddfb168f8a_31 : Rule := ⟨"", [.encourage], .none, "利用大运河沿线历史遗留的老作坊、旧厂房等工业设施，探索活化利用模式，打造具有生产流程体验、历史人文与科普教育、特色产品推广等功能的大运河工业旅游项目"⟩
theorem rule_fbddfb168f8a_31 (e : Evidence) (cs : List Claim) :
    review check_fbddfb168f8a_31 e cs = .matchesText ↔ applies check_fbddfb168f8a_31 e cs :=
  matches_iff check_fbddfb168f8a_31 e cs
example : tests check_fbddfb168f8a_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第三十四条（节选）　鼓励对沿线古码头、旧港区进行保护性修缮与功能提升，加强大运河旅游码头及配套工程建设，推动大运河适宜河段旅游通航。
政策表述与事项
-/
def check_fbddfb168f8a_34 : Rule := ⟨"", [.encourage], .none, "对沿线古码头、旧港区进行保护性修缮与功能提升，加强大运河旅游码头及配套工程建设，推动大运河适宜河段旅游通航"⟩
theorem rule_fbddfb168f8a_34 (e : Evidence) (cs : List Claim) :
    review check_fbddfb168f8a_34 e cs = .matchesText ↔ applies check_fbddfb168f8a_34 e cs :=
  matches_iff check_fbddfb168f8a_34 e cs
example : tests check_fbddfb168f8a_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第四十条（节选）　鼓励开展以大运河文化为主题的戏曲、文学、书法、美术、动漫、影视等领域的文艺创作、展演展播活动，丰富大运河文化艺术创作体系，弘扬传播大运河文化。
政策表述与事项
-/
def check_fbddfb168f8a_40 : Rule := ⟨"", [.encourage], .none, "开展以大运河文化为主题的戏曲、文学、书法、美术、动漫、影视等领域的文艺创作、展演展播活动，丰富大运河文化艺术创作体系，弘扬传播大运河文化"⟩
theorem rule_fbddfb168f8a_40 (e : Evidence) (cs : List Claim) :
    review check_fbddfb168f8a_40 e cs = .matchesText ↔ applies check_fbddfb168f8a_40 e cs :=
  matches_iff check_fbddfb168f8a_40 e cs
example : tests check_fbddfb168f8a_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第四十二条（节选）　支持高等学校、中等职业学校、文化场馆、科研机构等与非物质文化遗产代表性传承人合作，建立非物质文化遗产教学和实训基地，举办研讨论坛、技艺交流、技艺传承等活动，拓展大运河非物质文化遗产传承途径。
政策表述与事项
-/
def check_fbddfb168f8a_42 : Rule := ⟨"", [.support], .none, "高等学校、中等职业学校、文化场馆、科研机构等与非物质文化遗产代表性传承人合作，建立非物质文化遗产教学和实训基地，举办研讨论坛、技艺交流、技艺传承等活动，拓展大运河非物质文化遗产传承途径"⟩
theorem rule_fbddfb168f8a_42 (e : Evidence) (cs : List Claim) :
    review check_fbddfb168f8a_42 e cs = .matchesText ↔ applies check_fbddfb168f8a_42 e cs :=
  matches_iff check_fbddfb168f8a_42 e cs
example : tests check_fbddfb168f8a_42 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第三十条（节选）　鼓励支持社会资金在国土资源部门的指导下参与破损山体修复治理工作，对修复治理山体投入大、效果好的单位和个人，给予适当补助、表彰奖励。
政策表述与事项
-/
def check_0970d1bafc92_30 : Rule := ⟨"", [.encourage, .support], .none, "社会资金在国土资源部门的指导下参与破损山体修复治理工作，对修复治理山体投入大、效果好的单位和个人，给予适当补助、表彰奖励"⟩
theorem rule_0970d1bafc92_30 (e : Evidence) (cs : List Claim) :
    review check_0970d1bafc92_30 e cs = .matchesText ↔ applies check_0970d1bafc92_30 e cs :=
  matches_iff check_0970d1bafc92_30 e cs
example : tests check_0970d1bafc92_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第十八条（节选）　鼓励和支持扶老、助残、扶贫、济困、助学、赈灾、医疗救助等慈善公益活动，依法保护慈善公益活动参与者的合法权益。
政策表述与事项
-/
def check_47f0f1481999_18 : Rule := ⟨"", [.encourage, .support], .none, "扶老、助残、扶贫、济困、助学、赈灾、医疗救助等慈善公益活动，依法保护慈善公益活动参与者的合法权益"⟩
theorem rule_47f0f1481999_18 (e : Evidence) (cs : List Claim) :
    review check_47f0f1481999_18 e cs = .matchesText ↔ applies check_47f0f1481999_18 e cs :=
  matches_iff check_47f0f1481999_18 e cs
example : tests check_47f0f1481999_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第三十二条（节选）　鼓励、支持、引导单位和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明宣传。
政策表述与事项
-/
def check_47f0f1481999_32 : Rule := ⟨"", [.encourage, .support, .guide], .none, "单位和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明宣传"⟩
theorem rule_47f0f1481999_32 (e : Evidence) (cs : List Claim) :
    review check_47f0f1481999_32 e cs = .matchesText ↔ applies check_47f0f1481999_32 e cs :=
  matches_iff check_47f0f1481999_32 e cs
example : tests check_47f0f1481999_32 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第十九条（节选）　支持建设大型石榴综合交易中心，完善冷链保鲜、仓储物流、电子商务和质量检测等配套服务功能，扩大石榴鲜果、苗木、盆景盆栽、文创产品和石榴制品交易规模，打造辐射全国的石榴产品贸易集散中心。
政策表述与事项
-/
def check_48e95e2d42da_19 : Rule := ⟨"", [.support], .none, "建设大型石榴综合交易中心，完善冷链保鲜、仓储物流、电子商务和质量检测等配套服务功能，扩大石榴鲜果、苗木、盆景盆栽、文创产品和石榴制品交易规模，打造辐射全国的石榴产品贸易集散中心"⟩
theorem rule_48e95e2d42da_19 (e : Evidence) (cs : List Claim) :
    review check_48e95e2d42da_19 e cs = .matchesText ↔ applies check_48e95e2d42da_19 e cs :=
  matches_iff check_48e95e2d42da_19 e cs
example : tests check_48e95e2d42da_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第二十条（节选）　鼓励和支持石榴生产经营主体在国内外市场、电子商务平台合理布设销售网点，采取直采直销、连锁经营、电商直播、精细化定制等方式开展交易，实现线上线下全渠道销售。
政策表述与事项
-/
def check_48e95e2d42da_20 : Rule := ⟨"", [.encourage, .support], .none, "石榴生产经营主体在国内外市场、电子商务平台合理布设销售网点，采取直采直销、连锁经营、电商直播、精细化定制等方式开展交易，实现线上线下全渠道销售"⟩
theorem rule_48e95e2d42da_20 (e : Evidence) (cs : List Claim) :
    review check_48e95e2d42da_20 e cs = .matchesText ↔ applies check_48e95e2d42da_20 e cs :=
  matches_iff check_48e95e2d42da_20 e cs
example : tests check_48e95e2d42da_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第二十一条（节选）　鼓励企业、农民专业合作社和个人建设现代化冷藏保鲜设施，发展冷链运输，完善从产地到市场的石榴冷链运输体系。
政策表述与事项
-/
def check_48e95e2d42da_21 : Rule := ⟨"", [.encourage], .none, "企业、农民专业合作社和个人建设现代化冷藏保鲜设施，发展冷链运输，完善从产地到市场的石榴冷链运输体系"⟩
theorem rule_48e95e2d42da_21 (e : Evidence) (cs : List Claim) :
    review check_48e95e2d42da_21 e cs = .matchesText ↔ applies check_48e95e2d42da_21 e cs :=
  matches_iff check_48e95e2d42da_21 e cs
example : tests check_48e95e2d42da_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第二十四条（节选）　鼓励和支持石榴生产经营主体参加国内外展销会、交易会、博览会、推介会等活动，提升品牌知名度和影响力。
政策表述与事项
-/
def check_48e95e2d42da_24 : Rule := ⟨"", [.encourage, .support], .none, "石榴生产经营主体参加国内外展销会、交易会、博览会、推介会等活动，提升品牌知名度和影响力"⟩
theorem rule_48e95e2d42da_24 (e : Evidence) (cs : List Claim) :
    review check_48e95e2d42da_24 e cs = .matchesText ↔ applies check_48e95e2d42da_24 e cs :=
  matches_iff check_48e95e2d42da_24 e cs
example : tests check_48e95e2d42da_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第二十九条（节选）　支持高等学校、科研院所等事业单位、社会团体和石榴生产经营主体参与制定石榴产业相关的国家标准、行业标准、地方标准和团体标准，完善石榴全产业链标准体系。
政策表述与事项
-/
def check_48e95e2d42da_29 : Rule := ⟨"", [.support], .none, "高等学校、科研院所等事业单位、社会团体和石榴生产经营主体参与制定石榴产业相关的国家标准、行业标准、地方标准和团体标准，完善石榴全产业链标准体系"⟩
theorem rule_48e95e2d42da_29 (e : Evidence) (cs : List Claim) :
    review check_48e95e2d42da_29 e cs = .matchesText ↔ applies check_48e95e2d42da_29 e cs :=
  matches_iff check_48e95e2d42da_29 e cs
example : tests check_48e95e2d42da_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第三十四条（节选）　鼓励创新盆景盆栽制作工艺，推广小型化、特色化石榴盆景，发展集电商、生态、休闲、娱乐于一体的石榴盆景盆栽特色集聚区。
政策表述与事项
-/
def check_48e95e2d42da_34 : Rule := ⟨"", [.encourage], .none, "创新盆景盆栽制作工艺，推广小型化、特色化石榴盆景，发展集电商、生态、休闲、娱乐于一体的石榴盆景盆栽特色集聚区"⟩
theorem rule_48e95e2d42da_34 (e : Evidence) (cs : List Claim) :
    review check_48e95e2d42da_34 e cs = .matchesText ↔ applies check_48e95e2d42da_34 e cs :=
  matches_iff check_48e95e2d42da_34 e cs
example : tests check_48e95e2d42da_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第三十六条（节选）　支持建设石榴民族风情特色景区，提升冠世榴园景区建设管理水平。
政策表述与事项
-/
def check_48e95e2d42da_36 : Rule := ⟨"", [.support], .none, "建设石榴民族风情特色景区，提升冠世榴园景区建设管理水平"⟩
theorem rule_48e95e2d42da_36 (e : Evidence) (cs : List Claim) :
    review check_48e95e2d42da_36 e cs = .matchesText ↔ applies check_48e95e2d42da_36 e cs :=
  matches_iff check_48e95e2d42da_36 e cs
example : tests check_48e95e2d42da_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第三十七条（节选）　鼓励开发石榴主题系列文艺作品、文创产品，扩大石榴文化的影响力。
政策表述与事项
-/
def check_48e95e2d42da_37 : Rule := ⟨"", [.encourage], .none, "开发石榴主题系列文艺作品、文创产品，扩大石榴文化的影响力"⟩
theorem rule_48e95e2d42da_37 (e : Evidence) (cs : List Claim) :
    review check_48e95e2d42da_37 e cs = .matchesText ↔ applies check_48e95e2d42da_37 e cs :=
  matches_iff check_48e95e2d42da_37 e cs
example : tests check_48e95e2d42da_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第四十五条（节选）　鼓励有条件的高等学校、中等职业院校设置石榴产业相关教学课程或者专业，加大石榴产业专业人才的培养力度。
政策表述与资格
-/
def check_48e95e2d42da_45 : Rule := ⟨"", [.encourage], .qualification "有条件的", "高等学校、中等职业院校设置石榴产业相关教学课程或者专业，加大石榴产业专业人才的培养力度"⟩
theorem rule_48e95e2d42da_45 (e : Evidence) (cs : List Claim) :
    review check_48e95e2d42da_45 e cs = .matchesText ↔ applies check_48e95e2d42da_45 e cs :=
  matches_iff check_48e95e2d42da_45 e cs
example : tests check_48e95e2d42da_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第四十七条（节选）　支持加大物联网、人工智能等技术和机械装备应用，建设石榴产业数字化现代设施，实现智慧化管理、智能化生产。
政策表述与事项
-/
def check_48e95e2d42da_47 : Rule := ⟨"", [.support], .none, "加大物联网、人工智能等技术和机械装备应用，建设石榴产业数字化现代设施，实现智慧化管理、智能化生产"⟩
theorem rule_48e95e2d42da_47 (e : Evidence) (cs : List Claim) :
    review check_48e95e2d42da_47 e cs = .matchesText ↔ applies check_48e95e2d42da_47 e cs :=
  matches_iff check_48e95e2d42da_47 e cs
example : tests check_48e95e2d42da_47 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186353b43b12270
原文节选
第十一条（节选）　鼓励基层组织负责人担任网格长，镇（街道）工作人员担任网格指导员。
政策表述与事项
-/
def check_6cfade724379_11 : Rule := ⟨"", [.encourage], .none, "基层组织负责人担任网格长，镇（街道）工作人员担任网格指导员"⟩
theorem rule_6cfade724379_11 (e : Evidence) (cs : List Claim) :
    review check_6cfade724379_11 e cs = .matchesText ↔ applies check_6cfade724379_11 e cs :=
  matches_iff check_6cfade724379_11 e cs
example : tests check_6cfade724379_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第十一条（节选）　鼓励锂电企业通过资源勘探合作、股权收购、长期协议等方式建立市外资源基地，为锂电产业长期发展提供资源支撑。
政策表述与事项
-/
def check_b0b9e1d36b95_11 : Rule := ⟨"", [.encourage], .none, "锂电企业通过资源勘探合作、股权收购、长期协议等方式建立市外资源基地，为锂电产业长期发展提供资源支撑"⟩
theorem rule_b0b9e1d36b95_11 (e : Evidence) (cs : List Claim) :
    review check_b0b9e1d36b95_11 e cs = .matchesText ↔ applies check_b0b9e1d36b95_11 e cs :=
  matches_iff check_b0b9e1d36b95_11 e cs
example : tests check_b0b9e1d36b95_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第十五条（节选）　鼓励市内锂电企业加强供需合作，降低运输成本，推动产业链上下游协同发展。
政策表述与事项
-/
def check_b0b9e1d36b95_15 : Rule := ⟨"", [.encourage], .none, "市内锂电企业加强供需合作，降低运输成本，推动产业链上下游协同发展"⟩
theorem rule_b0b9e1d36b95_15 (e : Evidence) (cs : List Claim) :
    review check_b0b9e1d36b95_15 e cs = .matchesText ↔ applies check_b0b9e1d36b95_15 e cs :=
  matches_iff check_b0b9e1d36b95_15 e cs
example : tests check_b0b9e1d36b95_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第十七条（节选）　支持大型企业与产业链上下游中小微企业组建创新联合体，开展产业共性技术研发和关键核心技术攻关，构建协同创新、资源共享、融合发展的产业生态。
政策表述与事项
-/
def check_b0b9e1d36b95_17 : Rule := ⟨"", [.support], .none, "大型企业与产业链上下游中小微企业组建创新联合体，开展产业共性技术研发和关键核心技术攻关，构建协同创新、资源共享、融合发展的产业生态"⟩
theorem rule_b0b9e1d36b95_17 (e : Evidence) (cs : List Claim) :
    review check_b0b9e1d36b95_17 e cs = .matchesText ↔ applies check_b0b9e1d36b95_17 e cs :=
  matches_iff check_b0b9e1d36b95_17 e cs
example : tests check_b0b9e1d36b95_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第十九条（节选）　支持企业通过自主建设、联合研发、校企共建等多种方式在市外开展研发创新，借助外地高端人才优势，形成研发成果，在本市实现科技成果转化。
政策表述与事项
-/
def check_b0b9e1d36b95_19 : Rule := ⟨"", [.support], .none, "企业通过自主建设、联合研发、校企共建等多种方式在市外开展研发创新，借助外地高端人才优势，形成研发成果，在本市实现科技成果转化"⟩
theorem rule_b0b9e1d36b95_19 (e : Evidence) (cs : List Claim) :
    review check_b0b9e1d36b95_19 e cs = .matchesText ↔ applies check_b0b9e1d36b95_19 e cs :=
  matches_iff check_b0b9e1d36b95_19 e cs
example : tests check_b0b9e1d36b95_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第二十一条（节选）　鼓励高等院校、科研机构、企业、行业协会和其他组织开展长周期、跨学科的锂电产业基础研究，承担和参与国家、省、市重大科技项目。
政策表述与事项
-/
def check_b0b9e1d36b95_21 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构、企业、行业协会和其他组织开展长周期、跨学科的锂电产业基础研究，承担和参与国家、省、市重大科技项目"⟩
theorem rule_b0b9e1d36b95_21 (e : Evidence) (cs : List Claim) :
    review check_b0b9e1d36b95_21 e cs = .matchesText ↔ applies check_b0b9e1d36b95_21 e cs :=
  matches_iff check_b0b9e1d36b95_21 e cs
example : tests check_b0b9e1d36b95_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第三十一条（节选）　支持锂电企业建设新能源发电项目，推动绿色电力交易等政策实施，推进电力需求侧管理，降低锂电企业用能成本。
政策表述与事项
-/
def check_b0b9e1d36b95_31 : Rule := ⟨"", [.support], .none, "锂电企业建设新能源发电项目，推动绿色电力交易等政策实施，推进电力需求侧管理，降低锂电企业用能成本"⟩
theorem rule_b0b9e1d36b95_31 (e : Evidence) (cs : List Claim) :
    review check_b0b9e1d36b95_31 e cs = .matchesText ↔ applies check_b0b9e1d36b95_31 e cs :=
  matches_iff check_b0b9e1d36b95_31 e cs
example : tests check_b0b9e1d36b95_31 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
