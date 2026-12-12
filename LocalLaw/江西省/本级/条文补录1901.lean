import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第七条（节选）　鼓励个人进行发明创造，申请专利。
政策表述与事项
-/
def check_a0df11f840b3_7 : Rule := ⟨"", [.encourage], .none, "个人进行发明创造，申请专利"⟩
theorem rule_a0df11f840b3_7 (e : Evidence) (cs : List Claim) :
    review check_a0df11f840b3_7 e cs = .matchesText ↔ applies check_a0df11f840b3_7 e cs :=
  matches_iff check_a0df11f840b3_7 e cs
example : tests check_a0df11f840b3_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第十三条（节选）　鼓励中医医疗机构牵头组织医疗联合体建设，建立中医医疗联合体网络。
政策表述与事项
-/
def check_6d8b49744c72_13 : Rule := ⟨"", [.encourage], .none, "中医医疗机构牵头组织医疗联合体建设，建立中医医疗联合体网络"⟩
theorem rule_6d8b49744c72_13 (e : Evidence) (cs : List Claim) :
    review check_6d8b49744c72_13 e cs = .matchesText ↔ applies check_6d8b49744c72_13 e cs :=
  matches_iff check_6d8b49744c72_13 e cs
example : tests check_6d8b49744c72_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第三十六条（节选）　鼓励中医药人员学习、研究和应用西医药及相关的科学技术，西医药和其他学科人员学习、研究和应用中医药，促进中西医结合。
政策表述与事项
-/
def check_6d8b49744c72_36 : Rule := ⟨"", [.encourage], .none, "中医药人员学习、研究和应用西医药及相关的科学技术，西医药和其他学科人员学习、研究和应用中医药，促进中西医结合"⟩
theorem rule_6d8b49744c72_36 (e : Evidence) (cs : List Claim) :
    review check_6d8b49744c72_36 e cs = .matchesText ↔ applies check_6d8b49744c72_36 e cs :=
  matches_iff check_6d8b49744c72_36 e cs
example : tests check_6d8b49744c72_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第四十六条（节选）　支持开展旴江医学流派和本省历代中医名家学术思想研究，推进名老中医药专家传承工作室建设，整理名老中医药专家临床诊疗经验和传统制药、鉴定、炮制技术。
政策表述与事项
-/
def check_6d8b49744c72_46 : Rule := ⟨"", [.support], .none, "开展旴江医学流派和本省历代中医名家学术思想研究，推进名老中医药专家传承工作室建设，整理名老中医药专家临床诊疗经验和传统制药、鉴定、炮制技术"⟩
theorem rule_6d8b49744c72_46 (e : Evidence) (cs : List Claim) :
    review check_6d8b49744c72_46 e cs = .matchesText ↔ applies check_6d8b49744c72_46 e cs :=
  matches_iff check_6d8b49744c72_46 e cs
example : tests check_6d8b49744c72_46 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第二十一条（节选）　鼓励保险机构开展中小企业贷款保证保险和信用保险业务，开发适应中小企业分散风险、补偿损失需求的保险产品，提升小型微型企业贷款保证保险和信用保险服务能力和水平。
政策表述与事项
-/
def check_b953d58365b5_21 : Rule := ⟨"", [.encourage], .none, "保险机构开展中小企业贷款保证保险和信用保险业务，开发适应中小企业分散风险、补偿损失需求的保险产品，提升小型微型企业贷款保证保险和信用保险服务能力和水平"⟩
theorem rule_b953d58365b5_21 (e : Evidence) (cs : List Claim) :
    review check_b953d58365b5_21 e cs = .matchesText ↔ applies check_b953d58365b5_21 e cs :=
  matches_iff check_b953d58365b5_21 e cs
example : tests check_b953d58365b5_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第二十三条（节选）　鼓励大型互联网企业和基础电信企业向中小企业开放计算、存储和数据资源，降低费用标准，拓宽业务应用。
政策表述与事项
-/
def check_b953d58365b5_23 : Rule := ⟨"", [.encourage], .none, "大型互联网企业和基础电信企业向中小企业开放计算、存储和数据资源，降低费用标准，拓宽业务应用"⟩
theorem rule_b953d58365b5_23 (e : Evidence) (cs : List Claim) :
    review check_b953d58365b5_23 e cs = .matchesText ↔ applies check_b953d58365b5_23 e cs :=
  matches_iff check_b953d58365b5_23 e cs
example : tests check_b953d58365b5_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第四十九条（节选）　支持高等学校、职业院校、技工院校与中小企业合作共建实习实践基地，培养企业所需人才。
政策表述与事项
-/
def check_b953d58365b5_49 : Rule := ⟨"", [.support], .none, "高等学校、职业院校、技工院校与中小企业合作共建实习实践基地，培养企业所需人才"⟩
theorem rule_b953d58365b5_49 (e : Evidence) (cs : List Claim) :
    review check_b953d58365b5_49 e cs = .matchesText ↔ applies check_b953d58365b5_49 e cs :=
  matches_iff check_b953d58365b5_49 e cs
example : tests check_b953d58365b5_49 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第五十条（节选）　支持中小企业建立首席技师、技能大师工作室，开展技能人才自主评价，培育现代产业工人队伍。
政策表述与事项
-/
def check_b953d58365b5_50 : Rule := ⟨"", [.support], .none, "中小企业建立首席技师、技能大师工作室，开展技能人才自主评价，培育现代产业工人队伍"⟩
theorem rule_b953d58365b5_50 (e : Evidence) (cs : List Claim) :
    review check_b953d58365b5_50 e cs = .matchesText ↔ applies check_b953d58365b5_50 e cs :=
  matches_iff check_b953d58365b5_50 e cs
example : tests check_b953d58365b5_50 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第五十七条（节选）　鼓励社会组织和个人向义务教育学校和依法设立的义务教育基金捐赠财产，用于发展义务教育事业。
政策表述与事项
-/
def check_2df52d3c7884_57 : Rule := ⟨"", [.encourage], .none, "社会组织和个人向义务教育学校和依法设立的义务教育基金捐赠财产，用于发展义务教育事业"⟩
theorem rule_2df52d3c7884_57 (e : Evidence) (cs : List Claim) :
    review check_2df52d3c7884_57 e cs = .matchesText ↔ applies check_2df52d3c7884_57 e cs :=
  matches_iff check_2df52d3c7884_57 e cs
example : tests check_2df52d3c7884_57 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第二十四条（节选）　鼓励支持职工学习文化科学技术和管理知识，开展文化体育活动；
政策表述与事项
-/
def check_12f2dd1ceadb_24 : Rule := ⟨"", [.encourage, .support], .none, "职工学习文化科学技术和管理知识，开展文化体育活动"⟩
theorem rule_12f2dd1ceadb_24 (e : Evidence) (cs : List Claim) :
    review check_12f2dd1ceadb_24 e cs = .matchesText ↔ applies check_12f2dd1ceadb_24 e cs :=
  matches_iff check_12f2dd1ceadb_24 e cs
example : tests check_12f2dd1ceadb_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第十条（节选）　鼓励自然人、法人和其他组织以捐赠、认领、租赁、投资、提供技术服务等方式，参与传统村落保护。
政策表述与事项
-/
def check_ec49ceb88006_10 : Rule := ⟨"", [.encourage], .none, "自然人、法人和其他组织以捐赠、认领、租赁、投资、提供技术服务等方式，参与传统村落保护"⟩
theorem rule_ec49ceb88006_10 (e : Evidence) (cs : List Claim) :
    review check_ec49ceb88006_10 e cs = .matchesText ↔ applies check_ec49ceb88006_10 e cs :=
  matches_iff check_ec49ceb88006_10 e cs
example : tests check_ec49ceb88006_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省促进散装水泥和预拌混凝土发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4bbd3573463
原文节选
第十四条（节选）　鼓励水泥生产、经营企业在农村设立散装水泥销售网点，为农村建设使用散装水泥提供有效服务，提高农村散装水泥使用率。
政策表述与事项
-/
def check_e9342f51833b_14 : Rule := ⟨"", [.encourage], .none, "水泥生产、经营企业在农村设立散装水泥销售网点，为农村建设使用散装水泥提供有效服务，提高农村散装水泥使用率"⟩
theorem rule_e9342f51833b_14 (e : Evidence) (cs : List Claim) :
    review check_e9342f51833b_14 e cs = .matchesText ↔ applies check_e9342f51833b_14 e cs :=
  matches_iff check_e9342f51833b_14 e cs
example : tests check_e9342f51833b_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文节选
第八条（节选）　鼓励企业与研究开发机构、高等院校开展产学研合作，通过多种形式联合实施科技成果转化。
政策表述与事项
-/
def check_496b06ea21d0_8 : Rule := ⟨"", [.encourage], .none, "企业与研究开发机构、高等院校开展产学研合作，通过多种形式联合实施科技成果转化"⟩
theorem rule_496b06ea21d0_8 (e : Evidence) (cs : List Claim) :
    review check_496b06ea21d0_8 e cs = .matchesText ↔ applies check_496b06ea21d0_8 e cs :=
  matches_iff check_496b06ea21d0_8 e cs
example : tests check_496b06ea21d0_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2789e8072440
原文节选
第八条（节选）　鼓励重点产业链头部企业牵头组建产业链上下游企业共同体，协同开展技术创新和产业化协作。
政策表述与事项
-/
def check_826a7469f3cf_8 : Rule := ⟨"", [.encourage], .none, "重点产业链头部企业牵头组建产业链上下游企业共同体，协同开展技术创新和产业化协作"⟩
theorem rule_826a7469f3cf_8 (e : Evidence) (cs : List Claim) :
    review check_826a7469f3cf_8 e cs = .matchesText ↔ applies check_826a7469f3cf_8 e cs :=
  matches_iff check_826a7469f3cf_8 e cs
example : tests check_826a7469f3cf_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第三十一条（节选）　鼓励和支持机关、学校、企业事业单位的文化体育设施在确保正常工作、教学、生产秩序的前提下，向公众免费或者优惠开放，并向社会公布开放的区域、服务内容、开放时间和优惠收费标准。
政策表述与事项
-/
def check_4043d8a9983f_31 : Rule := ⟨"", [.encourage, .support], .none, "机关、学校、企业事业单位的文化体育设施在确保正常工作、教学、生产秩序的前提下，向公众免费或者优惠开放，并向社会公布开放的区域、服务内容、开放时间和优惠收费标准"⟩
theorem rule_4043d8a9983f_31 (e : Evidence) (cs : List Claim) :
    review check_4043d8a9983f_31 e cs = .matchesText ↔ applies check_4043d8a9983f_31 e cs :=
  matches_iff check_4043d8a9983f_31 e cs
example : tests check_4043d8a9983f_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第三十五条（节选）　鼓励科协、社联等单位在图书馆、博物馆、美术馆、科技馆等公共文化设施和公交、地铁、机场、剧院、公园等公共场所，面向大众开展社科理论、科学技术和知识普及宣传。
政策表述与事项
-/
def check_4043d8a9983f_35 : Rule := ⟨"", [.encourage], .none, "科协、社联等单位在图书馆、博物馆、美术馆、科技馆等公共文化设施和公交、地铁、机场、剧院、公园等公共场所，面向大众开展社科理论、科学技术和知识普及宣传"⟩
theorem rule_4043d8a9983f_35 (e : Evidence) (cs : List Claim) :
    review check_4043d8a9983f_35 e cs = .matchesText ↔ applies check_4043d8a9983f_35 e cs :=
  matches_iff check_4043d8a9983f_35 e cs
example : tests check_4043d8a9983f_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第四十条（节选）　鼓励和支持公民、法人和其他组织兴建、捐建公共文化设施，通过兴办实体、资助项目、赞助活动、提供设施、捐赠产品和公益创投、公益众筹等方式参与公共文化服务活动。
政策表述与事项
-/
def check_4043d8a9983f_40 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织兴建、捐建公共文化设施，通过兴办实体、资助项目、赞助活动、提供设施、捐赠产品和公益创投、公益众筹等方式参与公共文化服务活动"⟩
theorem rule_4043d8a9983f_40 (e : Evidence) (cs : List Claim) :
    review check_4043d8a9983f_40 e cs = .matchesText ↔ applies check_4043d8a9983f_40 e cs :=
  matches_iff check_4043d8a9983f_40 e cs
example : tests check_4043d8a9983f_40 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第四十一条（节选）　鼓励和支持文化单位与高等院校、科研机构、高科技企业合作，开展文化专用装备、软件、系统的研发应用，提高公共文化服务现代传播能力，推动公共文化服务与科技融合发展。
政策表述与事项
-/
def check_4043d8a9983f_41 : Rule := ⟨"", [.encourage, .support], .none, "文化单位与高等院校、科研机构、高科技企业合作，开展文化专用装备、软件、系统的研发应用，提高公共文化服务现代传播能力，推动公共文化服务与科技融合发展"⟩
theorem rule_4043d8a9983f_41 (e : Evidence) (cs : List Claim) :
    review check_4043d8a9983f_41 e cs = .matchesText ↔ applies check_4043d8a9983f_41 e cs :=
  matches_iff check_4043d8a9983f_41 e cs
example : tests check_4043d8a9983f_41 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第四十二条（节选）　鼓励和引导社会各界开展与本行业有关的文化活动，推动社区文化、校园文化、企业文化、乡土文化、家庭文化等各类文化发展，形成全社会参与和协同推进的公共文化服务机制。
政策表述与事项
-/
def check_4043d8a9983f_42 : Rule := ⟨"", [.encourage, .guide], .none, "社会各界开展与本行业有关的文化活动，推动社区文化、校园文化、企业文化、乡土文化、家庭文化等各类文化发展，形成全社会参与和协同推进的公共文化服务机制"⟩
theorem rule_4043d8a9983f_42 (e : Evidence) (cs : List Claim) :
    review check_4043d8a9983f_42 e cs = .matchesText ↔ applies check_4043d8a9983f_42 e cs :=
  matches_iff check_4043d8a9983f_42 e cs
example : tests check_4043d8a9983f_42 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第十七条（节选）　鼓励国有经济组织、集体经济组织和个人购买农业机械，开展社会化服务。
政策表述与事项
-/
def check_da1a1e9ed21e_17 : Rule := ⟨"", [.encourage], .none, "国有经济组织、集体经济组织和个人购买农业机械，开展社会化服务"⟩
theorem rule_da1a1e9ed21e_17 (e : Evidence) (cs : List Claim) :
    review check_da1a1e9ed21e_17 e cs = .matchesText ↔ applies check_da1a1e9ed21e_17 e cs :=
  matches_iff check_da1a1e9ed21e_17 e cs
example : tests check_da1a1e9ed21e_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第三十六条（节选）　鼓励和支持保险机构开发具有针对性的保险产品，在农产品生产、加工、储藏、运输、销售和农业机械作业、造林绿化等环节，为农民专业合作社提供保险服务，增强农民专业合作社抵御风险的能力。
政策表述与事项
-/
def check_b3e0c991adfe_36 : Rule := ⟨"", [.encourage, .support], .none, "保险机构开发具有针对性的保险产品，在农产品生产、加工、储藏、运输、销售和农业机械作业、造林绿化等环节，为农民专业合作社提供保险服务，增强农民专业合作社抵御风险的能力"⟩
theorem rule_b3e0c991adfe_36 (e : Evidence) (cs : List Claim) :
    review check_b3e0c991adfe_36 e cs = .matchesText ↔ applies check_b3e0c991adfe_36 e cs :=
  matches_iff check_b3e0c991adfe_36 e cs
example : tests check_b3e0c991adfe_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1aaa655215c0b
原文节选
第十一条（节选）　鼓励经营者根据自身业务规模和面临的竞争风险，建立健全反不正当竞争内部控制制度。
政策表述与事项
-/
def check_d7b7cc1a341d_11 : Rule := ⟨"", [.encourage], .none, "经营者根据自身业务规模和面临的竞争风险，建立健全反不正当竞争内部控制制度"⟩
theorem rule_d7b7cc1a341d_11 (e : Evidence) (cs : List Claim) :
    review check_d7b7cc1a341d_11 e cs = .matchesText ↔ applies check_d7b7cc1a341d_11 e cs :=
  matches_iff check_d7b7cc1a341d_11 e cs
example : tests check_d7b7cc1a341d_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第十三条（节选）　鼓励转业军人、退伍军人、大中专毕业生和国家机关、事业单位人员按规定从事个体经营，创办私营企业，其档案管理按照国家和省有关规定办理。
政策表述与事项
-/
def check_68b5880eb965_13 : Rule := ⟨"", [.encourage], .none, "转业军人、退伍军人、大中专毕业生和国家机关、事业单位人员按规定从事个体经营，创办私营企业，其档案管理按照国家和省有关规定办理"⟩
theorem rule_68b5880eb965_13 (e : Evidence) (cs : List Claim) :
    review check_68b5880eb965_13 e cs = .matchesText ↔ applies check_68b5880eb965_13 e cs :=
  matches_iff check_68b5880eb965_13 e cs
example : tests check_68b5880eb965_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第十五条（节选）　鼓励和支持社会各界建立服务于个体私营经济发展的信用登记、信用评估、风险预警等信用制度，以及多种形式的信用担保机构，为个体工商户、私营企业融资创造条件。
政策表述与事项
-/
def check_68b5880eb965_15 : Rule := ⟨"", [.encourage, .support], .none, "社会各界建立服务于个体私营经济发展的信用登记、信用评估、风险预警等信用制度，以及多种形式的信用担保机构，为个体工商户、私营企业融资创造条件"⟩
theorem rule_68b5880eb965_15 (e : Evidence) (cs : List Claim) :
    review check_68b5880eb965_15 e cs = .matchesText ↔ applies check_68b5880eb965_15 e cs :=
  matches_iff check_68b5880eb965_15 e cs
example : tests check_68b5880eb965_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第三十四条（节选）　鼓励创新土地供应政策，推动市场主体参与城市更新活动。
政策表述与事项
-/
def check_17ff11528cde_34 : Rule := ⟨"", [.encourage], .none, "创新土地供应政策，推动市场主体参与城市更新活动"⟩
theorem rule_17ff11528cde_34 (e : Evidence) (cs : List Claim) :
    review check_17ff11528cde_34 e cs = .matchesText ↔ applies check_17ff11528cde_34 e cs :=
  matches_iff check_17ff11528cde_34 e cs
example : tests check_17ff11528cde_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第三十六条（节选）　支持城镇老旧小区、城中村改造，在不影响消防安全前提下，将居住、研发、办公、商业和公共服务等功能复合设置，建设宜居宜业生活社区。
政策表述与事项
-/
def check_17ff11528cde_36 : Rule := ⟨"", [.support], .none, "城镇老旧小区、城中村改造，在不影响消防安全前提下，将居住、研发、办公、商业和公共服务等功能复合设置，建设宜居宜业生活社区"⟩
theorem rule_17ff11528cde_36 (e : Evidence) (cs : List Claim) :
    review check_17ff11528cde_36 e cs = .matchesText ↔ applies check_17ff11528cde_36 e cs :=
  matches_iff check_17ff11528cde_36 e cs
example : tests check_17ff11528cde_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第三十五条（节选）　鼓励燃油机动车驾驶人在不影响道路通行且需停车三分钟以上的情况下熄灭发动机，减少大气污染物的排放。
政策表述与事项
-/
def check_22c0a992b1de_35 : Rule := ⟨"", [.encourage], .none, "燃油机动车驾驶人在不影响道路通行且需停车三分钟以上的情况下熄灭发动机，减少大气污染物的排放"⟩
theorem rule_22c0a992b1de_35 (e : Evidence) (cs : List Claim) :
    review check_22c0a992b1de_35 e cs = .matchesText ↔ applies check_22c0a992b1de_35 e cs :=
  matches_iff check_22c0a992b1de_35 e cs
example : tests check_22c0a992b1de_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第十三条（节选）　鼓励台湾同胞投资企业在本省依法单独或者联合科研机构、高等学校、企业设立研究开发机构，开展基础研究、前沿技术研究、关键共性技术研究和成果转移转化，联合培养研发团队和技术人才。
政策表述与事项
-/
def check_287fae14f6aa_13 : Rule := ⟨"", [.encourage], .none, "台湾同胞投资企业在本省依法单独或者联合科研机构、高等学校、企业设立研究开发机构，开展基础研究、前沿技术研究、关键共性技术研究和成果转移转化，联合培养研发团队和技术人才"⟩
theorem rule_287fae14f6aa_13 (e : Evidence) (cs : List Claim) :
    review check_287fae14f6aa_13 e cs = .matchesText ↔ applies check_287fae14f6aa_13 e cs :=
  matches_iff check_287fae14f6aa_13 e cs
example : tests check_287fae14f6aa_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第十五条（节选）　支持各类金融机构为本省台湾同胞投资提供金融服务，根据国家有关规定对台湾同胞投资者授信。
政策表述与事项
-/
def check_287fae14f6aa_15 : Rule := ⟨"", [.support], .none, "各类金融机构为本省台湾同胞投资提供金融服务，根据国家有关规定对台湾同胞投资者授信"⟩
theorem rule_287fae14f6aa_15 (e : Evidence) (cs : List Claim) :
    review check_287fae14f6aa_15 e cs = .matchesText ↔ applies check_287fae14f6aa_15 e cs :=
  matches_iff check_287fae14f6aa_15 e cs
example : tests check_287fae14f6aa_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第十七条（节选）　鼓励台湾同胞投资者申请专利、商标和著作权等知识产权的注册、登记，并依法进行知识产权评估和交易。
政策表述与事项
-/
def check_287fae14f6aa_17 : Rule := ⟨"", [.encourage], .none, "台湾同胞投资者申请专利、商标和著作权等知识产权的注册、登记，并依法进行知识产权评估和交易"⟩
theorem rule_287fae14f6aa_17 (e : Evidence) (cs : List Claim) :
    review check_287fae14f6aa_17 e cs = .matchesText ↔ applies check_287fae14f6aa_17 e cs :=
  matches_iff check_287fae14f6aa_17 e cs
example : tests check_287fae14f6aa_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第七条（节选）　鼓励妇女自尊、自信、自立、自强，运用法律维护自身合法权益。
政策表述与事项
-/
def check_59500a935225_7 : Rule := ⟨"", [.encourage], .none, "妇女自尊、自信、自立、自强，运用法律维护自身合法权益"⟩
theorem rule_59500a935225_7 (e : Evidence) (cs : List Claim) :
    review check_59500a935225_7 e cs = .matchesText ↔ applies check_59500a935225_7 e cs :=
  matches_iff check_59500a935225_7 e cs
example : tests check_59500a935225_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第四十条（节选）　倡导新时代婚恋观，保护妇女的婚姻自主权。
政策表述与事项
-/
def check_59500a935225_40 : Rule := ⟨"", [.advocate], .none, "新时代婚恋观，保护妇女的婚姻自主权"⟩
theorem rule_59500a935225_40 (e : Evidence) (cs : List Claim) :
    review check_59500a935225_40 e cs = .matchesText ↔ applies check_59500a935225_40 e cs :=
  matches_iff check_59500a935225_40 e cs
example : tests check_59500a935225_40 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第四十一条（节选）　鼓励男女双方在结婚登记前，共同进行医学检查或者相关健康体检。
政策表述与事项
-/
def check_59500a935225_41 : Rule := ⟨"", [.encourage], .none, "男女双方在结婚登记前，共同进行医学检查或者相关健康体检"⟩
theorem rule_59500a935225_41 (e : Evidence) (cs : List Claim) :
    review check_59500a935225_41 e cs = .matchesText ↔ applies check_59500a935225_41 e cs :=
  matches_iff check_59500a935225_41 e cs
example : tests check_59500a935225_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第五十条（节选）　鼓励和支持社会力量多渠道筹集资源，为生活困难的妇女提供救助帮扶。
政策表述与事项
-/
def check_59500a935225_50 : Rule := ⟨"", [.encourage, .support], .none, "社会力量多渠道筹集资源，为生活困难的妇女提供救助帮扶"⟩
theorem rule_59500a935225_50 (e : Evidence) (cs : List Claim) :
    review check_59500a935225_50 e cs = .matchesText ↔ applies check_59500a935225_50 e cs :=
  matches_iff check_59500a935225_50 e cs
example : tests check_59500a935225_50 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第十五条（节选）　各级人民政府鼓励、引导和支持归侨、侨眷依法兴办各类企业，尤其是兴办高新技术企业和社会公益事业，其合法权益受法律保护。
政策表述与事项
-/
def check_4fac66943432_15 : Rule := ⟨"各级人民政府", [.encourage, .guide, .support], .none, "归侨、侨眷依法兴办各类企业，尤其是兴办高新技术企业和社会公益事业，其合法权益受法律保护"⟩
theorem rule_4fac66943432_15 (e : Evidence) (cs : List Claim) :
    review check_4fac66943432_15 e cs = .matchesText ↔ applies check_4fac66943432_15 e cs :=
  matches_iff check_4fac66943432_15 e cs
example : tests check_4fac66943432_15 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第五十一条（节选）　鼓励公证机构、法律服务机构、专业评估机构、社会审计机构、金融机构在为慈善活动提供服务时，对相关服务收费给予优惠。
政策表述与事项
-/
def check_b7594f51f245_51 : Rule := ⟨"", [.encourage], .none, "公证机构、法律服务机构、专业评估机构、社会审计机构、金融机构在为慈善活动提供服务时，对相关服务收费给予优惠"⟩
theorem rule_b7594f51f245_51 (e : Evidence) (cs : List Claim) :
    review check_b7594f51f245_51 e cs = .matchesText ↔ applies check_b7594f51f245_51 e cs :=
  matches_iff check_b7594f51f245_51 e cs
example : tests check_b7594f51f245_51 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第五十二条（节选）　鼓励和支持慈善组织依法成立联合型、行业性组织，发挥其反映行业诉求，推动行业交流的作用，提高慈善公信力，促进慈善事业发展。
政策表述与事项
-/
def check_b7594f51f245_52 : Rule := ⟨"", [.encourage, .support], .none, "慈善组织依法成立联合型、行业性组织，发挥其反映行业诉求，推动行业交流的作用，提高慈善公信力，促进慈善事业发展"⟩
theorem rule_b7594f51f245_52 (e : Evidence) (cs : List Claim) :
    review check_b7594f51f245_52 e cs = .matchesText ↔ applies check_b7594f51f245_52 e cs :=
  matches_iff check_b7594f51f245_52 e cs
example : tests check_b7594f51f245_52 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第六十二条（节选）　鼓励经营者建立方便快捷的消费投诉处理机制，与消费者采用协商和解的方式解决消费争议。
政策表述与事项
-/
def check_35382b1984c0_62 : Rule := ⟨"", [.encourage], .none, "经营者建立方便快捷的消费投诉处理机制，与消费者采用协商和解的方式解决消费争议"⟩
theorem rule_35382b1984c0_62 (e : Evidence) (cs : List Claim) :
    review check_35382b1984c0_62 e cs = .matchesText ↔ applies check_35382b1984c0_62 e cs :=
  matches_iff check_35382b1984c0_62 e cs
example : tests check_35382b1984c0_62 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文节选
第三十七条（节选）　鼓励金融机构创新信贷产品，拓宽担保范围，提高服务效率，为节能服务机构提供项目融资等金融服务。
政策表述与事项
-/
def check_c18e0e5a40f5_37 : Rule := ⟨"", [.encourage], .none, "金融机构创新信贷产品，拓宽担保范围，提高服务效率，为节能服务机构提供项目融资等金融服务"⟩
theorem rule_c18e0e5a40f5_37 (e : Evidence) (cs : List Claim) :
    review check_c18e0e5a40f5_37 e cs = .matchesText ↔ applies check_c18e0e5a40f5_37 e cs :=
  matches_iff check_c18e0e5a40f5_37 e cs
example : tests check_c18e0e5a40f5_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第二十三条（节选）　支持少数民族公民开展具有民族特点的、健康的文化、体育活动，培养少数民族的文艺、体育人才，挖掘、继承和弘扬优秀的民族文化遗产。
政策表述与事项
-/
def check_6cb481994a2c_23 : Rule := ⟨"", [.support], .none, "少数民族公民开展具有民族特点的、健康的文化、体育活动，培养少数民族的文艺、体育人才，挖掘、继承和弘扬优秀的民族文化遗产"⟩
theorem rule_6cb481994a2c_23 (e : Evidence) (cs : List Claim) :
    review check_6cb481994a2c_23 e cs = .matchesText ↔ applies check_6cb481994a2c_23 e cs :=
  matches_iff check_6cb481994a2c_23 e cs
example : tests check_6cb481994a2c_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第十九条（节选）　鼓励创业贷款担保机构降低反担保条件或者取消反担保，为申请创业贷款担保的自主创业人员、劳动密集型小企业提供方便。
政策表述与事项
-/
def check_57e3d3b5b0ff_19 : Rule := ⟨"", [.encourage], .none, "创业贷款担保机构降低反担保条件或者取消反担保，为申请创业贷款担保的自主创业人员、劳动密集型小企业提供方便"⟩
theorem rule_57e3d3b5b0ff_19 (e : Evidence) (cs : List Claim) :
    review check_57e3d3b5b0ff_19 e cs = .matchesText ↔ applies check_57e3d3b5b0ff_19 e cs :=
  matches_iff check_57e3d3b5b0ff_19 e cs
example : tests check_57e3d3b5b0ff_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第三十八条（节选）　鼓励企业接收高等院校、职业院校和职业技能培训机构学生实习，并提供实习场所和实习指导教师。
政策表述与事项
-/
def check_57e3d3b5b0ff_38 : Rule := ⟨"", [.encourage], .none, "企业接收高等院校、职业院校和职业技能培训机构学生实习，并提供实习场所和实习指导教师"⟩
theorem rule_57e3d3b5b0ff_38 (e : Evidence) (cs : List Claim) :
    review check_57e3d3b5b0ff_38 e cs = .matchesText ↔ applies check_57e3d3b5b0ff_38 e cs :=
  matches_iff check_57e3d3b5b0ff_38 e cs
example : tests check_57e3d3b5b0ff_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第四十五条（节选）　各级人民政府鼓励和支持开展就业培训，帮助失业人员提高职业技能，增强其就业能力和创业能力。
政策表述与事项
-/
def check_57e3d3b5b0ff_45 : Rule := ⟨"各级人民政府", [.encourage, .support], .none, "开展就业培训，帮助失业人员提高职业技能，增强其就业能力和创业能力"⟩
theorem rule_57e3d3b5b0ff_45 (e : Evidence) (cs : List Claim) :
    review check_57e3d3b5b0ff_45 e cs = .matchesText ↔ applies check_57e3d3b5b0ff_45 e cs :=
  matches_iff check_57e3d3b5b0ff_45 e cs
example : tests check_57e3d3b5b0ff_45 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第四十九条（节选）　县级以上人民政府鼓励就业困难人员、进城或者返乡就业的农村劳动者参加职业技能考核鉴定机构依法实施的职业技能鉴定，对通过初次职业技能鉴定，取得职业资格证书的，按照规定给予一次性职业技能鉴定补贴。
政策表述与事项
-/
def check_57e3d3b5b0ff_49 : Rule := ⟨"县级以上人民政府", [.encourage], .none, "就业困难人员、进城或者返乡就业的农村劳动者参加职业技能考核鉴定机构依法实施的职业技能鉴定，对通过初次职业技能鉴定，取得职业资格证书的，按照规定给予一次性职业技能鉴定补贴"⟩
theorem rule_57e3d3b5b0ff_49 (e : Evidence) (cs : List Claim) :
    review check_57e3d3b5b0ff_49 e cs = .matchesText ↔ applies check_57e3d3b5b0ff_49 e cs :=
  matches_iff check_57e3d3b5b0ff_49 e cs
example : tests check_57e3d3b5b0ff_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第五十三条（节选）　鼓励机关、企业事业单位及街道社区组织等社会各方面力量，结合各自特点及需求，开发各类后勤服务岗位，安排就业困难人员就业，并按照省人民政府有关规定给予适当的岗位补贴。
政策表述与事项
-/
def check_57e3d3b5b0ff_53 : Rule := ⟨"", [.encourage], .none, "机关、企业事业单位及街道社区组织等社会各方面力量，结合各自特点及需求，开发各类后勤服务岗位，安排就业困难人员就业，并按照省人民政府有关规定给予适当的岗位补贴"⟩
theorem rule_57e3d3b5b0ff_53 (e : Evidence) (cs : List Claim) :
    review check_57e3d3b5b0ff_53 e cs = .matchesText ↔ applies check_57e3d3b5b0ff_53 e cs :=
  matches_iff check_57e3d3b5b0ff_53 e cs
example : tests check_57e3d3b5b0ff_53 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第五十三条（节选）　鼓励和支持符合条件的社会组织参加城乡网格化管理和基层社会治理工作，依法承接平安建设有关事项。
政策表述与资格
-/
def check_27be0a16f300_53 : Rule := ⟨"", [.encourage, .support], .qualification "符合条件的", "社会组织参加城乡网格化管理和基层社会治理工作，依法承接平安建设有关事项"⟩
theorem rule_27be0a16f300_53 (e : Evidence) (cs : List Claim) :
    review check_27be0a16f300_53 e cs = .matchesText ↔ applies check_27be0a16f300_53 e cs :=
  matches_iff check_27be0a16f300_53 e cs
example : tests check_27be0a16f300_53 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第七条（节选）　鼓励科技含量高、投资强度高、质量效益高、产业关联度高、具有自主知识产权的项目进入开发区，加快产业转型升级。
政策表述与事项
-/
def check_6acfc96cd556_7 : Rule := ⟨"", [.encourage], .none, "科技含量高、投资强度高、质量效益高、产业关联度高、具有自主知识产权的项目进入开发区，加快产业转型升级"⟩
theorem rule_6acfc96cd556_7 (e : Evidence) (cs : List Claim) :
    review check_6acfc96cd556_7 e cs = .matchesText ↔ applies check_6acfc96cd556_7 e cs :=
  matches_iff check_6acfc96cd556_7 e cs
example : tests check_6acfc96cd556_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第三十九条（节选）　支持在开发区内设立金融服务、资产评估、信用评级、投资咨询、知识产权交易、人力资源服务、法律服务等中介服务机构，为开发区的生产经营和创新创业活动提供优质便利服务。
政策表述与事项
-/
def check_6acfc96cd556_39 : Rule := ⟨"", [.support], .none, "在开发区内设立金融服务、资产评估、信用评级、投资咨询、知识产权交易、人力资源服务、法律服务等中介服务机构，为开发区的生产经营和创新创业活动提供优质便利服务"⟩
theorem rule_6acfc96cd556_39 (e : Evidence) (cs : List Claim) :
    review check_6acfc96cd556_39 e cs = .matchesText ↔ applies check_6acfc96cd556_39 e cs :=
  matches_iff check_6acfc96cd556_39 e cs
example : tests check_6acfc96cd556_39 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第三十三条（节选）　鼓励不具有公开募捐资格的志愿服务组织通过与具有公开募捐资格的慈善组织合作，依法开展公开募捐项目。
政策表述与事项
-/
def check_d543a621503f_33 : Rule := ⟨"", [.encourage], .none, "不具有公开募捐资格的志愿服务组织通过与具有公开募捐资格的慈善组织合作，依法开展公开募捐项目"⟩
theorem rule_d543a621503f_33 (e : Evidence) (cs : List Claim) :
    review check_d543a621503f_33 e cs = .matchesText ↔ applies check_d543a621503f_33 e cs :=
  matches_iff check_d543a621503f_33 e cs
example : tests check_d543a621503f_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第三十五条（节选）　鼓励保险机构与志愿服务组织合作，设计开发符合志愿服务特点的险种。
政策表述与事项
-/
def check_d543a621503f_35 : Rule := ⟨"", [.encourage], .none, "保险机构与志愿服务组织合作，设计开发符合志愿服务特点的险种"⟩
theorem rule_d543a621503f_35 (e : Evidence) (cs : List Claim) :
    review check_d543a621503f_35 e cs = .matchesText ↔ applies check_d543a621503f_35 e cs :=
  matches_iff check_d543a621503f_35 e cs
example : tests check_d543a621503f_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第三十八条（节选）　鼓励和支持医院、养老服务机构、儿童福利机构、救助管理机构、残疾人服务机构、法律援助机构、学校、博物馆、公共图书馆、文化馆(站)、科技馆等公共服务机构以及爱国主义教育基地设立志愿服务站点，招募志愿者提供志愿服务。
政策表述与事项
-/
def check_d543a621503f_38 : Rule := ⟨"", [.encourage, .support], .none, "医院、养老服务机构、儿童福利机构、救助管理机构、残疾人服务机构、法律援助机构、学校、博物馆、公共图书馆、文化馆(站)、科技馆等公共服务机构以及爱国主义教育基地设立志愿服务站点，招募志愿者提供志愿服务"⟩
theorem rule_d543a621503f_38 (e : Evidence) (cs : List Claim) :
    review check_d543a621503f_38 e cs = .matchesText ↔ applies check_d543a621503f_38 e cs :=
  matches_iff check_d543a621503f_38 e cs
example : tests check_d543a621503f_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第四十三条（节选）　鼓励城乡社区引进或者志愿服务组织招募社会工作者，发挥社会工作者在组织策划、项目运作、资源链接等方面的专业优势，推动志愿服务规范发展。
政策表述与事项
-/
def check_d543a621503f_43 : Rule := ⟨"", [.encourage], .none, "城乡社区引进或者志愿服务组织招募社会工作者，发挥社会工作者在组织策划、项目运作、资源链接等方面的专业优势，推动志愿服务规范发展"⟩
theorem rule_d543a621503f_43 (e : Evidence) (cs : List Claim) :
    review check_d543a621503f_43 e cs = .matchesText ↔ applies check_d543a621503f_43 e cs :=
  matches_iff check_d543a621503f_43 e cs
example : tests check_d543a621503f_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第二十八条（节选）　鼓励利用山地、江河、湖泊、温泉等资源，发展观光、度假、养生旅游。
政策表述与事项
-/
def check_d2e73a7c2a80_28 : Rule := ⟨"", [.encourage], .none, "利用山地、江河、湖泊、温泉等资源，发展观光、度假、养生旅游"⟩
theorem rule_d2e73a7c2a80_28 (e : Evidence) (cs : List Claim) :
    review check_d2e73a7c2a80_28 e cs = .matchesText ↔ applies check_d2e73a7c2a80_28 e cs :=
  matches_iff check_d2e73a7c2a80_28 e cs
example : tests check_d2e73a7c2a80_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第二十二条（节选）　鼓励有条件的影剧院、社区文化活动中心、图书馆等单位开设无障碍电影专场，举办无障碍电影日等活动。
政策表述与资格
-/
def check_5a223fca4f85_22 : Rule := ⟨"", [.encourage], .qualification "有条件的", "影剧院、社区文化活动中心、图书馆等单位开设无障碍电影专场，举办无障碍电影日等活动"⟩
theorem rule_5a223fca4f85_22 (e : Evidence) (cs : List Claim) :
    review check_5a223fca4f85_22 e cs = .matchesText ↔ applies check_5a223fca4f85_22 e cs :=
  matches_iff check_5a223fca4f85_22 e cs
example : tests check_5a223fca4f85_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第二十三条（节选）　鼓励建立、开发满足残疾人、老年人需求，并符合无障碍网站设计标准和国家信息无障碍标准的即时通讯、远程医疗、人工智能辅助诊断、学习教育、金融支付、网络购物和预约服务等领域的互联网网站、移动互联网应用程序。
政策表述与事项
-/
def check_5a223fca4f85_23 : Rule := ⟨"", [.encourage], .none, "建立、开发满足残疾人、老年人需求，并符合无障碍网站设计标准和国家信息无障碍标准的即时通讯、远程医疗、人工智能辅助诊断、学习教育、金融支付、网络购物和预约服务等领域的互联网网站、移动互联网应用程序"⟩
theorem rule_5a223fca4f85_23 (e : Evidence) (cs : List Claim) :
    review check_5a223fca4f85_23 e cs = .matchesText ↔ applies check_5a223fca4f85_23 e cs :=
  matches_iff check_5a223fca4f85_23 e cs
example : tests check_5a223fca4f85_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第三十五条（节选）　鼓励深化产教融合，创新人才培养模式，推动高等学校、职业院校与行业企业、事业单位等开展合作，通过共建实训基地、共享资源等方式，协同培养适应无障碍环境建设需求的应用型、复合型人才。
政策表述与事项
-/
def check_5a223fca4f85_35 : Rule := ⟨"", [.encourage], .none, "深化产教融合，创新人才培养模式，推动高等学校、职业院校与行业企业、事业单位等开展合作，通过共建实训基地、共享资源等方式，协同培养适应无障碍环境建设需求的应用型、复合型人才"⟩
theorem rule_5a223fca4f85_35 (e : Evidence) (cs : List Claim) :
    review check_5a223fca4f85_35 e cs = .matchesText ↔ applies check_5a223fca4f85_35 e cs :=
  matches_iff check_5a223fca4f85_35 e cs
example : tests check_5a223fca4f85_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第十一条（节选）　引导和支持未成年人参加各类积极健康的文体、社会交往等集体活动，共同参与社会公益活动。
政策表述与事项
-/
def check_83579ad42747_11 : Rule := ⟨"", [.guide, .support], .none, "未成年人参加各类积极健康的文体、社会交往等集体活动，共同参与社会公益活动"⟩
theorem rule_83579ad42747_11 (e : Evidence) (cs : List Claim) :
    review check_83579ad42747_11 e cs = .matchesText ↔ applies check_83579ad42747_11 e cs :=
  matches_iff check_83579ad42747_11 e cs
example : tests check_83579ad42747_11 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第二十六条（节选）　鼓励、支持和引导人民团体、企业事业单位、社会组织以及其他组织和个人，开展有利于未成年人健康成长的社会活动和服务。
政策表述与事项
-/
def check_83579ad42747_26 : Rule := ⟨"", [.encourage, .support, .guide], .none, "人民团体、企业事业单位、社会组织以及其他组织和个人，开展有利于未成年人健康成长的社会活动和服务"⟩
theorem rule_83579ad42747_26 (e : Evidence) (cs : List Claim) :
    review check_83579ad42747_26 e cs = .matchesText ↔ applies check_83579ad42747_26 e cs :=
  matches_iff check_83579ad42747_26 e cs
example : tests check_83579ad42747_26 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第七十八条（节选）　支持和引导社会工作专业服务机构、公益慈善类社会组织、志愿服务组织为留守未成年人、困境未成年人提供监护指导、心理疏导、行为矫治、社会融入和家庭关系调适等专业服务。
政策表述与事项
-/
def check_83579ad42747_78 : Rule := ⟨"", [.support, .guide], .none, "社会工作专业服务机构、公益慈善类社会组织、志愿服务组织为留守未成年人、困境未成年人提供监护指导、心理疏导、行为矫治、社会融入和家庭关系调适等专业服务"⟩
theorem rule_83579ad42747_78 (e : Evidence) (cs : List Claim) :
    review check_83579ad42747_78 e cs = .matchesText ↔ applies check_83579ad42747_78 e cs :=
  matches_iff check_83579ad42747_78 e cs
example : tests check_83579ad42747_78 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第十二条（节选）　鼓励林木种子企业充分利用公益性研究成果，培育具有自主知识产权的优良品种；
政策表述与事项
-/
def check_061885a49bbc_12 : Rule := ⟨"", [.encourage], .none, "林木种子企业充分利用公益性研究成果，培育具有自主知识产权的优良品种"⟩
theorem rule_061885a49bbc_12 (e : Evidence) (cs : List Claim) :
    review check_061885a49bbc_12 e cs = .matchesText ↔ applies check_061885a49bbc_12 e cs :=
  matches_iff check_061885a49bbc_12 e cs
example : tests check_061885a49bbc_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第二十七条（节选）　鼓励建立林木良种造林示范基地，推广新技术育苗和容器苗造林。
政策表述与事项
-/
def check_061885a49bbc_27 : Rule := ⟨"", [.encourage], .none, "建立林木良种造林示范基地，推广新技术育苗和容器苗造林"⟩
theorem rule_061885a49bbc_27 (e : Evidence) (cs : List Claim) :
    review check_061885a49bbc_27 e cs = .matchesText ↔ applies check_061885a49bbc_27 e cs :=
  matches_iff check_061885a49bbc_27 e cs
example : tests check_061885a49bbc_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第七条（节选）　鼓励并支持高等院校等开设标准化课程和专业，培养标准化专业人才。
政策表述与事项
-/
def check_21da0d8f9015_7 : Rule := ⟨"", [.encourage, .support], .none, "高等院校等开设标准化课程和专业，培养标准化专业人才"⟩
theorem rule_21da0d8f9015_7 (e : Evidence) (cs : List Claim) :
    review check_21da0d8f9015_7 e cs = .matchesText ↔ applies check_21da0d8f9015_7 e cs :=
  matches_iff check_21da0d8f9015_7 e cs
example : tests check_21da0d8f9015_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第四十条（节选）　鼓励企业、社会团体和其他教育、科研机构等将参与标准制定或者修订，作为岗位考核评价的重要依据。
政策表述与事项
-/
def check_21da0d8f9015_40 : Rule := ⟨"", [.encourage], .none, "企业、社会团体和其他教育、科研机构等将参与标准制定或者修订，作为岗位考核评价的重要依据"⟩
theorem rule_21da0d8f9015_40 (e : Evidence) (cs : List Claim) :
    review check_21da0d8f9015_40 e cs = .matchesText ↔ applies check_21da0d8f9015_40 e cs :=
  matches_iff check_21da0d8f9015_40 e cs
example : tests check_21da0d8f9015_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第十九条（节选）　鼓励和支持珍贵特色档案申报档案文献遗产，做好档案文献遗产保护。
政策表述与事项
-/
def check_df63097d177b_19 : Rule := ⟨"", [.encourage, .support], .none, "珍贵特色档案申报档案文献遗产，做好档案文献遗产保护"⟩
theorem rule_df63097d177b_19 (e : Evidence) (cs : List Claim) :
    review check_df63097d177b_19 e cs = .matchesText ↔ applies check_df63097d177b_19 e cs :=
  matches_iff check_df63097d177b_19 e cs
example : tests check_df63097d177b_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第四十二条（节选）　鼓励运用红色档案开展红色旅游、文化创意产品开发等活动，拓展红色档案利用途径，依托红色档案进行文艺作品的创作和传播，促进地方经济社会发展。
政策表述与事项
-/
def check_df63097d177b_42 : Rule := ⟨"", [.encourage], .none, "运用红色档案开展红色旅游、文化创意产品开发等活动，拓展红色档案利用途径，依托红色档案进行文艺作品的创作和传播，促进地方经济社会发展"⟩
theorem rule_df63097d177b_42 (e : Evidence) (cs : List Claim) :
    review check_df63097d177b_42 e cs = .matchesText ↔ applies check_df63097d177b_42 e cs :=
  matches_iff check_df63097d177b_42 e cs
example : tests check_df63097d177b_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第四十三条（节选）　鼓励跨区域共享红色档案资源，协同开展红色档案保护利用、理论研究、馆际交流、宣传教育等活动。
政策表述与事项
-/
def check_df63097d177b_43 : Rule := ⟨"", [.encourage], .none, "跨区域共享红色档案资源，协同开展红色档案保护利用、理论研究、馆际交流、宣传教育等活动"⟩
theorem rule_df63097d177b_43 (e : Evidence) (cs : List Claim) :
    review check_df63097d177b_43 e cs = .matchesText ↔ applies check_df63097d177b_43 e cs :=
  matches_iff check_df63097d177b_43 e cs
example : tests check_df63097d177b_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第四十八条（节选）　鼓励和支持机关、团体、企业事业单位以及其他组织开展数字档案室建设，提升本单位的档案信息化水平。
政策表述与事项
-/
def check_df63097d177b_48 : Rule := ⟨"", [.encourage, .support], .none, "机关、团体、企业事业单位以及其他组织开展数字档案室建设，提升本单位的档案信息化水平"⟩
theorem rule_df63097d177b_48 (e : Evidence) (cs : List Claim) :
    review check_df63097d177b_48 e cs = .matchesText ↔ applies check_df63097d177b_48 e cs :=
  matches_iff check_df63097d177b_48 e cs
example : tests check_df63097d177b_48 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第三十三条（节选）　鼓励单位和个人植树造林，建立人工商品林基地。
政策表述与事项
-/
def check_793c1186639c_33 : Rule := ⟨"", [.encourage], .none, "单位和个人植树造林，建立人工商品林基地"⟩
theorem rule_793c1186639c_33 (e : Evidence) (cs : List Claim) :
    review check_793c1186639c_33 e cs = .matchesText ↔ applies check_793c1186639c_33 e cs :=
  matches_iff check_793c1186639c_33 e cs
example : tests check_793c1186639c_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第三十八条（节选）　鼓励开展多元化、差异化的综合性生态保护补偿，按照国家和本省有关规定开展武夷山国家公园生态补偿工作。
政策表述与事项
-/
def check_48e7f3ed55fa_38 : Rule := ⟨"", [.encourage], .none, "开展多元化、差异化的综合性生态保护补偿，按照国家和本省有关规定开展武夷山国家公园生态补偿工作"⟩
theorem rule_48e7f3ed55fa_38 (e : Evidence) (cs : List Claim) :
    review check_48e7f3ed55fa_38 e cs = .matchesText ↔ applies check_48e7f3ed55fa_38 e cs :=
  matches_iff check_48e7f3ed55fa_38 e cs
example : tests check_48e7f3ed55fa_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第五条（节选）　鼓励、引导民营经济组织在推进科技创新、加快绿色发展、促进稳岗就业、投身乡村振兴、开展公益慈善、参与应急救灾等方面积极发挥作用。
政策表述与事项
-/
def check_5d38638ae8f6_5 : Rule := ⟨"", [.encourage, .guide], .none, "民营经济组织在推进科技创新、加快绿色发展、促进稳岗就业、投身乡村振兴、开展公益慈善、参与应急救灾等方面积极发挥作用"⟩
theorem rule_5d38638ae8f6_5 (e : Evidence) (cs : List Claim) :
    review check_5d38638ae8f6_5 e cs = .matchesText ↔ applies check_5d38638ae8f6_5 e cs :=
  matches_iff check_5d38638ae8f6_5 e cs
example : tests check_5d38638ae8f6_5 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第十八条（节选）　支持本省区域性股权市场建设专精特新专板、私募基金和创业投资份额转让平台，为民营经济组织科技创新提供投资融资服务。
政策表述与事项
-/
def check_5d38638ae8f6_18 : Rule := ⟨"", [.support], .none, "本省区域性股权市场建设专精特新专板、私募基金和创业投资份额转让平台，为民营经济组织科技创新提供投资融资服务"⟩
theorem rule_5d38638ae8f6_18 (e : Evidence) (cs : List Claim) :
    review check_5d38638ae8f6_18 e cs = .matchesText ↔ applies check_5d38638ae8f6_18 e cs :=
  matches_iff check_5d38638ae8f6_18 e cs
example : tests check_5d38638ae8f6_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第二十条（节选）　鼓励、支持金融机构制定融资授权清单、授信清单、尽职免责清单，优化信贷管理和风控管理；
政策表述与事项
-/
def check_5d38638ae8f6_20 : Rule := ⟨"", [.encourage, .support], .none, "金融机构制定融资授权清单、授信清单、尽职免责清单，优化信贷管理和风控管理"⟩
theorem rule_5d38638ae8f6_20 (e : Evidence) (cs : List Claim) :
    review check_5d38638ae8f6_20 e cs = .matchesText ↔ applies check_5d38638ae8f6_20 e cs :=
  matches_iff check_5d38638ae8f6_20 e cs
example : tests check_5d38638ae8f6_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文节选
第五条（节选）　鼓励集体经济组织、个人和其他组织依法投资兴建水利工程，其合法权益受法律保护。
政策表述与事项
-/
def check_1719c6a94816_5 : Rule := ⟨"", [.encourage], .none, "集体经济组织、个人和其他组织依法投资兴建水利工程，其合法权益受法律保护"⟩
theorem rule_1719c6a94816_5 (e : Evidence) (cs : List Claim) :
    review check_1719c6a94816_5 e cs = .matchesText ↔ applies check_1719c6a94816_5 e cs :=
  matches_iff check_1719c6a94816_5 e cs
example : tests check_1719c6a94816_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第六条（节选）　鼓励渔业科学技术研究和应用，推广先进技术和优良品种，提高渔业科学技术水平。
政策表述与事项
-/
def check_1aa3b7c3a431_6 : Rule := ⟨"", [.encourage], .none, "渔业科学技术研究和应用，推广先进技术和优良品种，提高渔业科学技术水平"⟩
theorem rule_1aa3b7c3a431_6 (e : Evidence) (cs : List Claim) :
    review check_1aa3b7c3a431_6 e cs = .matchesText ↔ applies check_1aa3b7c3a431_6 e cs :=
  matches_iff check_1aa3b7c3a431_6 e cs
example : tests check_1aa3b7c3a431_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第二十四条（节选）　鼓励湖泊内的船舶使用清洁能源，减少水体污染。
政策表述与事项
-/
def check_9fd83f97aa05_24 : Rule := ⟨"", [.encourage], .none, "湖泊内的船舶使用清洁能源，减少水体污染"⟩
theorem rule_9fd83f97aa05_24 (e : Evidence) (cs : List Claim) :
    review check_9fd83f97aa05_24 e cs = .matchesText ↔ applies check_9fd83f97aa05_24 e cs :=
  matches_iff check_9fd83f97aa05_24 e cs
example : tests check_9fd83f97aa05_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第八条（节选）　倡导全社会践行低碳绿色生活方式，养成生活垃圾分类习惯。
政策表述与事项
-/
def check_65e1f07e5d9b_8 : Rule := ⟨"", [.advocate], .none, "全社会践行低碳绿色生活方式，养成生活垃圾分类习惯"⟩
theorem rule_65e1f07e5d9b_8 (e : Evidence) (cs : List Claim) :
    review check_65e1f07e5d9b_8 e cs = .matchesText ↔ applies check_65e1f07e5d9b_8 e cs :=
  matches_iff check_65e1f07e5d9b_8 e cs
example : tests check_65e1f07e5d9b_8 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第十条（节选）　鼓励和支持在生活垃圾减量化、资源化、无害化等方面，开展新技术、新工艺、新材料、新装备的研究开发和科技创新。
政策表述与事项
-/
def check_65e1f07e5d9b_10 : Rule := ⟨"", [.encourage, .support], .none, "在生活垃圾减量化、资源化、无害化等方面，开展新技术、新工艺、新材料、新装备的研究开发和科技创新"⟩
theorem rule_65e1f07e5d9b_10 (e : Evidence) (cs : List Claim) :
    review check_65e1f07e5d9b_10 e cs = .matchesText ↔ applies check_65e1f07e5d9b_10 e cs :=
  matches_iff check_65e1f07e5d9b_10 e cs
example : tests check_65e1f07e5d9b_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第三十八条（节选）　鼓励商品零售场所开办单位、物业服务人、再生资源回收经营者就地设立便民回收点，提高回收效率。
政策表述与事项
-/
def check_65e1f07e5d9b_38 : Rule := ⟨"", [.encourage], .none, "商品零售场所开办单位、物业服务人、再生资源回收经营者就地设立便民回收点，提高回收效率"⟩
theorem rule_65e1f07e5d9b_38 (e : Evidence) (cs : List Claim) :
    review check_65e1f07e5d9b_38 e cs = .matchesText ↔ applies check_65e1f07e5d9b_38 e cs :=
  matches_iff check_65e1f07e5d9b_38 e cs
example : tests check_65e1f07e5d9b_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第十九条（节选）　鼓励高技术、高成长、高附加值企业开展内部创业，孵化科技型中小企业和高新技术企业。
政策表述与事项
-/
def check_c0971a342a03_19 : Rule := ⟨"", [.encourage], .none, "高技术、高成长、高附加值企业开展内部创业，孵化科技型中小企业和高新技术企业"⟩
theorem rule_c0971a342a03_19 (e : Evidence) (cs : List Claim) :
    review check_c0971a342a03_19 e cs = .matchesText ↔ applies check_c0971a342a03_19 e cs :=
  matches_iff check_c0971a342a03_19 e cs
example : tests check_c0971a342a03_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第二十三条（节选）　支持高等学校建设一流大学和一流学科，加强基础学科建设和基础研究人才培养。
政策表述与事项
-/
def check_c0971a342a03_23 : Rule := ⟨"", [.support], .none, "高等学校建设一流大学和一流学科，加强基础学科建设和基础研究人才培养"⟩
theorem rule_c0971a342a03_23 (e : Evidence) (cs : List Claim) :
    review check_c0971a342a03_23 e cs = .matchesText ↔ applies check_c0971a342a03_23 e cs :=
  matches_iff check_c0971a342a03_23 e cs
example : tests check_c0971a342a03_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第二十四条（节选）　鼓励企业、科学技术研究开发机构、高等学校和其他组织按照市场机制联合组建研究开发平台、技术创新联盟、创新联合体等，协同推进研究开发与科技成果转化，提高科技成果转移转化成效。
政策表述与事项
-/
def check_c0971a342a03_24 : Rule := ⟨"", [.encourage], .none, "企业、科学技术研究开发机构、高等学校和其他组织按照市场机制联合组建研究开发平台、技术创新联盟、创新联合体等，协同推进研究开发与科技成果转化，提高科技成果转移转化成效"⟩
theorem rule_c0971a342a03_24 (e : Evidence) (cs : List Claim) :
    review check_c0971a342a03_24 e cs = .matchesText ↔ applies check_c0971a342a03_24 e cs :=
  matches_iff check_c0971a342a03_24 e cs
example : tests check_c0971a342a03_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第四十五条（节选）　鼓励和支持有条件的地方结合产业优势，创建各具特色的科创城，推动科技创新资源向科创城集聚，发挥集聚效应。
政策表述与资格
-/
def check_c0971a342a03_45 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "地方结合产业优势，创建各具特色的科创城，推动科技创新资源向科创城集聚，发挥集聚效应"⟩
theorem rule_c0971a342a03_45 (e : Evidence) (cs : List Claim) :
    review check_c0971a342a03_45 e cs = .matchesText ↔ applies check_c0971a342a03_45 e cs :=
  matches_iff check_c0971a342a03_45 e cs
example : tests check_c0971a342a03_45 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文节选
第十九条（节选）　倡导全社会尊重、关心应急救援人员，维护其合法权益和职业尊严。
政策表述与事项
-/
def check_1732def05704_19 : Rule := ⟨"", [.advocate], .none, "全社会尊重、关心应急救援人员，维护其合法权益和职业尊严"⟩
theorem rule_1732def05704_19 (e : Evidence) (cs : List Claim) :
    review check_1732def05704_19 e cs = .matchesText ↔ applies check_1732def05704_19 e cs :=
  matches_iff check_1732def05704_19 e cs
example : tests check_1732def05704_19 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第十一条（节选）　鼓励应用公路客运联网售票系统售票，逐步与铁路、民航、水运等售票系统对接，推进联程联运和一票制服务。
政策表述与事项
-/
def check_27675f8628bd_11 : Rule := ⟨"", [.encourage], .none, "应用公路客运联网售票系统售票，逐步与铁路、民航、水运等售票系统对接，推进联程联运和一票制服务"⟩
theorem rule_27675f8628bd_11 (e : Evidence) (cs : List Claim) :
    review check_27675f8628bd_11 e cs = .matchesText ↔ applies check_27675f8628bd_11 e cs :=
  matches_iff check_27675f8628bd_11 e cs
example : tests check_27675f8628bd_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第五条（节选）　鼓励和支持邮政企业、快递企业发展快递业务，以满足社会各方面的需要。
政策表述与事项
-/
def check_16f0dc247c9c_5 : Rule := ⟨"", [.encourage, .support], .none, "邮政企业、快递企业发展快递业务，以满足社会各方面的需要"⟩
theorem rule_16f0dc247c9c_5 (e : Evidence) (cs : List Claim) :
    review check_16f0dc247c9c_5 e cs = .matchesText ↔ applies check_16f0dc247c9c_5 e cs :=
  matches_iff check_16f0dc247c9c_5 e cs
example : tests check_16f0dc247c9c_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第八条（节选）　鼓励和支持公民、法人和其他组织参与非物质文化遗产保护、保存工作，捐赠资金以及与非物质文化遗产相关的实物、资料。
政策表述与事项
-/
def check_116bace29055_8 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织参与非物质文化遗产保护、保存工作，捐赠资金以及与非物质文化遗产相关的实物、资料"⟩
theorem rule_116bace29055_8 (e : Evidence) (cs : List Claim) :
    review check_116bace29055_8 e cs = .matchesText ↔ applies check_116bace29055_8 e cs :=
  matches_iff check_116bace29055_8 e cs
example : tests check_116bace29055_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第四十二条（节选）　鼓励和支持依法开展非物质文化遗产代表性项目对外合作与交流，提高非物质文化遗产的影响力，弘扬中华民族优秀传统文化。
政策表述与事项
-/
def check_116bace29055_42 : Rule := ⟨"", [.encourage, .support], .none, "依法开展非物质文化遗产代表性项目对外合作与交流，提高非物质文化遗产的影响力，弘扬中华民族优秀传统文化"⟩
theorem rule_116bace29055_42 (e : Evidence) (cs : List Claim) :
    review check_116bace29055_42 e cs = .matchesText ↔ applies check_116bace29055_42 e cs :=
  matches_iff check_116bace29055_42 e cs
example : tests check_116bace29055_42 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第四十三条（节选）　鼓励和支持以弘扬优秀非物质文化遗产为目的的艺术创作、表演和展示，开展优秀非物质文化遗产原始文献、典籍、资料的整理、翻译、出版和研究工作。
政策表述与事项
-/
def check_116bace29055_43 : Rule := ⟨"", [.encourage, .support], .none, "以弘扬优秀非物质文化遗产为目的的艺术创作、表演和展示，开展优秀非物质文化遗产原始文献、典籍、资料的整理、翻译、出版和研究工作"⟩
theorem rule_116bace29055_43 (e : Evidence) (cs : List Claim) :
    review check_116bace29055_43 e cs = .matchesText ↔ applies check_116bace29055_43 e cs :=
  matches_iff check_116bace29055_43 e cs
example : tests check_116bace29055_43 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第四十四条（节选）　鼓励有条件的文化生态保护区在保持非物质文化遗产真实性、整体性和传承性的基础上，依托文化生态保护区中独具特色的文化生态资源，发展符合其特色的旅游活动。
政策表述与资格
-/
def check_116bace29055_44 : Rule := ⟨"", [.encourage], .qualification "有条件的", "文化生态保护区在保持非物质文化遗产真实性、整体性和传承性的基础上，依托文化生态保护区中独具特色的文化生态资源，发展符合其特色的旅游活动"⟩
theorem rule_116bace29055_44 (e : Evidence) (cs : List Claim) :
    review check_116bace29055_44 e cs = .matchesText ↔ applies check_116bace29055_44 e cs :=
  matches_iff check_116bace29055_44 e cs
example : tests check_116bace29055_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第四十五条（节选）　鼓励和支持代表性传承人和保护单位利用现代科技、工艺或者艺术手段，在不影响非物质文化遗产真实性和完整性的前提下，对其进行创新。
政策表述与事项
-/
def check_116bace29055_45 : Rule := ⟨"", [.encourage, .support], .none, "代表性传承人和保护单位利用现代科技、工艺或者艺术手段，在不影响非物质文化遗产真实性和完整性的前提下，对其进行创新"⟩
theorem rule_116bace29055_45 (e : Evidence) (cs : List Claim) :
    review check_116bace29055_45 e cs = .matchesText ↔ applies check_116bace29055_45 e cs :=
  matches_iff check_116bace29055_45 e cs
example : tests check_116bace29055_45 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第三十二条（节选）　鼓励发展低能耗、高附加值的高新技术产业，控制高耗能、高污染、资源性项目；
政策表述与事项
-/
def check_ec50cc93b5b7_32 : Rule := ⟨"", [.encourage], .none, "发展低能耗、高附加值的高新技术产业，控制高耗能、高污染、资源性项目"⟩
theorem rule_ec50cc93b5b7_32 (e : Evidence) (cs : List Claim) :
    review check_ec50cc93b5b7_32 e cs = .matchesText ↔ applies check_ec50cc93b5b7_32 e cs :=
  matches_iff check_ec50cc93b5b7_32 e cs
example : tests check_ec50cc93b5b7_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第四十条（节选）　鼓励排污者削减污染物排放，降低污染治理成本。
政策表述与事项
-/
def check_ec50cc93b5b7_40 : Rule := ⟨"", [.encourage], .none, "排污者削减污染物排放，降低污染治理成本"⟩
theorem rule_ec50cc93b5b7_40 (e : Evidence) (cs : List Claim) :
    review check_ec50cc93b5b7_40 e cs = .matchesText ↔ applies check_ec50cc93b5b7_40 e cs :=
  matches_iff check_ec50cc93b5b7_40 e cs
example : tests check_ec50cc93b5b7_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
