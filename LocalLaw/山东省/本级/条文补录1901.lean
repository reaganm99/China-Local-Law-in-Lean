import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第四十三条（节选）　鼓励自贸试验区与境内外沿海港口合作，建立跨区域港口、港航合作机制，增强陆海联运中转、分拨、配送等服务功能。
政策表述与事项
-/
def check_4568229a5cfb_43 : Rule := ⟨"", [.encourage], .none, "自贸试验区与境内外沿海港口合作，建立跨区域港口、港航合作机制，增强陆海联运中转、分拨、配送等服务功能"⟩
theorem rule_4568229a5cfb_43 (e : Evidence) (cs : List Claim) :
    review check_4568229a5cfb_43 e cs = .matchesText ↔ applies check_4568229a5cfb_43 e cs :=
  matches_iff check_4568229a5cfb_43 e cs
example : tests check_4568229a5cfb_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第五十四条（节选）　鼓励自贸试验区内企业申请国际通行的环境和能源管理体系标准认证，采用先进生产工艺和技术，节约能源，减少污染物和温室气体排放。
政策表述与事项
-/
def check_4568229a5cfb_54 : Rule := ⟨"", [.encourage], .none, "自贸试验区内企业申请国际通行的环境和能源管理体系标准认证，采用先进生产工艺和技术，节约能源，减少污染物和温室气体排放"⟩
theorem rule_4568229a5cfb_54 (e : Evidence) (cs : List Claim) :
    review check_4568229a5cfb_54 e cs = .matchesText ↔ applies check_4568229a5cfb_54 e cs :=
  matches_iff check_4568229a5cfb_54 e cs
example : tests check_4568229a5cfb_54 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第五十七条（节选）　支持仲裁机构借鉴国际商事仲裁惯例，完善仲裁规则，提高自贸试验区内商事纠纷仲裁的国际化程度。
政策表述与事项
-/
def check_4568229a5cfb_57 : Rule := ⟨"", [.support], .none, "仲裁机构借鉴国际商事仲裁惯例，完善仲裁规则，提高自贸试验区内商事纠纷仲裁的国际化程度"⟩
theorem rule_4568229a5cfb_57 (e : Evidence) (cs : List Claim) :
    review check_4568229a5cfb_57 e cs = .matchesText ↔ applies check_4568229a5cfb_57 e cs :=
  matches_iff check_4568229a5cfb_57 e cs
example : tests check_4568229a5cfb_57 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe289282922
原文节选
第五条（节选）　鼓励企业、高等学校、科研机构等开展专利申请前价值和市场前景评估，提升专利申请质量。
政策表述与事项
-/
def check_e0c05f06098e_5 : Rule := ⟨"", [.encourage], .none, "企业、高等学校、科研机构等开展专利申请前价值和市场前景评估，提升专利申请质量"⟩
theorem rule_e0c05f06098e_5 (e : Evidence) (cs : List Claim) :
    review check_e0c05f06098e_5 e cs = .matchesText ↔ applies check_e0c05f06098e_5 e cs :=
  matches_iff check_e0c05f06098e_5 e cs
example : tests check_e0c05f06098e_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe289282922
原文节选
第十三条（节选）　鼓励和支持高等学校、科研机构与企业加强交流合作，联合开展专利技术创新和转移转化；
政策表述与事项
-/
def check_e0c05f06098e_13 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、科研机构与企业加强交流合作，联合开展专利技术创新和转移转化"⟩
theorem rule_e0c05f06098e_13 (e : Evidence) (cs : List Claim) :
    review check_e0c05f06098e_13 e cs = .matchesText ↔ applies check_e0c05f06098e_13 e cs :=
  matches_iff check_e0c05f06098e_13 e cs
example : tests check_e0c05f06098e_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第七条（节选）　鼓励、支持各类人力资源服务机构和社会组织，为人才提供个性化和多样化服务。
政策表述与事项
-/
def check_1322f8e03c76_7 : Rule := ⟨"", [.encourage, .support], .none, "各类人力资源服务机构和社会组织，为人才提供个性化和多样化服务"⟩
theorem rule_1322f8e03c76_7 (e : Evidence) (cs : List Claim) :
    review check_1322f8e03c76_7 e cs = .matchesText ↔ applies check_1322f8e03c76_7 e cs :=
  matches_iff check_1322f8e03c76_7 e cs
example : tests check_1322f8e03c76_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第十七条（节选）　鼓励、支持社会力量通过建设创新创业服务平台、举办创新创业大赛、提供创新创业服务等方式，吸引优秀项目和科技成果到本省落地转化。
政策表述与事项
-/
def check_1322f8e03c76_17 : Rule := ⟨"", [.encourage, .support], .none, "社会力量通过建设创新创业服务平台、举办创新创业大赛、提供创新创业服务等方式，吸引优秀项目和科技成果到本省落地转化"⟩
theorem rule_1322f8e03c76_17 (e : Evidence) (cs : List Claim) :
    review check_1322f8e03c76_17 e cs = .matchesText ↔ applies check_1322f8e03c76_17 e cs :=
  matches_iff check_1322f8e03c76_17 e cs
example : tests check_1322f8e03c76_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第三十四条（节选）　鼓励、支持人力资源服务机构以及其他的第三方机构、个人，与用人单位合作引进人才或者提供引进人才承包服务；
政策表述与事项
-/
def check_1322f8e03c76_34 : Rule := ⟨"", [.encourage, .support], .none, "人力资源服务机构以及其他的第三方机构、个人，与用人单位合作引进人才或者提供引进人才承包服务"⟩
theorem rule_1322f8e03c76_34 (e : Evidence) (cs : List Claim) :
    review check_1322f8e03c76_34 e cs = .matchesText ↔ applies check_1322f8e03c76_34 e cs :=
  matches_iff check_1322f8e03c76_34 e cs
example : tests check_1322f8e03c76_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第四十三条（节选）　鼓励、支持用人单位通过股权、期权、分红等激励方式，激发人才创新创业活力。
政策表述与事项
-/
def check_1322f8e03c76_43 : Rule := ⟨"", [.encourage, .support], .none, "用人单位通过股权、期权、分红等激励方式，激发人才创新创业活力"⟩
theorem rule_1322f8e03c76_43 (e : Evidence) (cs : List Claim) :
    review check_1322f8e03c76_43 e cs = .matchesText ↔ applies check_1322f8e03c76_43 e cs :=
  matches_iff check_1322f8e03c76_43 e cs
example : tests check_1322f8e03c76_43 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第四十九条（节选）　鼓励通过退休返聘、购买劳务服务等方式，为其在决策咨询、科技创新、科学普及、推动科技为民服务等方面继续发挥作用创造条件。
政策表述与方式
-/
def check_1322f8e03c76_49 : Rule := ⟨"", [.encourage], .method "通过退休返聘、购买劳务服务等方式", "为其在决策咨询、科技创新、科学普及、推动科技为民服务等方面继续发挥作用创造条件"⟩
theorem rule_1322f8e03c76_49 (e : Evidence) (cs : List Claim) :
    review check_1322f8e03c76_49 e cs = .matchesText ↔ applies check_1322f8e03c76_49 e cs :=
  matches_iff check_1322f8e03c76_49 e cs
example : tests check_1322f8e03c76_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省企业技术改造条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af07a6de2
原文节选
第三十条（节选）　鼓励和支持行业协会、中介机构和其他社会组织发挥专业优势，建立并完善知识产权、人力资源培训、管理咨询、融资担保等公共服务平台，为企业技术改造提供服务。
政策表述与事项
-/
def check_c5d6378a7c8d_30 : Rule := ⟨"", [.encourage, .support], .none, "行业协会、中介机构和其他社会组织发挥专业优势，建立并完善知识产权、人力资源培训、管理咨询、融资担保等公共服务平台，为企业技术改造提供服务"⟩
theorem rule_c5d6378a7c8d_30 (e : Evidence) (cs : List Claim) :
    review check_c5d6378a7c8d_30 e cs = .matchesText ↔ applies check_c5d6378a7c8d_30 e cs :=
  matches_iff check_c5d6378a7c8d_30 e cs
example : tests check_c5d6378a7c8d_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省企业技术改造条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af07a6de2
原文节选
第三十一条（节选）　支持企业通过发行股票、私募股权、融资租赁、资产证券化等方式募集资金，实施企业技术改造。
政策表述与事项
-/
def check_c5d6378a7c8d_31 : Rule := ⟨"", [.support], .none, "企业通过发行股票、私募股权、融资租赁、资产证券化等方式募集资金，实施企业技术改造"⟩
theorem rule_c5d6378a7c8d_31 (e : Evidence) (cs : List Claim) :
    review check_c5d6378a7c8d_31 e cs = .matchesText ↔ applies check_c5d6378a7c8d_31 e cs :=
  matches_iff check_c5d6378a7c8d_31 e cs
example : tests check_c5d6378a7c8d_31 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省企业技术改造条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af07a6de2
原文节选
第三十二条（节选）　鼓励和支持企业完善经营管理人才引进和使用机制，建立更加开放灵活的人才培养、培训制度，改善企业科技人员和技能型人才待遇，激励职工开展技术创新和技术改进。
政策表述与事项
-/
def check_c5d6378a7c8d_32 : Rule := ⟨"", [.encourage, .support], .none, "企业完善经营管理人才引进和使用机制，建立更加开放灵活的人才培养、培训制度，改善企业科技人员和技能型人才待遇，激励职工开展技术创新和技术改进"⟩
theorem rule_c5d6378a7c8d_32 (e : Evidence) (cs : List Claim) :
    review check_c5d6378a7c8d_32 e cs = .matchesText ↔ applies check_c5d6378a7c8d_32 e cs :=
  matches_iff check_c5d6378a7c8d_32 e cs
example : tests check_c5d6378a7c8d_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第三十三条（节选）　鼓励体育事业组织发挥场馆、项目、技术的优势，开展体育经营活动。
政策表述与事项
-/
def check_3c17d88d1e05_33 : Rule := ⟨"", [.encourage], .none, "体育事业组织发挥场馆、项目、技术的优势，开展体育经营活动"⟩
theorem rule_3c17d88d1e05_33 (e : Evidence) (cs : List Claim) :
    review check_3c17d88d1e05_33 e cs = .matchesText ↔ applies check_3c17d88d1e05_33 e cs :=
  matches_iff check_3c17d88d1e05_33 e cs
example : tests check_3c17d88d1e05_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc5d94812728
原文节选
第十三条（节选）　鼓励企业实施关键工序自动化、关键岗位机器人替代、生产过程智能优化控制、供应链管理智能化等改造升级，推动制造业产业模式和企业形态变革。
政策表述与事项
-/
def check_a2d56ebfc1c5_13 : Rule := ⟨"", [.encourage], .none, "企业实施关键工序自动化、关键岗位机器人替代、生产过程智能优化控制、供应链管理智能化等改造升级，推动制造业产业模式和企业形态变革"⟩
theorem rule_a2d56ebfc1c5_13 (e : Evidence) (cs : List Claim) :
    review check_a2d56ebfc1c5_13 e cs = .matchesText ↔ applies check_a2d56ebfc1c5_13 e cs :=
  matches_iff check_a2d56ebfc1c5_13 e cs
example : tests check_a2d56ebfc1c5_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第十七条（节选）　鼓励和支持公民、法人和其他组织通过兴办实体、资助项目、赞助活动、提供设施、捐赠产品等方式，为全民健身提供产品和服务。
政策表述与事项
-/
def check_e295a5e49ce0_17 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过兴办实体、资助项目、赞助活动、提供设施、捐赠产品等方式，为全民健身提供产品和服务"⟩
theorem rule_e295a5e49ce0_17 (e : Evidence) (cs : List Claim) :
    review check_e295a5e49ce0_17 e cs = .matchesText ↔ applies check_e295a5e49ce0_17 e cs :=
  matches_iff check_e295a5e49ce0_17 e cs
example : tests check_e295a5e49ce0_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第二十六条（节选）　鼓励保险机构创新保险产品和服务方式，拓展体育公共服务、学校体育、社区体育、运动伤害等方面的险种业务。
政策表述与事项
-/
def check_e295a5e49ce0_26 : Rule := ⟨"", [.encourage], .none, "保险机构创新保险产品和服务方式，拓展体育公共服务、学校体育、社区体育、运动伤害等方面的险种业务"⟩
theorem rule_e295a5e49ce0_26 (e : Evidence) (cs : List Claim) :
    review check_e295a5e49ce0_26 e cs = .matchesText ↔ applies check_e295a5e49ce0_26 e cs :=
  matches_iff check_e295a5e49ce0_26 e cs
example : tests check_e295a5e49ce0_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第七条（节选）　鼓励新闻媒体开设老年频道或者专题、专栏等，传播适合老年人的健身、康养、维权等知识，丰富老年人的精神文化生活。
政策表述与事项
-/
def check_04240c5e77a3_7 : Rule := ⟨"", [.encourage], .none, "新闻媒体开设老年频道或者专题、专栏等，传播适合老年人的健身、康养、维权等知识，丰富老年人的精神文化生活"⟩
theorem rule_04240c5e77a3_7 (e : Evidence) (cs : List Claim) :
    review check_04240c5e77a3_7 e cs = .matchesText ↔ applies check_04240c5e77a3_7 e cs :=
  matches_iff check_04240c5e77a3_7 e cs
example : tests check_04240c5e77a3_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第二十九条（节选）　鼓励、支持发展邻里互助、亲友相助、志愿服务等互助养老服务模式，提倡健康老年人帮助高龄、失能、独居、空巢、留守、重病、计划生育特殊家庭等老年人。
政策表述与事项
-/
def check_04240c5e77a3_29 : Rule := ⟨"", [.encourage, .support], .none, "发展邻里互助、亲友相助、志愿服务等互助养老服务模式，提倡健康老年人帮助高龄、失能、独居、空巢、留守、重病、计划生育特殊家庭等老年人"⟩
theorem rule_04240c5e77a3_29 (e : Evidence) (cs : List Claim) :
    review check_04240c5e77a3_29 e cs = .matchesText ↔ applies check_04240c5e77a3_29 e cs :=
  matches_iff check_04240c5e77a3_29 e cs
example : tests check_04240c5e77a3_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第五十四条（节选）　鼓励、支持养老服务组织拓展融资渠道，通过设立基金、发行债券等方式筹集资金。
政策表述与事项
-/
def check_04240c5e77a3_54 : Rule := ⟨"", [.encourage, .support], .none, "养老服务组织拓展融资渠道，通过设立基金、发行债券等方式筹集资金"⟩
theorem rule_04240c5e77a3_54 (e : Evidence) (cs : List Claim) :
    review check_04240c5e77a3_54 e cs = .matchesText ↔ applies check_04240c5e77a3_54 e cs :=
  matches_iff check_04240c5e77a3_54 e cs
example : tests check_04240c5e77a3_54 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第八条（节选）　鼓励、支持有关企事业单位、社会团体和科技人员到农村从事农业技术推广工作，实行有偿服务，保护其合法收入。
政策表述与事项
-/
def check_207bebde888f_8 : Rule := ⟨"", [.encourage, .support], .none, "有关企事业单位、社会团体和科技人员到农村从事农业技术推广工作，实行有偿服务，保护其合法收入"⟩
theorem rule_207bebde888f_8 (e : Evidence) (cs : List Claim) :
    review check_207bebde888f_8 e cs = .matchesText ↔ applies check_207bebde888f_8 e cs :=
  matches_iff check_207bebde888f_8 e cs
example : tests check_207bebde888f_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第十八条（节选）　鼓励和支持因地制宜开展盐碱地农业技术研究、开发和应用，推动盐碱地综合利用，引进培育适宜盐碱地生长的品种，提高盐碱地农产品质量。
政策表述与事项
-/
def check_f1aa2e44d4e4_18 : Rule := ⟨"", [.encourage, .support], .none, "因地制宜开展盐碱地农业技术研究、开发和应用，推动盐碱地综合利用，引进培育适宜盐碱地生长的品种，提高盐碱地农产品质量"⟩
theorem rule_f1aa2e44d4e4_18 (e : Evidence) (cs : List Claim) :
    review check_f1aa2e44d4e4_18 e cs = .matchesText ↔ applies check_f1aa2e44d4e4_18 e cs :=
  matches_iff check_f1aa2e44d4e4_18 e cs
example : tests check_f1aa2e44d4e4_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第十七条（节选）　鼓励在农村公路建设中应用新技术、新材料、新工艺、新设备，保证农村公路工程质量。
政策表述与事项
-/
def check_c8ff79c0c7bf_17 : Rule := ⟨"", [.encourage], .none, "在农村公路建设中应用新技术、新材料、新工艺、新设备，保证农村公路工程质量"⟩
theorem rule_c8ff79c0c7bf_17 (e : Evidence) (cs : List Claim) :
    review check_c8ff79c0c7bf_17 e cs = .matchesText ↔ applies check_c8ff79c0c7bf_17 e cs :=
  matches_iff check_c8ff79c0c7bf_17 e cs
example : tests check_c8ff79c0c7bf_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423def9b76f91
原文节选
第四条（节选）　鼓励各种所有制经济主体参与农村可再生能源的开发利用，依法保护农村可再生能源开发利用者的合法权益。
政策表述与事项
-/
def check_32692cda7987_4 : Rule := ⟨"", [.encourage], .none, "各种所有制经济主体参与农村可再生能源的开发利用，依法保护农村可再生能源开发利用者的合法权益"⟩
theorem rule_32692cda7987_4 (e : Evidence) (cs : List Claim) :
    review check_32692cda7987_4 e cs = .matchesText ↔ applies check_32692cda7987_4 e cs :=
  matches_iff check_32692cda7987_4 e cs
example : tests check_32692cda7987_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423def9b76f91
原文节选
第九条（节选）　鼓励科技人员通过技术转让、技术承包和技术入股等形式，加快农村可再生能源成果的转化。
政策表述与事项
-/
def check_32692cda7987_9 : Rule := ⟨"", [.encourage], .none, "科技人员通过技术转让、技术承包和技术入股等形式，加快农村可再生能源成果的转化"⟩
theorem rule_32692cda7987_9 (e : Evidence) (cs : List Claim) :
    review check_32692cda7987_9 e cs = .matchesText ↔ applies check_32692cda7987_9 e cs :=
  matches_iff check_32692cda7987_9 e cs
example : tests check_32692cda7987_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423def9b76f91
原文节选
第十七条（节选）　支持大中型畜禽养殖企业和标准化养殖区采用环保能源技术，利用畜禽养殖废弃物生产沼气；
政策表述与事项
-/
def check_32692cda7987_17 : Rule := ⟨"", [.support], .none, "大中型畜禽养殖企业和标准化养殖区采用环保能源技术，利用畜禽养殖废弃物生产沼气"⟩
theorem rule_32692cda7987_17 (e : Evidence) (cs : List Claim) :
    review check_32692cda7987_17 e cs = .matchesText ↔ applies check_32692cda7987_17 e cs :=
  matches_iff check_32692cda7987_17 e cs
example : tests check_32692cda7987_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423def9b76f91
原文节选
第二十一条（节选）　鼓励单位和个人在条件适宜的地区，推广风能、水能、地热能、海洋能等可再生能源利用技术。
政策表述与事项
-/
def check_32692cda7987_21 : Rule := ⟨"", [.encourage], .none, "单位和个人在条件适宜的地区，推广风能、水能、地热能、海洋能等可再生能源利用技术"⟩
theorem rule_32692cda7987_21 (e : Evidence) (cs : List Claim) :
    review check_32692cda7987_21 e cs = .matchesText ↔ applies check_32692cda7987_21 e cs :=
  matches_iff check_32692cda7987_21 e cs
example : tests check_32692cda7987_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第十四条（节选）　鼓励农民专业合作社开展多领域、多方式的联合与合作，实现生产、加工、销售一体化综合发展，扩大生产、经营和服务规模，提高市场竞争力。
政策表述与事项
-/
def check_902dd3cdc014_14 : Rule := ⟨"", [.encourage], .none, "农民专业合作社开展多领域、多方式的联合与合作，实现生产、加工、销售一体化综合发展，扩大生产、经营和服务规模，提高市场竞争力"⟩
theorem rule_902dd3cdc014_14 (e : Evidence) (cs : List Claim) :
    review check_902dd3cdc014_14 e cs = .matchesText ↔ applies check_902dd3cdc014_14 e cs :=
  matches_iff check_902dd3cdc014_14 e cs
example : tests check_902dd3cdc014_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第四十一条（节选）　鼓励和支持农民专业合作社在尊重农民意愿和保护农民合法权益的前提下，依法取得农民流转的土地经营权并发展适度规模经营，增加土地经营权收益。
政策表述与事项
-/
def check_902dd3cdc014_41 : Rule := ⟨"", [.encourage, .support], .none, "农民专业合作社在尊重农民意愿和保护农民合法权益的前提下，依法取得农民流转的土地经营权并发展适度规模经营，增加土地经营权收益"⟩
theorem rule_902dd3cdc014_41 (e : Evidence) (cs : List Claim) :
    review check_902dd3cdc014_41 e cs = .matchesText ↔ applies check_902dd3cdc014_41 e cs :=
  matches_iff check_902dd3cdc014_41 e cs
example : tests check_902dd3cdc014_41 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第四十五条（节选）　鼓励和支持保险机构开发具有针对性的保险产品，在产品生产、加工、储藏、运输、销售和农业机械作业等环节为农民专业合作社提供保险服务，增强农民专业合作社抵御风险的能力。
政策表述与事项
-/
def check_902dd3cdc014_45 : Rule := ⟨"", [.encourage, .support], .none, "保险机构开发具有针对性的保险产品，在产品生产、加工、储藏、运输、销售和农业机械作业等环节为农民专业合作社提供保险服务，增强农民专业合作社抵御风险的能力"⟩
theorem rule_902dd3cdc014_45 (e : Evidence) (cs : List Claim) :
    review check_902dd3cdc014_45 e cs = .matchesText ↔ applies check_902dd3cdc014_45 e cs :=
  matches_iff check_902dd3cdc014_45 e cs
example : tests check_902dd3cdc014_45 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第七条（节选）　鼓励企业、事业单位、社会团体和个人通过捐赠、投资、提供技术服务等方式，参与历史文化名城、名镇、名村的保护工作。
政策表述与事项
-/
def check_0e7762a63ea7_7 : Rule := ⟨"", [.encourage], .none, "企业、事业单位、社会团体和个人通过捐赠、投资、提供技术服务等方式，参与历史文化名城、名镇、名村的保护工作"⟩
theorem rule_0e7762a63ea7_7 (e : Evidence) (cs : List Claim) :
    review check_0e7762a63ea7_7 e cs = .matchesText ↔ applies check_0e7762a63ea7_7 e cs :=
  matches_iff check_0e7762a63ea7_7 e cs
example : tests check_0e7762a63ea7_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第三十四条（节选）　鼓励和支持对历史文化名城、名镇、名村和历史文化街区的历史文化资源进行合理利用，推动文化旅游、乡村旅游、传统手工业和相关文化产业发展。
政策表述与事项
-/
def check_0e7762a63ea7_34 : Rule := ⟨"", [.encourage, .support], .none, "对历史文化名城、名镇、名村和历史文化街区的历史文化资源进行合理利用，推动文化旅游、乡村旅游、传统手工业和相关文化产业发展"⟩
theorem rule_0e7762a63ea7_34 (e : Evidence) (cs : List Claim) :
    review check_0e7762a63ea7_34 e cs = .matchesText ↔ applies check_0e7762a63ea7_34 e cs :=
  matches_iff check_0e7762a63ea7_34 e cs
example : tests check_0e7762a63ea7_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第三十六条（节选）　鼓励和支持公民、法人和其他组织在历史文化名城、名镇、名村和历史文化街区保护范围内依照有关规定设立展示、传习场所，宣传、展示和传习非物质文化遗产代表性项目。
政策表述与事项
-/
def check_0e7762a63ea7_36 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织在历史文化名城、名镇、名村和历史文化街区保护范围内依照有关规定设立展示、传习场所，宣传、展示和传习非物质文化遗产代表性项目"⟩
theorem rule_0e7762a63ea7_36 (e : Evidence) (cs : List Claim) :
    review check_0e7762a63ea7_36 e cs = .matchesText ↔ applies check_0e7762a63ea7_36 e cs :=
  matches_iff check_0e7762a63ea7_36 e cs
example : tests check_0e7762a63ea7_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第九条（节选）　鼓励、支持有条件的单位和个人发挥自身优势，参与反家庭暴力工作，开展反家庭暴力宣传教育、心理咨询、心理辅导、志愿服务、理论研究等相关工作。
政策表述与资格
-/
def check_056e36bc6b07_9 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "单位和个人发挥自身优势，参与反家庭暴力工作，开展反家庭暴力宣传教育、心理咨询、心理辅导、志愿服务、理论研究等相关工作"⟩
theorem rule_056e36bc6b07_9 (e : Evidence) (cs : List Claim) :
    review check_056e36bc6b07_9 e cs = .matchesText ↔ applies check_056e36bc6b07_9 e cs :=
  matches_iff check_056e36bc6b07_9 e cs
example : tests check_056e36bc6b07_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第八条（节选）　鼓励、支持台湾同胞参与本省经济高质量发展、新旧动能转换重大工程、乡村振兴战略和海洋强省建设，在新一代信息技术、高端装备、新能源新材料、现代海洋、医养健康、高端化工、现代高效农业、文化创意、精品旅游和现代金融服务等产业领域投资创业，并按照国家和本省有关规定给予优惠和便利。
政策表述与事项
-/
def check_78a160f67446_8 : Rule := ⟨"", [.encourage, .support], .none, "台湾同胞参与本省经济高质量发展、新旧动能转换重大工程、乡村振兴战略和海洋强省建设，在新一代信息技术、高端装备、新能源新材料、现代海洋、医养健康、高端化工、现代高效农业、文化创意、精品旅游和现代金融服务等产业领域投资创业，并按照国家和本省有关规定给予优惠和便利"⟩
theorem rule_78a160f67446_8 (e : Evidence) (cs : List Claim) :
    review check_78a160f67446_8 e cs = .matchesText ↔ applies check_78a160f67446_8 e cs :=
  matches_iff check_78a160f67446_8 e cs
example : tests check_78a160f67446_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第十二条（节选）　鼓励台湾地区高层次人才及其团队以技术、成果、项目到本省投资创业，并申请参与国家和省高层次人才引进培育计划。
政策表述与事项
-/
def check_78a160f67446_12 : Rule := ⟨"", [.encourage], .none, "台湾地区高层次人才及其团队以技术、成果、项目到本省投资创业，并申请参与国家和省高层次人才引进培育计划"⟩
theorem rule_78a160f67446_12 (e : Evidence) (cs : List Claim) :
    review check_78a160f67446_12 e cs = .matchesText ↔ applies check_78a160f67446_12 e cs :=
  matches_iff check_78a160f67446_12 e cs
example : tests check_78a160f67446_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第四十条（节选）　鼓励有条件的危险废物产生、经营单位使用视频监控、电子标签等集成智能监控手段，实现对危险废物全过程跟踪管理，并与有关部门进行信息互通共享。
政策表述与资格
-/
def check_0655d78b77ae_40 : Rule := ⟨"", [.encourage], .qualification "有条件的", "危险废物产生、经营单位使用视频监控、电子标签等集成智能监控手段，实现对危险废物全过程跟踪管理，并与有关部门进行信息互通共享"⟩
theorem rule_0655d78b77ae_40 (e : Evidence) (cs : List Claim) :
    review check_0655d78b77ae_40 e cs = .matchesText ↔ applies check_0655d78b77ae_40 e cs :=
  matches_iff check_0655d78b77ae_40 e cs
example : tests check_0655d78b77ae_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第八条（节选）　鼓励开展城乡规划科学技术研究，推广和应用先进技术，健全城乡规划管理信息系统，推进城乡规划规范化、信息化，提高城乡规划的科技水平和管理效能。
政策表述与事项
-/
def check_7633544400d9_8 : Rule := ⟨"", [.encourage], .none, "开展城乡规划科学技术研究，推广和应用先进技术，健全城乡规划管理信息系统，推进城乡规划规范化、信息化，提高城乡规划的科技水平和管理效能"⟩
theorem rule_7633544400d9_8 (e : Evidence) (cs : List Claim) :
    review check_7633544400d9_8 e cs = .matchesText ↔ applies check_7633544400d9_8 e cs :=
  matches_iff check_7633544400d9_8 e cs
example : tests check_7633544400d9_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第三十一条（节选）　鼓励利用互联网和其他新技术，通过在线咨询、在线协商、在线调解等方式，实现纠纷网上化解。
政策表述与事项
-/
def check_9c7edd3960be_31 : Rule := ⟨"", [.encourage], .none, "利用互联网和其他新技术，通过在线咨询、在线协商、在线调解等方式，实现纠纷网上化解"⟩
theorem rule_9c7edd3960be_31 (e : Evidence) (cs : List Claim) :
    review check_9c7edd3960be_31 e cs = .matchesText ↔ applies check_9c7edd3960be_31 e cs :=
  matches_iff check_9c7edd3960be_31 e cs
example : tests check_9c7edd3960be_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第六十四条（节选）　鼓励和支持社会力量多渠道筹集资金，为生活困难的妇女提供救助帮扶。
政策表述与事项
-/
def check_4a21d4f72ac0_64 : Rule := ⟨"", [.encourage, .support], .none, "社会力量多渠道筹集资金，为生活困难的妇女提供救助帮扶"⟩
theorem rule_4a21d4f72ac0_64 (e : Evidence) (cs : List Claim) :
    review check_4a21d4f72ac0_64 e cs = .matchesText ↔ applies check_4a21d4f72ac0_64 e cs :=
  matches_iff check_4a21d4f72ac0_64 e cs
example : tests check_4a21d4f72ac0_64 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第二十九条（节选）　鼓励中小学校、幼儿园与社区、学生父母或者其他监护人合作，建立学校安全志愿者队伍，在上下学时段维护学校以及校门口秩序。
政策表述与事项
-/
def check_a9a199b748f7_29 : Rule := ⟨"", [.encourage], .none, "中小学校、幼儿园与社区、学生父母或者其他监护人合作，建立学校安全志愿者队伍，在上下学时段维护学校以及校门口秩序"⟩
theorem rule_a9a199b748f7_29 (e : Evidence) (cs : List Claim) :
    review check_a9a199b748f7_29 e cs = .matchesText ↔ applies check_a9a199b748f7_29 e cs :=
  matches_iff check_a9a199b748f7_29 e cs
example : tests check_a9a199b748f7_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第十二条（节选）　鼓励残疾人自尊、自信、自强、自立，积极融入社会，为经济发展和社会建设贡献力量。
政策表述与事项
-/
def check_e6aa27b1e2a6_12 : Rule := ⟨"", [.encourage], .none, "残疾人自尊、自信、自强、自立，积极融入社会，为经济发展和社会建设贡献力量"⟩
theorem rule_e6aa27b1e2a6_12 (e : Evidence) (cs : List Claim) :
    review check_e6aa27b1e2a6_12 e cs = .matchesText ↔ applies check_e6aa27b1e2a6_12 e cs :=
  matches_iff check_e6aa27b1e2a6_12 e cs
example : tests check_e6aa27b1e2a6_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第三十五条（节选）　鼓励高等学校、科研机构等开展家庭教育理论和实践研究，推进家庭教育专家队伍建设。
政策表述与事项
-/
def check_472da91e071c_35 : Rule := ⟨"", [.encourage], .none, "高等学校、科研机构等开展家庭教育理论和实践研究，推进家庭教育专家队伍建设"⟩
theorem rule_472da91e071c_35 (e : Evidence) (cs : List Claim) :
    review check_472da91e071c_35 e cs = .matchesText ↔ applies check_472da91e071c_35 e cs :=
  matches_iff check_472da91e071c_35 e cs
example : tests check_472da91e071c_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第四十八条（节选）　支持和引导社会工作专业服务机构、公益慈善类社会组织、志愿服务组织为留守未成年人、困境未成年人和涉案未成年人提供心理疏导、行为矫治、社会融入和家庭关系调适等专业服务，促进其心理、人格健康发展。
政策表述与事项
-/
def check_472da91e071c_48 : Rule := ⟨"", [.support, .guide], .none, "社会工作专业服务机构、公益慈善类社会组织、志愿服务组织为留守未成年人、困境未成年人和涉案未成年人提供心理疏导、行为矫治、社会融入和家庭关系调适等专业服务，促进其心理、人格健康发展"⟩
theorem rule_472da91e071c_48 (e : Evidence) (cs : List Claim) :
    review check_472da91e071c_48 e cs = .matchesText ↔ applies check_472da91e071c_48 e cs :=
  matches_iff check_472da91e071c_48 e cs
example : tests check_472da91e071c_48 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第四十条（节选）　鼓励劳动者通过灵活形式实现就业，依法维护灵活就业人员的合法权益。
政策表述与事项
-/
def check_b44000a27e24_40 : Rule := ⟨"", [.encourage], .none, "劳动者通过灵活形式实现就业，依法维护灵活就业人员的合法权益"⟩
theorem rule_b44000a27e24_40 (e : Evidence) (cs : List Claim) :
    review check_b44000a27e24_40 e cs = .matchesText ↔ applies check_b44000a27e24_40 e cs :=
  matches_iff check_b44000a27e24_40 e cs
example : tests check_b44000a27e24_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第八条（节选）　鼓励和支持建设工程抗震设防科学研究和技术开发，推广应用抗震设防新技术、新工艺和新材料。
政策表述与事项
-/
def check_6d8e39b17234_8 : Rule := ⟨"", [.encourage, .support], .none, "建设工程抗震设防科学研究和技术开发，推广应用抗震设防新技术、新工艺和新材料"⟩
theorem rule_6d8e39b17234_8 (e : Evidence) (cs : List Claim) :
    review check_6d8e39b17234_8 e cs = .matchesText ↔ applies check_6d8e39b17234_8 e cs :=
  matches_iff check_6d8e39b17234_8 e cs
example : tests check_6d8e39b17234_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512e163a062b8
原文节选
第十条（节选）　支持县级以上人民代表大会及其常务委员会在开发区依法开展相关工作，充分发挥人民代表大会及其常务委员会的职能作用。
政策表述与事项
-/
def check_18d6218f977b_10 : Rule := ⟨"", [.support], .none, "县级以上人民代表大会及其常务委员会在开发区依法开展相关工作，充分发挥人民代表大会及其常务委员会的职能作用"⟩
theorem rule_18d6218f977b_10 (e : Evidence) (cs : List Claim) :
    review check_18d6218f977b_10 e cs = .matchesText ↔ applies check_18d6218f977b_10 e cs :=
  matches_iff check_18d6218f977b_10 e cs
example : tests check_18d6218f977b_10 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512e163a062b8
原文节选
第十一条（节选）　支持开发区健全能进能出、能上能下的选人用人机制，建立专业化的管理团队，依法创新薪酬制度。
政策表述与事项
-/
def check_18d6218f977b_11 : Rule := ⟨"", [.support], .none, "开发区健全能进能出、能上能下的选人用人机制，建立专业化的管理团队，依法创新薪酬制度"⟩
theorem rule_18d6218f977b_11 (e : Evidence) (cs : List Claim) :
    review check_18d6218f977b_11 e cs = .matchesText ↔ applies check_18d6218f977b_11 e cs :=
  matches_iff check_18d6218f977b_11 e cs
example : tests check_18d6218f977b_11 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512e163a062b8
原文节选
第十八条（节选）　鼓励开发区与其他区域或者企业采取合作共建、委托管理等方式，建设跨区域合作产业园区或者产业合作联盟，拓展发展空间。
政策表述与事项
-/
def check_18d6218f977b_18 : Rule := ⟨"", [.encourage], .none, "开发区与其他区域或者企业采取合作共建、委托管理等方式，建设跨区域合作产业园区或者产业合作联盟，拓展发展空间"⟩
theorem rule_18d6218f977b_18 (e : Evidence) (cs : List Claim) :
    review check_18d6218f977b_18 e cs = .matchesText ↔ applies check_18d6218f977b_18 e cs :=
  matches_iff check_18d6218f977b_18 e cs
example : tests check_18d6218f977b_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512e163a062b8
原文节选
第二十条（节选）　鼓励开发区培育和引进具有核心竞争力的龙头企业，吸引上下游企业集聚，构建产业集群、要素集约、技术集成、服务集中的产业生态体系。
政策表述与事项
-/
def check_18d6218f977b_20 : Rule := ⟨"", [.encourage], .none, "开发区培育和引进具有核心竞争力的龙头企业，吸引上下游企业集聚，构建产业集群、要素集约、技术集成、服务集中的产业生态体系"⟩
theorem rule_18d6218f977b_20 (e : Evidence) (cs : List Claim) :
    review check_18d6218f977b_20 e cs = .matchesText ↔ applies check_18d6218f977b_20 e cs :=
  matches_iff check_18d6218f977b_20 e cs
example : tests check_18d6218f977b_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512e163a062b8
原文节选
第二十一条（节选）　支持开发区发展科技服务、现代物流、信息服务、商务服务、现代金融等生产性服务业，为开发区的生产经营和创新创业活动提供优质服务，加快培育生产性服务业集群。
政策表述与事项
-/
def check_18d6218f977b_21 : Rule := ⟨"", [.support], .none, "开发区发展科技服务、现代物流、信息服务、商务服务、现代金融等生产性服务业，为开发区的生产经营和创新创业活动提供优质服务，加快培育生产性服务业集群"⟩
theorem rule_18d6218f977b_21 (e : Evidence) (cs : List Claim) :
    review check_18d6218f977b_21 e cs = .matchesText ↔ applies check_18d6218f977b_21 e cs :=
  matches_iff check_18d6218f977b_21 e cs
example : tests check_18d6218f977b_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第三十五条（节选）　鼓励电器电子产品生产者参与实行生产者责任延伸制度，对废弃电器电子产品进行回收和资源化利用。
政策表述与事项
-/
def check_9a5819594652_35 : Rule := ⟨"", [.encourage], .none, "电器电子产品生产者参与实行生产者责任延伸制度，对废弃电器电子产品进行回收和资源化利用"⟩
theorem rule_9a5819594652_35 (e : Evidence) (cs : List Claim) :
    review check_9a5819594652_35 e cs = .matchesText ↔ applies check_9a5819594652_35 e cs :=
  matches_iff check_9a5819594652_35 e cs
example : tests check_9a5819594652_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第三十条（节选）　鼓励和支持国家机关、企业事业单位、人民团体、基层群众性自治组织等积极参与志愿服务文化建设，成立志愿服务队伍，开展志愿服务活动，并做好志愿服务队伍的日常管理工作。
政策表述与事项
-/
def check_bc1e5508ad48_30 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企业事业单位、人民团体、基层群众性自治组织等积极参与志愿服务文化建设，成立志愿服务队伍，开展志愿服务活动，并做好志愿服务队伍的日常管理工作"⟩
theorem rule_bc1e5508ad48_30 (e : Evidence) (cs : List Claim) :
    review check_bc1e5508ad48_30 e cs = .matchesText ↔ applies check_bc1e5508ad48_30 e cs :=
  matches_iff check_bc1e5508ad48_30 e cs
example : tests check_bc1e5508ad48_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第三十七条（节选）　鼓励、支持慈善组织与社会工作服务机构、志愿服务组织以及社会工作者、志愿者加强协作，共同开展慈善服务。
政策表述与事项
-/
def check_5f75e283cdf8_37 : Rule := ⟨"", [.encourage, .support], .none, "慈善组织与社会工作服务机构、志愿服务组织以及社会工作者、志愿者加强协作，共同开展慈善服务"⟩
theorem rule_5f75e283cdf8_37 (e : Evidence) (cs : List Claim) :
    review check_5f75e283cdf8_37 e cs = .matchesText ↔ applies check_5f75e283cdf8_37 e cs :=
  matches_iff check_5f75e283cdf8_37 e cs
example : tests check_5f75e283cdf8_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第五十二条（节选）　鼓励金融机构进行慈善类金融产品创新，为慈善财产提供保值增值服务和保险保障，优化服务方式和流程，为慈善捐赠提供便捷服务。
政策表述与事项
-/
def check_5f75e283cdf8_52 : Rule := ⟨"", [.encourage], .none, "金融机构进行慈善类金融产品创新，为慈善财产提供保值增值服务和保险保障，优化服务方式和流程，为慈善捐赠提供便捷服务"⟩
theorem rule_5f75e283cdf8_52 (e : Evidence) (cs : List Claim) :
    review check_5f75e283cdf8_52 e cs = .matchesText ↔ applies check_5f75e283cdf8_52 e cs :=
  matches_iff check_5f75e283cdf8_52 e cs
example : tests check_5f75e283cdf8_52 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第五十四条（节选）　鼓励、支持慈善文化平台建设，扶持弘扬慈善文化的文学艺术创作和活动，加强慈善文化传承、研究和创新，打造具有山东特色的慈善文化品牌。
政策表述与事项
-/
def check_5f75e283cdf8_54 : Rule := ⟨"", [.encourage, .support], .none, "慈善文化平台建设，扶持弘扬慈善文化的文学艺术创作和活动，加强慈善文化传承、研究和创新，打造具有山东特色的慈善文化品牌"⟩
theorem rule_5f75e283cdf8_54 (e : Evidence) (cs : List Claim) :
    review check_5f75e283cdf8_54 e cs = .matchesText ↔ applies check_5f75e283cdf8_54 e cs :=
  matches_iff check_5f75e283cdf8_54 e cs
example : tests check_5f75e283cdf8_54 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第十一条（节选）　鼓励通过技术产权交易机构，依法开展技术成果入股、转让、拍卖和科技型企业产权转让、增资扩股以及含有技术参与的并购业务，促进技术成果与资本的结合。
政策表述与事项
-/
def check_65ecae6791f3_11 : Rule := ⟨"", [.encourage], .none, "通过技术产权交易机构，依法开展技术成果入股、转让、拍卖和科技型企业产权转让、增资扩股以及含有技术参与的并购业务，促进技术成果与资本的结合"⟩
theorem rule_65ecae6791f3_11 (e : Evidence) (cs : List Claim) :
    review check_65ecae6791f3_11 e cs = .matchesText ↔ applies check_65ecae6791f3_11 e cs :=
  matches_iff check_65ecae6791f3_11 e cs
example : tests check_65ecae6791f3_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第三十条（节选）　鼓励工业企业加大利用人工智能等数字技术，打通生产经营全过程数据链条，提高企业生产经营智能化水平。
政策表述与事项
-/
def check_81e5af9cff7a_30 : Rule := ⟨"", [.encourage], .none, "工业企业加大利用人工智能等数字技术，打通生产经营全过程数据链条，提高企业生产经营智能化水平"⟩
theorem rule_81e5af9cff7a_30 (e : Evidence) (cs : List Claim) :
    review check_81e5af9cff7a_30 e cs = .matchesText ↔ applies check_81e5af9cff7a_30 e cs :=
  matches_iff check_81e5af9cff7a_30 e cs
example : tests check_81e5af9cff7a_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第三十五条（节选）　支持和引导金融机构在风险可控条件下，加大数字技术在支付结算、信贷融资、保险业务、征信服务等领域的应用，提升数字金融服务经济社会能力。
政策表述与事项
-/
def check_81e5af9cff7a_35 : Rule := ⟨"", [.support, .guide], .none, "金融机构在风险可控条件下，加大数字技术在支付结算、信贷融资、保险业务、征信服务等领域的应用，提升数字金融服务经济社会能力"⟩
theorem rule_81e5af9cff7a_35 (e : Evidence) (cs : List Claim) :
    review check_81e5af9cff7a_35 e cs = .matchesText ↔ applies check_81e5af9cff7a_35 e cs :=
  matches_iff check_81e5af9cff7a_35 e cs
example : tests check_81e5af9cff7a_35 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第二十二条（节选）　引导和鼓励相关学校与旅游企业合作，推动旅游产学研一体化发展。
政策表述与事项
-/
def check_09bd5585ebde_22 : Rule := ⟨"", [.guide, .encourage], .none, "相关学校与旅游企业合作，推动旅游产学研一体化发展"⟩
theorem rule_09bd5585ebde_22 (e : Evidence) (cs : List Claim) :
    review check_09bd5585ebde_22 e cs = .matchesText ↔ applies check_09bd5585ebde_22 e cs :=
  matches_iff check_09bd5585ebde_22 e cs
example : tests check_09bd5585ebde_22 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第四十七条（节选）　鼓励重点景区、旅游度假区等按照有关规定设置医疗服务点，为旅游者提供及时、必要的医疗服务。
政策表述与事项
-/
def check_09bd5585ebde_47 : Rule := ⟨"", [.encourage], .none, "重点景区、旅游度假区等按照有关规定设置医疗服务点，为旅游者提供及时、必要的医疗服务"⟩
theorem rule_09bd5585ebde_47 (e : Evidence) (cs : List Claim) :
    review check_09bd5585ebde_47 e cs = .matchesText ↔ applies check_09bd5585ebde_47 e cs :=
  matches_iff check_09bd5585ebde_47 e cs
example : tests check_09bd5585ebde_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第二十九条（节选）　鼓励、支持和引导人民团体、企业事业单位、社会组织以及其他组织和个人，开展有利于未成年人健康成长的社会活动和服务。
政策表述与事项
-/
def check_bb709dcc5de3_29 : Rule := ⟨"", [.encourage, .support, .guide], .none, "人民团体、企业事业单位、社会组织以及其他组织和个人，开展有利于未成年人健康成长的社会活动和服务"⟩
theorem rule_bb709dcc5de3_29 (e : Evidence) (cs : List Claim) :
    review check_bb709dcc5de3_29 e cs = .matchesText ↔ applies check_bb709dcc5de3_29 e cs :=
  matches_iff check_bb709dcc5de3_29 e cs
example : tests check_bb709dcc5de3_29 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第七十二条（节选）　支持和引导社会工作专业服务机构、公益慈善类社会组织、志愿服务组织为留守未成年人、困境未成年人提供监护指导、心理疏导、行为矫治、社会融入和家庭关系调适等专业服务，促进其心理、人格健康发展。
政策表述与事项
-/
def check_bb709dcc5de3_72 : Rule := ⟨"", [.support, .guide], .none, "社会工作专业服务机构、公益慈善类社会组织、志愿服务组织为留守未成年人、困境未成年人提供监护指导、心理疏导、行为矫治、社会融入和家庭关系调适等专业服务，促进其心理、人格健康发展"⟩
theorem rule_bb709dcc5de3_72 (e : Evidence) (cs : List Claim) :
    review check_bb709dcc5de3_72 e cs = .matchesText ↔ applies check_bb709dcc5de3_72 e cs :=
  matches_iff check_bb709dcc5de3_72 e cs
example : tests check_bb709dcc5de3_72 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第二十二条（节选）　鼓励企业、高等学校、科研机构、社会团体以及其他社会组织或者个人参加国际和国家标准化活动，参与制定国际标准和国家标准，承担国际和全国专业标准化技术组织秘书处工作或者担任相关职务。
政策表述与事项
-/
def check_9a2c971c9263_22 : Rule := ⟨"", [.encourage], .none, "企业、高等学校、科研机构、社会团体以及其他社会组织或者个人参加国际和国家标准化活动，参与制定国际标准和国家标准，承担国际和全国专业标准化技术组织秘书处工作或者担任相关职务"⟩
theorem rule_9a2c971c9263_22 (e : Evidence) (cs : List Claim) :
    review check_9a2c971c9263_22 e cs = .matchesText ↔ applies check_9a2c971c9263_22 e cs :=
  matches_iff check_9a2c971c9263_22 e cs
example : tests check_9a2c971c9263_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第七条（节选）　鼓励公民、法人和其他组织通过捐赠、设立基金、志愿服务等方式提供残疾预防和残疾人康复服务，兴建相关公益设施。
政策表述与事项
-/
def check_3fb46c567450_7 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织通过捐赠、设立基金、志愿服务等方式提供残疾预防和残疾人康复服务，兴建相关公益设施"⟩
theorem rule_3fb46c567450_7 (e : Evidence) (cs : List Claim) :
    review check_3fb46c567450_7 e cs = .matchesText ↔ applies check_3fb46c567450_7 e cs :=
  matches_iff check_3fb46c567450_7 e cs
example : tests check_3fb46c567450_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第三十三条（节选）　鼓励志愿服务组织、志愿者参与残疾人康复活动，提供日常照料、心理疏导、情感慰藉等志愿服务。
政策表述与事项
-/
def check_3fb46c567450_33 : Rule := ⟨"", [.encourage], .none, "志愿服务组织、志愿者参与残疾人康复活动，提供日常照料、心理疏导、情感慰藉等志愿服务"⟩
theorem rule_3fb46c567450_33 (e : Evidence) (cs : List Claim) :
    review check_3fb46c567450_33 e cs = .matchesText ↔ applies check_3fb46c567450_33 e cs :=
  matches_iff check_3fb46c567450_33 e cs
example : tests check_3fb46c567450_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第四十七条（节选）　鼓励、支持商业保险机构开发适合残疾人康复需求的商业保险产品，提高残疾人康复保障水平。
政策表述与事项
-/
def check_3fb46c567450_47 : Rule := ⟨"", [.encourage, .support], .none, "商业保险机构开发适合残疾人康复需求的商业保险产品，提高残疾人康复保障水平"⟩
theorem rule_3fb46c567450_47 (e : Evidence) (cs : List Claim) :
    review check_3fb46c567450_47 e cs = .matchesText ↔ applies check_3fb46c567450_47 e cs :=
  matches_iff check_3fb46c567450_47 e cs
example : tests check_3fb46c567450_47 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第十二条（节选）　鼓励开发应用建筑墙体保温与结构一体化技术，逐步提高其在建筑中的应用比例。
政策表述与事项
-/
def check_0962f592862f_12 : Rule := ⟨"", [.encourage], .none, "开发应用建筑墙体保温与结构一体化技术，逐步提高其在建筑中的应用比例"⟩
theorem rule_0962f592862f_12 (e : Evidence) (cs : List Claim) :
    review check_0962f592862f_12 e cs = .matchesText ↔ applies check_0962f592862f_12 e cs :=
  matches_iff check_0962f592862f_12 e cs
example : tests check_0962f592862f_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第六条（节选）　本省引导、支持民营经济组织参与黄河流域生态保护和高质量发展、绿色低碳高质量发展先行区、高水平对外开放新高地、海洋强省、乡村振兴齐鲁样板等战略任务，在推动科技创新、培育新质生产力、建设现代化产业体系中积极发挥作用。
政策表述与事项
-/
def check_84990a8038d7_6 : Rule := ⟨"本省", [.guide, .support], .none, "民营经济组织参与黄河流域生态保护和高质量发展、绿色低碳高质量发展先行区、高水平对外开放新高地、海洋强省、乡村振兴齐鲁样板等战略任务，在推动科技创新、培育新质生产力、建设现代化产业体系中积极发挥作用"⟩
theorem rule_84990a8038d7_6 (e : Evidence) (cs : List Claim) :
    review check_84990a8038d7_6 e cs = .matchesText ↔ applies check_84990a8038d7_6 e cs :=
  matches_iff check_84990a8038d7_6 e cs
example : tests check_84990a8038d7_6 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第二十一条（节选）　支持符合条件的规模以上民营经济组织按照规定组建职称评审委员会，面向本单位专业技术人才开展职称自主评审。
政策表述与资格
-/
def check_84990a8038d7_21 : Rule := ⟨"", [.support], .qualification "符合条件的", "规模以上民营经济组织按照规定组建职称评审委员会，面向本单位专业技术人才开展职称自主评审"⟩
theorem rule_84990a8038d7_21 (e : Evidence) (cs : List Claim) :
    review check_84990a8038d7_21 e cs = .matchesText ↔ applies check_84990a8038d7_21 e cs :=
  matches_iff check_84990a8038d7_21 e cs
example : tests check_84990a8038d7_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第三十六条（节选）　支持民营经济组织参与先进制造业强省建设，开展传统产业技术改造和转型升级，推动先进制造业与现代服务业深度融合，加快智能化、绿色化、融合化发展。
政策表述与事项
-/
def check_84990a8038d7_36 : Rule := ⟨"", [.support], .none, "民营经济组织参与先进制造业强省建设，开展传统产业技术改造和转型升级，推动先进制造业与现代服务业深度融合，加快智能化、绿色化、融合化发展"⟩
theorem rule_84990a8038d7_36 (e : Evidence) (cs : List Claim) :
    review check_84990a8038d7_36 e cs = .matchesText ↔ applies check_84990a8038d7_36 e cs :=
  matches_iff check_84990a8038d7_36 e cs
example : tests check_84990a8038d7_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第三十八条（节选）　鼓励高等学校、科研院所与民营经济组织合作建设技术研发平台或者创新联合体，为民营经济组织科技研究开发、科技成果转化提供基础条件、技术服务和支撑。
政策表述与事项
-/
def check_84990a8038d7_38 : Rule := ⟨"", [.encourage], .none, "高等学校、科研院所与民营经济组织合作建设技术研发平台或者创新联合体，为民营经济组织科技研究开发、科技成果转化提供基础条件、技术服务和支撑"⟩
theorem rule_84990a8038d7_38 (e : Evidence) (cs : List Claim) :
    review check_84990a8038d7_38 e cs = .matchesText ↔ applies check_84990a8038d7_38 e cs :=
  matches_iff check_84990a8038d7_38 e cs
example : tests check_84990a8038d7_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第四十七条（节选）　鼓励、引导民营经济组织积极履行社会责任，自愿参与公益慈善事业、应急救灾等活动。
政策表述与事项
-/
def check_84990a8038d7_47 : Rule := ⟨"", [.encourage, .guide], .none, "民营经济组织积极履行社会责任，自愿参与公益慈善事业、应急救灾等活动"⟩
theorem rule_84990a8038d7_47 (e : Evidence) (cs : List Claim) :
    review check_84990a8038d7_47 e cs = .matchesText ↔ applies check_84990a8038d7_47 e cs :=
  matches_iff check_84990a8038d7_47 e cs
example : tests check_84990a8038d7_47 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e62a9f1551a
原文节选
第十九条（节选）　鼓励气候资源开发利用成果向社会生产和生活领域转化，提升气候资源服务保障能力。
政策表述与事项
-/
def check_a4432ed75afa_19 : Rule := ⟨"", [.encourage], .none, "气候资源开发利用成果向社会生产和生活领域转化，提升气候资源服务保障能力"⟩
theorem rule_a4432ed75afa_19 (e : Evidence) (cs : List Claim) :
    review check_a4432ed75afa_19 e cs = .matchesText ↔ applies check_a4432ed75afa_19 e cs :=
  matches_iff check_a4432ed75afa_19 e cs
example : tests check_a4432ed75afa_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e62a9f1551a
原文节选
第二十七条（节选）　鼓励发展气象指数保险等气象相关保险产品，提高气象灾害救助和抗风险能力。
政策表述与事项
-/
def check_a4432ed75afa_27 : Rule := ⟨"", [.encourage], .none, "发展气象指数保险等气象相关保险产品，提高气象灾害救助和抗风险能力"⟩
theorem rule_a4432ed75afa_27 (e : Evidence) (cs : List Claim) :
    review check_a4432ed75afa_27 e cs = .matchesText ↔ applies check_a4432ed75afa_27 e cs :=
  matches_iff check_a4432ed75afa_27 e cs
example : tests check_a4432ed75afa_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第七条（节选）　鼓励、支持水生态修复、废水深度处理、地下水污染防控、底泥重金属污染治理等关键性技术研究与开发，提高水污染防治水平。
政策表述与事项
-/
def check_8979e7549857_7 : Rule := ⟨"", [.encourage, .support], .none, "水生态修复、废水深度处理、地下水污染防控、底泥重金属污染治理等关键性技术研究与开发，提高水污染防治水平"⟩
theorem rule_8979e7549857_7 (e : Evidence) (cs : List Claim) :
    review check_8979e7549857_7 e cs = .matchesText ↔ applies check_8979e7549857_7 e cs :=
  matches_iff check_8979e7549857_7 e cs
example : tests check_8979e7549857_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
原文节选
第二十七条（节选）　鼓励法学教育工作者、法律实务工作者和法学会、律师协会等参与法治宣传教育工作，开展法律咨询、法治讲座等公益活动。
政策表述与事项
-/
def check_4a81bc7ce7e2_27 : Rule := ⟨"", [.encourage], .none, "法学教育工作者、法律实务工作者和法学会、律师协会等参与法治宣传教育工作，开展法律咨询、法治讲座等公益活动"⟩
theorem rule_4a81bc7ce7e2_27 (e : Evidence) (cs : List Claim) :
    review check_4a81bc7ce7e2_27 e cs = .matchesText ↔ applies check_4a81bc7ce7e2_27 e cs :=
  matches_iff check_4a81bc7ce7e2_27 e cs
example : tests check_4a81bc7ce7e2_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第八条（节选）　支持、鼓励高等学校和中等职业学校设置消防类专业或者开设消防类课程，培养消防专业人才，并依法面向社会开展消防安全培训。
政策表述与事项
-/
def check_ca9dd422bfcd_8 : Rule := ⟨"", [.support, .encourage], .none, "高等学校和中等职业学校设置消防类专业或者开设消防类课程，培养消防专业人才，并依法面向社会开展消防安全培训"⟩
theorem rule_ca9dd422bfcd_8 (e : Evidence) (cs : List Claim) :
    review check_ca9dd422bfcd_8 e cs = .matchesText ↔ applies check_ca9dd422bfcd_8 e cs :=
  matches_iff check_ca9dd422bfcd_8 e cs
example : tests check_ca9dd422bfcd_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第八条（节选）　鼓励和支持高等学校、科研机构、企业事业单位加强湿地保护专业技术人才培养，探索开展湿地生态系统固碳能力提升技术、湿地保护修复关键技术等研究，提高湿地保护科学技术水平。
政策表述与事项
-/
def check_e416b85a7b66_8 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、科研机构、企业事业单位加强湿地保护专业技术人才培养，探索开展湿地生态系统固碳能力提升技术、湿地保护修复关键技术等研究，提高湿地保护科学技术水平"⟩
theorem rule_e416b85a7b66_8 (e : Evidence) (cs : List Claim) :
    review check_e416b85a7b66_8 e cs = .matchesText ↔ applies check_e416b85a7b66_8 e cs :=
  matches_iff check_e416b85a7b66_8 e cs
example : tests check_e416b85a7b66_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第五十四条（节选）　支持物业服务人建立行业自律组织，规范行业行为，促进诚信经营，提高物业服务水平，维护物业服务人的合法权益。
政策表述与事项
-/
def check_4a45af942e52_54 : Rule := ⟨"", [.support], .none, "物业服务人建立行业自律组织，规范行业行为，促进诚信经营，提高物业服务水平，维护物业服务人的合法权益"⟩
theorem rule_4a45af942e52_54 (e : Evidence) (cs : List Claim) :
    review check_4a45af942e52_54 e cs = .matchesText ↔ applies check_4a45af942e52_54 e cs :=
  matches_iff check_4a45af942e52_54 e cs
example : tests check_4a45af942e52_54 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第八条（节选）　鼓励、支持生活垃圾管理领域科技创新，促进新技术、新工艺、新材料和新设备的开发利用，提高生活垃圾管理的信息化、智能化水平。
政策表述与事项
-/
def check_199caf521fb5_8 : Rule := ⟨"", [.encourage, .support], .none, "生活垃圾管理领域科技创新，促进新技术、新工艺、新材料和新设备的开发利用，提高生活垃圾管理的信息化、智能化水平"⟩
theorem rule_199caf521fb5_8 (e : Evidence) (cs : List Claim) :
    review check_199caf521fb5_8 e cs = .matchesText ↔ applies check_199caf521fb5_8 e cs :=
  matches_iff check_199caf521fb5_8 e cs
example : tests check_199caf521fb5_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第十二条（节选）　鼓励和引导减少使用、积极回收塑料袋等一次性塑料制品，推广应用可循环、易回收、可降解且无害的替代产品。
政策表述与事项
-/
def check_199caf521fb5_12 : Rule := ⟨"", [.encourage, .guide], .none, "减少使用、积极回收塑料袋等一次性塑料制品，推广应用可循环、易回收、可降解且无害的替代产品"⟩
theorem rule_199caf521fb5_12 (e : Evidence) (cs : List Claim) :
    review check_199caf521fb5_12 e cs = .matchesText ↔ applies check_199caf521fb5_12 e cs :=
  matches_iff check_199caf521fb5_12 e cs
example : tests check_199caf521fb5_12 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第三十三条（节选）　鼓励生产者、销售者采取押金返还、以旧换新、网购送货回收包装物等方式，对其生产、销售的产品以及包装物进行回收、再利用。
政策表述与事项
-/
def check_199caf521fb5_33 : Rule := ⟨"", [.encourage], .none, "生产者、销售者采取押金返还、以旧换新、网购送货回收包装物等方式，对其生产、销售的产品以及包装物进行回收、再利用"⟩
theorem rule_199caf521fb5_33 (e : Evidence) (cs : List Claim) :
    review check_199caf521fb5_33 e cs = .matchesText ↔ applies check_199caf521fb5_33 e cs :=
  matches_iff check_199caf521fb5_33 e cs
example : tests check_199caf521fb5_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第三十条（节选）　支持、鼓励企业、高等学校、科研机构建立健全知识产权保护制度，提高保护意识，加强知识产权源头保护。
政策表述与事项
-/
def check_b7e696fad17c_30 : Rule := ⟨"", [.support, .encourage], .none, "企业、高等学校、科研机构建立健全知识产权保护制度，提高保护意识，加强知识产权源头保护"⟩
theorem rule_b7e696fad17c_30 (e : Evidence) (cs : List Claim) :
    review check_b7e696fad17c_30 e cs = .matchesText ↔ applies check_b7e696fad17c_30 e cs :=
  matches_iff check_b7e696fad17c_30 e cs
example : tests check_b7e696fad17c_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第四十五条（节选）　鼓励在校学生开展知识产权创造活动，并按照有关规定给予激励。
政策表述与事项
-/
def check_b7e696fad17c_45 : Rule := ⟨"", [.encourage], .none, "在校学生开展知识产权创造活动，并按照有关规定给予激励"⟩
theorem rule_b7e696fad17c_45 (e : Evidence) (cs : List Claim) :
    review check_b7e696fad17c_45 e cs = .matchesText ↔ applies check_b7e696fad17c_45 e cs :=
  matches_iff check_b7e696fad17c_45 e cs
example : tests check_b7e696fad17c_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第七条（节选）　鼓励和支持社会各方参与社会信用建设，提高守法履约意识，弘扬诚信文化，积极参与诚信教育和信用监督活动，共同提升全社会信用水平。
政策表述与事项
-/
def check_f9a29fdd18d4_7 : Rule := ⟨"", [.encourage, .support], .none, "社会各方参与社会信用建设，提高守法履约意识，弘扬诚信文化，积极参与诚信教育和信用监督活动，共同提升全社会信用水平"⟩
theorem rule_f9a29fdd18d4_7 (e : Evidence) (cs : List Claim) :
    review check_f9a29fdd18d4_7 e cs = .matchesText ↔ applies check_f9a29fdd18d4_7 e cs :=
  matches_iff check_f9a29fdd18d4_7 e cs
example : tests check_f9a29fdd18d4_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第十八条（节选）　支持公共信用信息机构和市场信用信息采集单位，依照法律、行政法规规定或者协议约定，共享社会信用信息。
政策表述与事项
-/
def check_f9a29fdd18d4_18 : Rule := ⟨"", [.support], .none, "公共信用信息机构和市场信用信息采集单位，依照法律、行政法规规定或者协议约定，共享社会信用信息"⟩
theorem rule_f9a29fdd18d4_18 (e : Evidence) (cs : List Claim) :
    review check_f9a29fdd18d4_18 e cs = .matchesText ↔ applies check_f9a29fdd18d4_18 e cs :=
  matches_iff check_f9a29fdd18d4_18 e cs
example : tests check_f9a29fdd18d4_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第三十四条（节选）　鼓励市场主体在经济活动中根据信用主体的信用状况，对信用状况良好的信用主体采取优惠便利、增加交易机会等降低市场交易成本的措施；
政策表述与事项
-/
def check_f9a29fdd18d4_34 : Rule := ⟨"", [.encourage], .none, "市场主体在经济活动中根据信用主体的信用状况，对信用状况良好的信用主体采取优惠便利、增加交易机会等降低市场交易成本的措施"⟩
theorem rule_f9a29fdd18d4_34 (e : Evidence) (cs : List Claim) :
    review check_f9a29fdd18d4_34 e cs = .matchesText ↔ applies check_f9a29fdd18d4_34 e cs :=
  matches_iff check_f9a29fdd18d4_34 e cs
example : tests check_f9a29fdd18d4_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a2250181938c320608b1
原文节选
第十条（节选）　鼓励老年科学技术工作者参与科学技术协会相关活动，在科学技术进步中发挥积极作用。
政策表述与事项
-/
def check_cdb8732df41e_10 : Rule := ⟨"", [.encourage], .none, "老年科学技术工作者参与科学技术协会相关活动，在科学技术进步中发挥积极作用"⟩
theorem rule_cdb8732df41e_10 (e : Evidence) (cs : List Claim) :
    review check_cdb8732df41e_10 e cs = .matchesText ↔ applies check_cdb8732df41e_10 e cs :=
  matches_iff check_cdb8732df41e_10 e cs
example : tests check_cdb8732df41e_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a2250181938c320608b1
原文节选
第十六条（节选）　鼓励学科相近的学会、协会、研究会成立联合体，发挥集群优势，促进信息交流与资源共享，推动科技成果转化应用。
政策表述与事项
-/
def check_cdb8732df41e_16 : Rule := ⟨"", [.encourage], .none, "学科相近的学会、协会、研究会成立联合体，发挥集群优势，促进信息交流与资源共享，推动科技成果转化应用"⟩
theorem rule_cdb8732df41e_16 (e : Evidence) (cs : List Claim) :
    review check_cdb8732df41e_16 e cs = .matchesText ↔ applies check_cdb8732df41e_16 e cs :=
  matches_iff check_cdb8732df41e_16 e cs
example : tests check_cdb8732df41e_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第十一条（节选）　鼓励设区的市人民政府、科学技术研究开发机构、高等学校、企业、社会组织等出资，与省自然科学基金设立联合基金。
政策表述与事项
-/
def check_4b91f803c4ce_11 : Rule := ⟨"", [.encourage], .none, "设区的市人民政府、科学技术研究开发机构、高等学校、企业、社会组织等出资，与省自然科学基金设立联合基金"⟩
theorem rule_4b91f803c4ce_11 (e : Evidence) (cs : List Claim) :
    review check_4b91f803c4ce_11 e cs = .matchesText ↔ applies check_4b91f803c4ce_11 e cs :=
  matches_iff check_4b91f803c4ce_11 e cs
example : tests check_4b91f803c4ce_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第二十二条（节选）　鼓励企业设立研究院、研究开发中心、院士工作站等科学技术研究开发机构，逐步提高规模以上工业企业中开展科学技术研究开发活动和建设研究开发机构的比例。
政策表述与事项
-/
def check_4b91f803c4ce_22 : Rule := ⟨"", [.encourage], .none, "企业设立研究院、研究开发中心、院士工作站等科学技术研究开发机构，逐步提高规模以上工业企业中开展科学技术研究开发活动和建设研究开发机构的比例"⟩
theorem rule_4b91f803c4ce_22 (e : Evidence) (cs : List Claim) :
    review check_4b91f803c4ce_22 e cs = .matchesText ↔ applies check_4b91f803c4ce_22 e cs :=
  matches_iff check_4b91f803c4ce_22 e cs
example : tests check_4b91f803c4ce_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第五十三条（节选）　鼓励金融机构建立科技型企业评价体系和信贷机制，创新科技金融产品和服务，探索投贷联动模式，开展知识产权质押融资、股权质押融资、供应链金融等业务。
政策表述与事项
-/
def check_4b91f803c4ce_53 : Rule := ⟨"", [.encourage], .none, "金融机构建立科技型企业评价体系和信贷机制，创新科技金融产品和服务，探索投贷联动模式，开展知识产权质押融资、股权质押融资、供应链金融等业务"⟩
theorem rule_4b91f803c4ce_53 (e : Evidence) (cs : List Claim) :
    review check_4b91f803c4ce_53 e cs = .matchesText ↔ applies check_4b91f803c4ce_53 e cs :=
  matches_iff check_4b91f803c4ce_53 e cs
example : tests check_4b91f803c4ce_53 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第五十四条（节选）　支持科技型企业利用多层次资本市场，通过上市挂牌、发行债券、私募股权等方式筹集资金，拓展融资渠道。
政策表述与事项
-/
def check_4b91f803c4ce_54 : Rule := ⟨"", [.support], .none, "科技型企业利用多层次资本市场，通过上市挂牌、发行债券、私募股权等方式筹集资金，拓展融资渠道"⟩
theorem rule_4b91f803c4ce_54 (e : Evidence) (cs : List Claim) :
    review check_4b91f803c4ce_54 e cs = .matchesText ↔ applies check_4b91f803c4ce_54 e cs :=
  matches_iff check_4b91f803c4ce_54 e cs
example : tests check_4b91f803c4ce_54 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第三十八条（节选）　鼓励、支持高等院校优化应急领域学科专业布局，加强教学科研力量，建立一流的师资队伍和研究机构。
政策表述与事项
-/
def check_b3e14f148fa0_38 : Rule := ⟨"", [.encourage, .support], .none, "高等院校优化应急领域学科专业布局，加强教学科研力量，建立一流的师资队伍和研究机构"⟩
theorem rule_b3e14f148fa0_38 (e : Evidence) (cs : List Claim) :
    review check_b3e14f148fa0_38 e cs = .matchesText ↔ applies check_b3e14f148fa0_38 e cs :=
  matches_iff check_b3e14f148fa0_38 e cs
example : tests check_b3e14f148fa0_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第五十三条（节选）　鼓励、支持高等学校设置精神卫生和心理学专业，培养精神卫生专门人才。
政策表述与事项
-/
def check_2ea357cf28ea_53 : Rule := ⟨"", [.encourage, .support], .none, "高等学校设置精神卫生和心理学专业，培养精神卫生专门人才"⟩
theorem rule_2ea357cf28ea_53 (e : Evidence) (cs : List Claim) :
    review check_2ea357cf28ea_53 e cs = .matchesText ↔ applies check_2ea357cf28ea_53 e cs :=
  matches_iff check_2ea357cf28ea_53 e cs
example : tests check_2ea357cf28ea_53 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第五十五条（节选）　鼓励单位和个人依法设立心理咨询机构，提供心理咨询服务。
政策表述与事项
-/
def check_2ea357cf28ea_55 : Rule := ⟨"", [.encourage], .none, "单位和个人依法设立心理咨询机构，提供心理咨询服务"⟩
theorem rule_2ea357cf28ea_55 (e : Evidence) (cs : List Claim) :
    review check_2ea357cf28ea_55 e cs = .matchesText ↔ applies check_2ea357cf28ea_55 e cs :=
  matches_iff check_2ea357cf28ea_55 e cs
example : tests check_2ea357cf28ea_55 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第五十七条（节选）　鼓励企业事业单位、社会组织将适合精神障碍患者生产、经营的产品和项目，优先安排给社区康复机构生产或者经营。
政策表述与事项
-/
def check_2ea357cf28ea_57 : Rule := ⟨"", [.encourage], .none, "企业事业单位、社会组织将适合精神障碍患者生产、经营的产品和项目，优先安排给社区康复机构生产或者经营"⟩
theorem rule_2ea357cf28ea_57 (e : Evidence) (cs : List Claim) :
    review check_2ea357cf28ea_57 e cs = .matchesText ↔ applies check_2ea357cf28ea_57 e cs :=
  matches_iff check_2ea357cf28ea_57 e cs
example : tests check_2ea357cf28ea_57 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第三十四条（节选）　鼓励和支持会展场所、体育场馆、影剧院、文化宫、车站、码头、机场、公园、商场等公共场所为红十字会活动提供便利，减免相关费用。
政策表述与事项
-/
def check_4a2b9f1a077d_34 : Rule := ⟨"", [.encourage, .support], .none, "会展场所、体育场馆、影剧院、文化宫、车站、码头、机场、公园、商场等公共场所为红十字会活动提供便利，减免相关费用"⟩
theorem rule_4a2b9f1a077d_34 (e : Evidence) (cs : List Claim) :
    review check_4a2b9f1a077d_34 e cs = .matchesText ↔ applies check_4a2b9f1a077d_34 e cs :=
  matches_iff check_4a2b9f1a077d_34 e cs
example : tests check_4a2b9f1a077d_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第三十三条（节选）　鼓励有关部门和单位运用现代技术手段，发挥新兴媒体优势，创新传播方式，提升传播效果。
政策表述与事项
-/
def check_da4d6a09815e_33 : Rule := ⟨"", [.encourage], .none, "有关部门和单位运用现代技术手段，发挥新兴媒体优势，创新传播方式，提升传播效果"⟩
theorem rule_da4d6a09815e_33 (e : Evidence) (cs : List Claim) :
    review check_da4d6a09815e_33 e cs = .matchesText ↔ applies check_da4d6a09815e_33 e cs :=
  matches_iff check_da4d6a09815e_33 e cs
example : tests check_da4d6a09815e_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第四十二条（节选）　鼓励和引导养老机构自愿投保责任保险、保险公司承保责任保险。
政策表述与事项
-/
def check_e3e16226b9ab_42 : Rule := ⟨"", [.encourage, .guide], .none, "养老机构自愿投保责任保险、保险公司承保责任保险"⟩
theorem rule_e3e16226b9ab_42 (e : Evidence) (cs : List Claim) :
    review check_e3e16226b9ab_42 e cs = .matchesText ↔ applies check_e3e16226b9ab_42 e cs :=
  matches_iff check_e3e16226b9ab_42 e cs
example : tests check_e3e16226b9ab_42 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第十五条（节选）　鼓励、支持普通高等学校和职业学校自主或者参与举办老年教育机构，结合学校特色开设老年教育课程，为有学习需求的老年人提供教育服务。
政策表述与事项
-/
def check_eee2441a15a0_15 : Rule := ⟨"", [.encourage, .support], .none, "普通高等学校和职业学校自主或者参与举办老年教育机构，结合学校特色开设老年教育课程，为有学习需求的老年人提供教育服务"⟩
theorem rule_eee2441a15a0_15 (e : Evidence) (cs : List Claim) :
    review check_eee2441a15a0_15 e cs = .matchesText ↔ applies check_eee2441a15a0_15 e cs :=
  matches_iff check_eee2441a15a0_15 e cs
example : tests check_eee2441a15a0_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第二十一条（节选）　鼓励养老院、敬老院以及其他各类养老机构设立固定的学习场所，配备教学设施设备，通过设立老年课堂、举办讲座、展示学习成果等形式，丰富老年人的精神文化生活。
政策表述与事项
-/
def check_eee2441a15a0_21 : Rule := ⟨"", [.encourage], .none, "养老院、敬老院以及其他各类养老机构设立固定的学习场所，配备教学设施设备，通过设立老年课堂、举办讲座、展示学习成果等形式，丰富老年人的精神文化生活"⟩
theorem rule_eee2441a15a0_21 (e : Evidence) (cs : List Claim) :
    review check_eee2441a15a0_21 e cs = .matchesText ↔ applies check_eee2441a15a0_21 e cs :=
  matches_iff check_eee2441a15a0_21 e cs
example : tests check_eee2441a15a0_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第三十七条（节选）　鼓励、支持高等学校加强老年教育相关学科和专业建设，开设老年教育相关课程，开展老年教育理论和政策研究，培养老年教育教学和管理人才。
政策表述与事项
-/
def check_eee2441a15a0_37 : Rule := ⟨"", [.encourage, .support], .none, "高等学校加强老年教育相关学科和专业建设，开设老年教育相关课程，开展老年教育理论和政策研究，培养老年教育教学和管理人才"⟩
theorem rule_eee2441a15a0_37 (e : Evidence) (cs : List Claim) :
    review check_eee2441a15a0_37 e cs = .matchesText ↔ applies check_eee2441a15a0_37 e cs :=
  matches_iff check_eee2441a15a0_37 e cs
example : tests check_eee2441a15a0_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第十条（节选）　支持有条件的职业教育机构开展多种形式的境外办学，建设国际交流合作平台，打造班墨学院等国际职业教育品牌。
政策表述与资格
-/
def check_e10d17b81038_10 : Rule := ⟨"", [.support], .qualification "有条件的", "职业教育机构开展多种形式的境外办学，建设国际交流合作平台，打造班墨学院等国际职业教育品牌"⟩
theorem rule_e10d17b81038_10 (e : Evidence) (cs : List Claim) :
    review check_e10d17b81038_10 e cs = .matchesText ↔ applies check_e10d17b81038_10 e cs :=
  matches_iff check_e10d17b81038_10 e cs
example : tests check_e10d17b81038_10 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第十七条（节选）　支持面向产业聚集区域和重点行业领域建设区域产教联合体、行业产教融合共同体等，推动企业、学校、科研机构等主体共同开展人才培养、科研攻关和技术研发服务。
政策表述与事项
-/
def check_e10d17b81038_17 : Rule := ⟨"", [.support], .none, "面向产业聚集区域和重点行业领域建设区域产教联合体、行业产教融合共同体等，推动企业、学校、科研机构等主体共同开展人才培养、科研攻关和技术研发服务"⟩
theorem rule_e10d17b81038_17 (e : Evidence) (cs : List Claim) :
    review check_e10d17b81038_17 e cs = .matchesText ↔ applies check_e10d17b81038_17 e cs :=
  matches_iff check_e10d17b81038_17 e cs
example : tests check_e10d17b81038_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第二十六条（节选）　支持企业与职业学校联合招收学生，以工学结合的方式进行学徒培养。
政策表述与事项
-/
def check_e10d17b81038_26 : Rule := ⟨"", [.support], .none, "企业与职业学校联合招收学生，以工学结合的方式进行学徒培养"⟩
theorem rule_e10d17b81038_26 (e : Evidence) (cs : List Claim) :
    review check_e10d17b81038_26 e cs = .matchesText ↔ applies check_e10d17b81038_26 e cs :=
  matches_iff check_e10d17b81038_26 e cs
example : tests check_e10d17b81038_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第三十七条（节选）　鼓励微咸水丰富地区合理开发利用微咸水，发展适宜农作物或者产业。
政策表述与事项
-/
def check_227739402b9a_37 : Rule := ⟨"", [.encourage], .none, "微咸水丰富地区合理开发利用微咸水，发展适宜农作物或者产业"⟩
theorem rule_227739402b9a_37 (e : Evidence) (cs : List Claim) :
    review check_227739402b9a_37 e cs = .matchesText ↔ applies check_227739402b9a_37 e cs :=
  matches_iff check_227739402b9a_37 e cs
example : tests check_227739402b9a_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第三十二条（节选）　鼓励企业采用新技术、新工艺、新设备、新材料，进行节能技术改造。
政策表述与事项
-/
def check_62624f09fc8b_32 : Rule := ⟨"", [.encourage], .none, "企业采用新技术、新工艺、新设备、新材料，进行节能技术改造"⟩
theorem rule_62624f09fc8b_32 (e : Evidence) (cs : List Claim) :
    review check_62624f09fc8b_32 e cs = .matchesText ↔ applies check_62624f09fc8b_32 e cs :=
  matches_iff check_62624f09fc8b_32 e cs
example : tests check_62624f09fc8b_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第八条（节选）　鼓励和引导企业、社会组织、个人等社会力量依法通过捐赠、设立基金、提供优待、志愿服务等方式，为退役军人提供扶持和帮助。
政策表述与事项
-/
def check_264d51e8f2ad_8 : Rule := ⟨"", [.encourage, .guide], .none, "企业、社会组织、个人等社会力量依法通过捐赠、设立基金、提供优待、志愿服务等方式，为退役军人提供扶持和帮助"⟩
theorem rule_264d51e8f2ad_8 (e : Evidence) (cs : List Claim) :
    review check_264d51e8f2ad_8 e cs = .matchesText ↔ applies check_264d51e8f2ad_8 e cs :=
  matches_iff check_264d51e8f2ad_8 e cs
example : tests check_264d51e8f2ad_8 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第二十八条（节选）　鼓励发展封闭、厢式、罐式货车运输和甩挂运输等专业化货运，整合货运、货运代理和货运站（场）等运输资源向现代物流业发展。
政策表述与事项
-/
def check_9086c9792e3b_28 : Rule := ⟨"", [.encourage], .none, "发展封闭、厢式、罐式货车运输和甩挂运输等专业化货运，整合货运、货运代理和货运站（场）等运输资源向现代物流业发展"⟩
theorem rule_9086c9792e3b_28 (e : Evidence) (cs : List Claim) :
    review check_9086c9792e3b_28 e cs = .matchesText ↔ applies check_9086c9792e3b_28 e cs :=
  matches_iff check_9086c9792e3b_28 e cs
example : tests check_9086c9792e3b_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第二十三条（节选）　鼓励和支持生态殡葬，提倡文明祭祀。
政策表述与事项
-/
def check_14f0b1457cd0_23 : Rule := ⟨"", [.encourage, .support], .none, "生态殡葬，提倡文明祭祀"⟩
theorem rule_14f0b1457cd0_23 (e : Evidence) (cs : List Claim) :
    review check_14f0b1457cd0_23 e cs = .matchesText ↔ applies check_14f0b1457cd0_23 e cs :=
  matches_iff check_14f0b1457cd0_23 e cs
example : tests check_14f0b1457cd0_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省院前急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f77b14be5eae
原文节选
第二十二条（节选）　鼓励各地区因地制宜配备航空器、舟船等运载工具开展院前医疗急救，探索低空无人航空器在患者定位、现场环境勘察、急救物资投送等场景的应用，完善低空空域和水上医疗急救保障，建立卫生健康、应急管理、消防救援、交通运输等多方协作的医疗救护协同机制。
政策表述与事项
-/
def check_3e6fad004101_22 : Rule := ⟨"", [.encourage], .none, "各地区因地制宜配备航空器、舟船等运载工具开展院前医疗急救，探索低空无人航空器在患者定位、现场环境勘察、急救物资投送等场景的应用，完善低空空域和水上医疗急救保障，建立卫生健康、应急管理、消防救援、交通运输等多方协作的医疗救护协同机制"⟩
theorem rule_3e6fad004101_22 (e : Evidence) (cs : List Claim) :
    review check_3e6fad004101_22 e cs = .matchesText ↔ applies check_3e6fad004101_22 e cs :=
  matches_iff check_3e6fad004101_22 e cs
example : tests check_3e6fad004101_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第二十八条（节选）　支持商事、海事仲裁机构依据法律、法规和国际惯例在西海岸新区设立分支机构，开展仲裁业务，提高西海岸新区商事、海事纠纷仲裁的专业化水平和国际化程度。
政策表述与事项
-/
def check_6408202c07ad_28 : Rule := ⟨"", [.support], .none, "商事、海事仲裁机构依据法律、法规和国际惯例在西海岸新区设立分支机构，开展仲裁业务，提高西海岸新区商事、海事纠纷仲裁的专业化水平和国际化程度"⟩
theorem rule_6408202c07ad_28 (e : Evidence) (cs : List Claim) :
    review check_6408202c07ad_28 e cs = .matchesText ↔ applies check_6408202c07ad_28 e cs :=
  matches_iff check_6408202c07ad_28 e cs
example : tests check_6408202c07ad_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第十五条（节选）　鼓励和支持高等学校、科研机构、社会组织等加强预防未成年人犯罪相关学科建设、专业设置、人才培养，加强青春期教育、心理关爱、心理矫治和预防犯罪对策的研究，建立健全高等学校与政府有关部门、人民检察院、人民法院、人民团体、社会组织等协同培养机制，提高预防未成年人犯罪工作专业人员的能力。
政策表述与事项
-/
def check_0384efc776c0_15 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、科研机构、社会组织等加强预防未成年人犯罪相关学科建设、专业设置、人才培养，加强青春期教育、心理关爱、心理矫治和预防犯罪对策的研究，建立健全高等学校与政府有关部门、人民检察院、人民法院、人民团体、社会组织等协同培养机制，提高预防未成年人犯罪工作专业人员的能力"⟩
theorem rule_0384efc776c0_15 (e : Evidence) (cs : List Claim) :
    review check_0384efc776c0_15 e cs = .matchesText ↔ applies check_0384efc776c0_15 e cs :=
  matches_iff check_0384efc776c0_15 e cs
example : tests check_0384efc776c0_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第三十七条（节选）　鼓励食品相关行业协会、商会制定地方特色食品的生产加工要求，规范地方特色食品所需原料、食品添加剂和制作方法，促进地方特色食品的传承。
政策表述与事项
-/
def check_9ca261700e48_37 : Rule := ⟨"", [.encourage], .none, "食品相关行业协会、商会制定地方特色食品的生产加工要求，规范地方特色食品所需原料、食品添加剂和制作方法，促进地方特色食品的传承"⟩
theorem rule_9ca261700e48_37 (e : Evidence) (cs : List Claim) :
    review check_9ca261700e48_37 e cs = .matchesText ↔ applies check_9ca261700e48_37 e cs :=
  matches_iff check_9ca261700e48_37 e cs
example : tests check_9ca261700e48_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第八条（节选）　鼓励高等学校、科研机构开放科技资源，设立大型科学仪器共享平台和科技文献信息服务平台，建立科技资源共享机制。
政策表述与事项
-/
def check_320154dd1bad_8 : Rule := ⟨"", [.encourage], .none, "高等学校、科研机构开放科技资源，设立大型科学仪器共享平台和科技文献信息服务平台，建立科技资源共享机制"⟩
theorem rule_320154dd1bad_8 (e : Evidence) (cs : List Claim) :
    review check_320154dd1bad_8 e cs = .matchesText ↔ applies check_320154dd1bad_8 e cs :=
  matches_iff check_320154dd1bad_8 e cs
example : tests check_320154dd1bad_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第九条（节选）　鼓励企业与高等学校、科研机构联合建立工程技术研究中心、技术中心、博士后工作站等技术研究开发机构，实现优势互补、资源共享，提高承担重大科技研究的能力。
政策表述与事项
-/
def check_320154dd1bad_9 : Rule := ⟨"", [.encourage], .none, "企业与高等学校、科研机构联合建立工程技术研究中心、技术中心、博士后工作站等技术研究开发机构，实现优势互补、资源共享，提高承担重大科技研究的能力"⟩
theorem rule_320154dd1bad_9 (e : Evidence) (cs : List Claim) :
    review check_320154dd1bad_9 e cs = .matchesText ↔ applies check_320154dd1bad_9 e cs :=
  matches_iff check_320154dd1bad_9 e cs
example : tests check_320154dd1bad_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第三十六条（节选）　鼓励发展创业培训、人才交流等中介机构，建设有利于促进高新技术人才、企业经营管理人才和高技能人才交流的高层次人才市场。
政策表述与事项
-/
def check_320154dd1bad_36 : Rule := ⟨"", [.encourage], .none, "发展创业培训、人才交流等中介机构，建设有利于促进高新技术人才、企业经营管理人才和高技能人才交流的高层次人才市场"⟩
theorem rule_320154dd1bad_36 (e : Evidence) (cs : List Claim) :
    review check_320154dd1bad_36 e cs = .matchesText ↔ applies check_320154dd1bad_36 e cs :=
  matches_iff check_320154dd1bad_36 e cs
example : tests check_320154dd1bad_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第二十八条（节选）　鼓励科研机构、高等学校、社会组织和专家学者，开展齐长城相关专题研究和学术交流，传承中华优秀传统文化。
政策表述与事项
-/
def check_9b110b0239be_28 : Rule := ⟨"", [.encourage], .none, "科研机构、高等学校、社会组织和专家学者，开展齐长城相关专题研究和学术交流，传承中华优秀传统文化"⟩
theorem rule_9b110b0239be_28 (e : Evidence) (cs : List Claim) :
    review check_9b110b0239be_28 e cs = .matchesText ↔ applies check_9b110b0239be_28 e cs :=
  matches_iff check_9b110b0239be_28 e cs
example : tests check_9b110b0239be_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第二十九条（节选）　鼓励社会力量设立齐长城博物馆、展览馆，展示齐长城和与齐长城有关的各类文物遗存的历史沿革、建造技艺和文化内涵。
政策表述与事项
-/
def check_9b110b0239be_29 : Rule := ⟨"", [.encourage], .none, "社会力量设立齐长城博物馆、展览馆，展示齐长城和与齐长城有关的各类文物遗存的历史沿革、建造技艺和文化内涵"⟩
theorem rule_9b110b0239be_29 (e : Evidence) (cs : List Claim) :
    review check_9b110b0239be_29 e cs = .matchesText ↔ applies check_9b110b0239be_29 e cs :=
  matches_iff check_9b110b0239be_29 e cs
example : tests check_9b110b0239be_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
