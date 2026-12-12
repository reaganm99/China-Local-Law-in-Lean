import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第三十条（节选）　鼓励集中建设堆肥场，有效处理农村养殖粪污、过剩秸秆、蔬果菜叶和生活垃圾中的可堆肥物，实现垃圾减量化、资源化利用。
政策表述与事项
-/
def check_e42f7b6b9aee_30 : Rule := ⟨"", [.encourage], .none, "集中建设堆肥场，有效处理农村养殖粪污、过剩秸秆、蔬果菜叶和生活垃圾中的可堆肥物，实现垃圾减量化、资源化利用"⟩
theorem rule_e42f7b6b9aee_30 (e : Evidence) (cs : List Claim) :
    review check_e42f7b6b9aee_30 e cs = .matchesText ↔ applies check_e42f7b6b9aee_30 e cs :=
  matches_iff check_e42f7b6b9aee_30 e cs
example : tests check_e42f7b6b9aee_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市代县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913
原文节选
第二十一条（节选）　鼓励高等院校、科研机构开展代县历史文化名城的科学研究，挖掘和丰富代县历史文化名城的文化底蕴，提升文化品质，展示城市历史文化。
政策表述与事项
-/
def check_726f3aaf580b_21 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构开展代县历史文化名城的科学研究，挖掘和丰富代县历史文化名城的文化底蕴，提升文化品质，展示城市历史文化"⟩
theorem rule_726f3aaf580b_21 (e : Evidence) (cs : List Claim) :
    review check_726f3aaf580b_21 e cs = .matchesText ↔ applies check_726f3aaf580b_21 e cs :=
  matches_iff check_726f3aaf580b_21 e cs
example : tests check_726f3aaf580b_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市佛光寺文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196af1c1171156d
原文节选
第七条（节选）　鼓励群众性自治组织、志愿者等开展佛光寺文化景观遗产保护利用传承宣传活动，增强佛光寺文化景观保护的公众保护意识。
政策表述与事项
-/
def check_77e73790b1e4_7 : Rule := ⟨"", [.encourage], .none, "群众性自治组织、志愿者等开展佛光寺文化景观遗产保护利用传承宣传活动，增强佛光寺文化景观保护的公众保护意识"⟩
theorem rule_77e73790b1e4_7 (e : Evidence) (cs : List Claim) :
    review check_77e73790b1e4_7 e cs = .matchesText ↔ applies check_77e73790b1e4_7 e cs :=
  matches_iff check_77e73790b1e4_7 e cs
example : tests check_77e73790b1e4_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市有机旱作农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f
原文节选
第十一条（节选）　鼓励和支持有机旱作农业生产经营主体使用和推广适合有机旱作的轻简化、标准化栽培技术，提高有机旱作农业生产效率。
政策表述与事项
-/
def check_f9ee8a9e03da_11 : Rule := ⟨"", [.encourage, .support], .none, "有机旱作农业生产经营主体使用和推广适合有机旱作的轻简化、标准化栽培技术，提高有机旱作农业生产效率"⟩
theorem rule_f9ee8a9e03da_11 (e : Evidence) (cs : List Claim) :
    review check_f9ee8a9e03da_11 e cs = .matchesText ↔ applies check_f9ee8a9e03da_11 e cs :=
  matches_iff check_f9ee8a9e03da_11 e cs
example : tests check_f9ee8a9e03da_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市有机旱作农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f
原文节选
第十五条（节选）　鼓励和支持农业生产经营主体开展特优农产品的精深加工，开发功能类、即食类、休闲类等高附加值产品，延长有机旱作农产品加工产业链条。
政策表述与事项
-/
def check_f9ee8a9e03da_15 : Rule := ⟨"", [.encourage, .support], .none, "农业生产经营主体开展特优农产品的精深加工，开发功能类、即食类、休闲类等高附加值产品，延长有机旱作农产品加工产业链条"⟩
theorem rule_f9ee8a9e03da_15 (e : Evidence) (cs : List Claim) :
    review check_f9ee8a9e03da_15 e cs = .matchesText ↔ applies check_f9ee8a9e03da_15 e cs :=
  matches_iff check_f9ee8a9e03da_15 e cs
example : tests check_f9ee8a9e03da_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市有机旱作农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f
原文节选
第十六条（节选）　鼓励和支持农业生产经营主体开展企业品牌和产品品牌创建，申请绿色食品、有机农产品和农产品地理标志的认证。
政策表述与事项
-/
def check_f9ee8a9e03da_16 : Rule := ⟨"", [.encourage, .support], .none, "农业生产经营主体开展企业品牌和产品品牌创建，申请绿色食品、有机农产品和农产品地理标志的认证"⟩
theorem rule_f9ee8a9e03da_16 (e : Evidence) (cs : List Claim) :
    review check_f9ee8a9e03da_16 e cs = .matchesText ↔ applies check_f9ee8a9e03da_16 e cs :=
  matches_iff check_f9ee8a9e03da_16 e cs
example : tests check_f9ee8a9e03da_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市杂粮产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0
原文节选
第十六条（节选）　鼓励保险机构开展地方特色农产品保险试点和特色险种业务，提升农业抵御风险能力。
政策表述与事项
-/
def check_b000d7eace51_16 : Rule := ⟨"", [.encourage], .none, "保险机构开展地方特色农产品保险试点和特色险种业务，提升农业抵御风险能力"⟩
theorem rule_b000d7eace51_16 (e : Evidence) (cs : List Claim) :
    review check_b000d7eace51_16 e cs = .matchesText ↔ applies check_b000d7eace51_16 e cs :=
  matches_iff check_b000d7eace51_16 e cs
example : tests check_b000d7eace51_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市杂粮产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0
原文节选
第二十三条（节选）　鼓励、支持杂粮文化挖掘、整理和传播，加强杂粮文化对外宣传与交流，推进杂粮文化和杂粮产业融合发展。
政策表述与事项
-/
def check_b000d7eace51_23 : Rule := ⟨"", [.encourage, .support], .none, "杂粮文化挖掘、整理和传播，加强杂粮文化对外宣传与交流，推进杂粮文化和杂粮产业融合发展"⟩
theorem rule_b000d7eace51_23 (e : Evidence) (cs : List Claim) :
    review check_b000d7eace51_23 e cs = .matchesText ↔ applies check_b000d7eace51_23 e cs :=
  matches_iff check_b000d7eace51_23 e cs
example : tests check_b000d7eace51_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第十二条（节选）　鼓励法兰企业发展智能制造，推进制造技术突破，开展装备联网，关键工序数控化改造。
政策表述与事项
-/
def check_30a8bf37de5d_12 : Rule := ⟨"", [.encourage], .none, "法兰企业发展智能制造，推进制造技术突破，开展装备联网，关键工序数控化改造"⟩
theorem rule_30a8bf37de5d_12 (e : Evidence) (cs : List Claim) :
    review check_30a8bf37de5d_12 e cs = .matchesText ↔ applies check_30a8bf37de5d_12 e cs :=
  matches_iff check_30a8bf37de5d_12 e cs
example : tests check_30a8bf37de5d_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第十八条（节选）　支持法兰产业大型企业与产业链上下游中小微企业组建创新联合体，开展产业共性技术研发和关键核心技术攻关，构建协同创新、资源共享、融合发展的产业生态。
政策表述与事项
-/
def check_30a8bf37de5d_18 : Rule := ⟨"", [.support], .none, "法兰产业大型企业与产业链上下游中小微企业组建创新联合体，开展产业共性技术研发和关键核心技术攻关，构建协同创新、资源共享、融合发展的产业生态"⟩
theorem rule_30a8bf37de5d_18 (e : Evidence) (cs : List Claim) :
    review check_30a8bf37de5d_18 e cs = .matchesText ↔ applies check_30a8bf37de5d_18 e cs :=
  matches_iff check_30a8bf37de5d_18 e cs
example : tests check_30a8bf37de5d_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第二十条（节选）　鼓励法兰企业开发新技术、新产品、新服务，推动首台（套）重大技术装备、首批次材料、首版次软件等示范应用。
政策表述与事项
-/
def check_30a8bf37de5d_20 : Rule := ⟨"", [.encourage], .none, "法兰企业开发新技术、新产品、新服务，推动首台（套）重大技术装备、首批次材料、首版次软件等示范应用"⟩
theorem rule_30a8bf37de5d_20 (e : Evidence) (cs : List Claim) :
    review check_30a8bf37de5d_20 e cs = .matchesText ↔ applies check_30a8bf37de5d_20 e cs :=
  matches_iff check_30a8bf37de5d_20 e cs
example : tests check_30a8bf37de5d_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第二十三条（节选）　鼓励法兰企业实施品牌提升工程，发展品牌文化，培育产业、企业、产品品牌，加强知名品牌培育和宣传推介。
政策表述与事项
-/
def check_30a8bf37de5d_23 : Rule := ⟨"", [.encourage], .none, "法兰企业实施品牌提升工程，发展品牌文化，培育产业、企业、产品品牌，加强知名品牌培育和宣传推介"⟩
theorem rule_30a8bf37de5d_23 (e : Evidence) (cs : List Claim) :
    review check_30a8bf37de5d_23 e cs = .matchesText ↔ applies check_30a8bf37de5d_23 e cs :=
  matches_iff check_30a8bf37de5d_23 e cs
example : tests check_30a8bf37de5d_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第二十四条（节选）　鼓励法兰企业完善公司法人治理，提升管理效率和管理水平。
政策表述与事项
-/
def check_30a8bf37de5d_24 : Rule := ⟨"", [.encourage], .none, "法兰企业完善公司法人治理，提升管理效率和管理水平"⟩
theorem rule_30a8bf37de5d_24 (e : Evidence) (cs : List Claim) :
    review check_30a8bf37de5d_24 e cs = .matchesText ↔ applies check_30a8bf37de5d_24 e cs :=
  matches_iff check_30a8bf37de5d_24 e cs
example : tests check_30a8bf37de5d_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第二十六条（节选）　支持企业依托职业院校开展补贴性职业技能培训，完善产教融合的人才培育模式。
政策表述与事项
-/
def check_30a8bf37de5d_26 : Rule := ⟨"", [.support], .none, "企业依托职业院校开展补贴性职业技能培训，完善产教融合的人才培育模式"⟩
theorem rule_30a8bf37de5d_26 (e : Evidence) (cs : List Claim) :
    review check_30a8bf37de5d_26 e cs = .matchesText ↔ applies check_30a8bf37de5d_26 e cs :=
  matches_iff check_30a8bf37de5d_26 e cs
example : tests check_30a8bf37de5d_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第三十条（节选）　支持法兰企业申报进出口经营权，扩大进出口规模。
政策表述与事项
-/
def check_30a8bf37de5d_30 : Rule := ⟨"", [.support], .none, "法兰企业申报进出口经营权，扩大进出口规模"⟩
theorem rule_30a8bf37de5d_30 (e : Evidence) (cs : List Claim) :
    review check_30a8bf37de5d_30 e cs = .matchesText ↔ applies check_30a8bf37de5d_30 e cs :=
  matches_iff check_30a8bf37de5d_30 e cs
example : tests check_30a8bf37de5d_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第十四条（节选）　鼓励温泉康养经营者依托温泉资源的水质特性、微量元素构成等条件，开发针对不同康养需求和消费群体的多元化衍生产品。
政策表述与事项
-/
def check_f3026c79a05e_14 : Rule := ⟨"", [.encourage], .none, "温泉康养经营者依托温泉资源的水质特性、微量元素构成等条件，开发针对不同康养需求和消费群体的多元化衍生产品"⟩
theorem rule_f3026c79a05e_14 (e : Evidence) (cs : List Claim) :
    review check_f3026c79a05e_14 e cs = .matchesText ↔ applies check_f3026c79a05e_14 e cs :=
  matches_iff check_f3026c79a05e_14 e cs
example : tests check_f3026c79a05e_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第十八条（节选）　鼓励采用低碳环保技术，建设生态型设施，推广绿色能源和循环利用模式。
政策表述与事项
-/
def check_f3026c79a05e_18 : Rule := ⟨"", [.encourage], .none, "采用低碳环保技术，建设生态型设施，推广绿色能源和循环利用模式"⟩
theorem rule_f3026c79a05e_18 (e : Evidence) (cs : List Claim) :
    review check_f3026c79a05e_18 e cs = .matchesText ↔ applies check_f3026c79a05e_18 e cs :=
  matches_iff check_f3026c79a05e_18 e cs
example : tests check_f3026c79a05e_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第二十六条（节选）　鼓励和支持社会资本参与温泉地产综合体项目开发，打造融合温泉康养、旅居休闲、体育赛事、商业服务等多功能于一体的综合性社区。
政策表述与事项
-/
def check_f3026c79a05e_26 : Rule := ⟨"", [.encourage, .support], .none, "社会资本参与温泉地产综合体项目开发，打造融合温泉康养、旅居休闲、体育赛事、商业服务等多功能于一体的综合性社区"⟩
theorem rule_f3026c79a05e_26 (e : Evidence) (cs : List Claim) :
    review check_f3026c79a05e_26 e cs = .matchesText ↔ applies check_f3026c79a05e_26 e cs :=
  matches_iff check_f3026c79a05e_26 e cs
example : tests check_f3026c79a05e_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第二十七条（节选）　鼓励温泉康养企业引入医疗机构，开发慢性疾病治疗、康复理疗、休闲养生等系列服务，建立覆盖全龄人群，适配多元需求的专业化温泉康养理疗体系。
政策表述与事项
-/
def check_f3026c79a05e_27 : Rule := ⟨"", [.encourage], .none, "温泉康养企业引入医疗机构，开发慢性疾病治疗、康复理疗、休闲养生等系列服务，建立覆盖全龄人群，适配多元需求的专业化温泉康养理疗体系"⟩
theorem rule_f3026c79a05e_27 (e : Evidence) (cs : List Claim) :
    review check_f3026c79a05e_27 e cs = .matchesText ↔ applies check_f3026c79a05e_27 e cs :=
  matches_iff check_f3026c79a05e_27 e cs
example : tests check_f3026c79a05e_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第二十八条（节选）　鼓励温泉康养企业开发温泉养生、健康管理、康养保健等具有适老化功能的产品和服务，建设配套完善的温泉养老服务体系。
政策表述与事项
-/
def check_f3026c79a05e_28 : Rule := ⟨"", [.encourage], .none, "温泉康养企业开发温泉养生、健康管理、康养保健等具有适老化功能的产品和服务，建设配套完善的温泉养老服务体系"⟩
theorem rule_f3026c79a05e_28 (e : Evidence) (cs : List Claim) :
    review check_f3026c79a05e_28 e cs = .matchesText ↔ applies check_f3026c79a05e_28 e cs :=
  matches_iff check_f3026c79a05e_28 e cs
example : tests check_f3026c79a05e_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第二十九条（节选）　鼓励温泉康养企业加强技术研发，积极引进国内外先进管理技术和经验，通过标准化、数字化手段实现产品和服务全流程管控。
政策表述与事项
-/
def check_f3026c79a05e_29 : Rule := ⟨"", [.encourage], .none, "温泉康养企业加强技术研发，积极引进国内外先进管理技术和经验，通过标准化、数字化手段实现产品和服务全流程管控"⟩
theorem rule_f3026c79a05e_29 (e : Evidence) (cs : List Claim) :
    review check_f3026c79a05e_29 e cs = .matchesText ↔ applies check_f3026c79a05e_29 e cs :=
  matches_iff check_f3026c79a05e_29 e cs
example : tests check_f3026c79a05e_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第三十条（节选）　鼓励温泉康养企业主动适配职工疗休养需求，申请纳入职工疗休养定点机构。
政策表述与事项
-/
def check_f3026c79a05e_30 : Rule := ⟨"", [.encourage], .none, "温泉康养企业主动适配职工疗休养需求，申请纳入职工疗休养定点机构"⟩
theorem rule_f3026c79a05e_30 (e : Evidence) (cs : List Claim) :
    review check_f3026c79a05e_30 e cs = .matchesText ↔ applies check_f3026c79a05e_30 e cs :=
  matches_iff check_f3026c79a05e_30 e cs
example : tests check_f3026c79a05e_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第三十一条（节选）　鼓励和支持高等院校、职业培训机构和温泉康养企业开展产学研合作，培养温泉康养产业专业人才，联合开展温泉康养专项研究，促进科技成果转化。
政策表述与事项
-/
def check_f3026c79a05e_31 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、职业培训机构和温泉康养企业开展产学研合作，培养温泉康养产业专业人才，联合开展温泉康养专项研究，促进科技成果转化"⟩
theorem rule_f3026c79a05e_31 (e : Evidence) (cs : List Claim) :
    review check_f3026c79a05e_31 e cs = .matchesText ↔ applies check_f3026c79a05e_31 e cs :=
  matches_iff check_f3026c79a05e_31 e cs
example : tests check_f3026c79a05e_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市黄酒产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5
原文节选
第十二条（节选）　支持黄酒生产企业参与制定具有国际国内先进水平的行业标准，按照统一的标准组织生产。
政策表述与事项
-/
def check_c7661b942355_12 : Rule := ⟨"", [.support], .none, "黄酒生产企业参与制定具有国际国内先进水平的行业标准，按照统一的标准组织生产"⟩
theorem rule_c7661b942355_12 (e : Evidence) (cs : List Claim) :
    review check_c7661b942355_12 e cs = .matchesText ↔ applies check_c7661b942355_12 e cs :=
  matches_iff check_c7661b942355_12 e cs
example : tests check_c7661b942355_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市黄酒产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5
原文节选
第十三条（节选）　鼓励黄酒生产企业研发适应不同消费需求的新型黄酒和功能性黄酒，开发黄酒衍生产品，加快新包装材料、新包装容器在黄酒包装上的应用和形象上的塑造，推进黄酒产品多样化发展和品质化提升，拓展消费群体和消费区域。
政策表述与事项
-/
def check_c7661b942355_13 : Rule := ⟨"", [.encourage], .none, "黄酒生产企业研发适应不同消费需求的新型黄酒和功能性黄酒，开发黄酒衍生产品，加快新包装材料、新包装容器在黄酒包装上的应用和形象上的塑造，推进黄酒产品多样化发展和品质化提升，拓展消费群体和消费区域"⟩
theorem rule_c7661b942355_13 (e : Evidence) (cs : List Claim) :
    review check_c7661b942355_13 e cs = .matchesText ↔ applies check_c7661b942355_13 e cs :=
  matches_iff check_c7661b942355_13 e cs
example : tests check_c7661b942355_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市黄酒产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5
原文节选
第十五条（节选）　鼓励黄酒生产企业和经营者创新营销理念，探索新型营销模式，完善营销网络，拓展销售渠道，扩大市场份额。
政策表述与事项
-/
def check_c7661b942355_15 : Rule := ⟨"", [.encourage], .none, "黄酒生产企业和经营者创新营销理念，探索新型营销模式，完善营销网络，拓展销售渠道，扩大市场份额"⟩
theorem rule_c7661b942355_15 (e : Evidence) (cs : List Claim) :
    review check_c7661b942355_15 e cs = .matchesText ↔ applies check_c7661b942355_15 e cs :=
  matches_iff check_c7661b942355_15 e cs
example : tests check_c7661b942355_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市黄酒产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5
原文节选
第十六条（节选）　鼓励黄酒生产企业和经营者、行业协会设立黄酒品鉴馆、旗舰店，推进连锁经营、物流配送、电商平台、链接超市、现代会展等经营形态发展。
政策表述与事项
-/
def check_c7661b942355_16 : Rule := ⟨"", [.encourage], .none, "黄酒生产企业和经营者、行业协会设立黄酒品鉴馆、旗舰店，推进连锁经营、物流配送、电商平台、链接超市、现代会展等经营形态发展"⟩
theorem rule_c7661b942355_16 (e : Evidence) (cs : List Claim) :
    review check_c7661b942355_16 e cs = .matchesText ↔ applies check_c7661b942355_16 e cs :=
  matches_iff check_c7661b942355_16 e cs
example : tests check_c7661b942355_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市黄酒产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5
原文节选
第二十三条（节选）　鼓励黄酒生产企业申报绿色有机产品和地理标志农产品认证以及名牌产品、生态原产地保护产品的认定，开发优质、特色、高端产品，打造黄酒产品品牌和企业品牌。
政策表述与事项
-/
def check_c7661b942355_23 : Rule := ⟨"", [.encourage], .none, "黄酒生产企业申报绿色有机产品和地理标志农产品认证以及名牌产品、生态原产地保护产品的认定，开发优质、特色、高端产品，打造黄酒产品品牌和企业品牌"⟩
theorem rule_c7661b942355_23 (e : Evidence) (cs : List Claim) :
    review check_c7661b942355_23 e cs = .matchesText ↔ applies check_c7661b942355_23 e cs :=
  matches_iff check_c7661b942355_23 e cs
example : tests check_c7661b942355_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市黄酒产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5
原文节选
第二十四条（节选）　鼓励黄酒生产企业和经营者加强自主创新，依法申请注册商标、专利，开展著作权登记、知识产权海关保护备案，对商业秘密采取合理保护措施，维护自身合法权益。
政策表述与事项
-/
def check_c7661b942355_24 : Rule := ⟨"", [.encourage], .none, "黄酒生产企业和经营者加强自主创新，依法申请注册商标、专利，开展著作权登记、知识产权海关保护备案，对商业秘密采取合理保护措施，维护自身合法权益"⟩
theorem rule_c7661b942355_24 (e : Evidence) (cs : List Claim) :
    review check_c7661b942355_24 e cs = .matchesText ↔ applies check_c7661b942355_24 e cs :=
  matches_iff check_c7661b942355_24 e cs
example : tests check_c7661b942355_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《忻州市黄酒产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5
原文节选
第二十六条（节选）　鼓励和支持忻州市黄酒生产企业设立黄酒产品和文化展示中心，宣传和弘扬黄酒历史文化。
政策表述与事项
-/
def check_c7661b942355_26 : Rule := ⟨"", [.encourage, .support], .none, "忻州市黄酒生产企业设立黄酒产品和文化展示中心，宣传和弘扬黄酒历史文化"⟩
theorem rule_c7661b942355_26 (e : Evidence) (cs : List Claim) :
    review check_c7661b942355_26 e cs = .matchesText ↔ applies check_c7661b942355_26 e cs :=
  matches_iff check_c7661b942355_26 e cs
example : tests check_c7661b942355_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
