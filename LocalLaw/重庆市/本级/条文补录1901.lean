import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第四十三条（节选）　支持自贸试验区司法机关建立专业化审判机制，平等保障当事人的合法权益。
政策表述与事项
-/
def check_13bb0ee18277_43 : Rule := ⟨"", [.support], .none, "自贸试验区司法机关建立专业化审判机制，平等保障当事人的合法权益"⟩
theorem rule_13bb0ee18277_43 (e : Evidence) (cs : List Claim) :
    review check_13bb0ee18277_43 e cs = .matchesText ↔ applies check_13bb0ee18277_43 e cs :=
  matches_iff check_13bb0ee18277_43 e cs
example : tests check_13bb0ee18277_43 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第五十一条（节选）　支持自贸试验区内企业加强合规管理，推动企业自主诚信建设。
政策表述与事项
-/
def check_13bb0ee18277_51 : Rule := ⟨"", [.support], .none, "自贸试验区内企业加强合规管理，推动企业自主诚信建设"⟩
theorem rule_13bb0ee18277_51 (e : Evidence) (cs : List Claim) :
    review check_13bb0ee18277_51 e cs = .matchesText ↔ applies check_13bb0ee18277_51 e cs :=
  matches_iff check_13bb0ee18277_51 e cs
example : tests check_13bb0ee18277_51 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第九条（节选）　鼓励和支持企业事业单位培养和引进专利人才，强化在职人员专利知识培训。
政策表述与事项
-/
def check_c490ba76abd3_9 : Rule := ⟨"", [.encourage, .support], .none, "企业事业单位培养和引进专利人才，强化在职人员专利知识培训"⟩
theorem rule_c490ba76abd3_9 (e : Evidence) (cs : List Claim) :
    review check_c490ba76abd3_9 e cs = .matchesText ↔ applies check_c490ba76abd3_9 e cs :=
  matches_iff check_c490ba76abd3_9 e cs
example : tests check_c490ba76abd3_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第十三条（节选）　鼓励企业、高等院校、科研机构加强战略性新兴产业领域高质量专利布局，积极构建专利池，促进专利与经济发展深度融合。
政策表述与事项
-/
def check_c490ba76abd3_13 : Rule := ⟨"", [.encourage], .none, "企业、高等院校、科研机构加强战略性新兴产业领域高质量专利布局，积极构建专利池，促进专利与经济发展深度融合"⟩
theorem rule_c490ba76abd3_13 (e : Evidence) (cs : List Claim) :
    review check_c490ba76abd3_13 e cs = .matchesText ↔ applies check_c490ba76abd3_13 e cs :=
  matches_iff check_c490ba76abd3_13 e cs
example : tests check_c490ba76abd3_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第十四条（节选）　鼓励企业、高等院校、科研机构开展专利申请前价值和市场前景评估，提升专利申请质量。
政策表述与事项
-/
def check_c490ba76abd3_14 : Rule := ⟨"", [.encourage], .none, "企业、高等院校、科研机构开展专利申请前价值和市场前景评估，提升专利申请质量"⟩
theorem rule_c490ba76abd3_14 (e : Evidence) (cs : List Claim) :
    review check_c490ba76abd3_14 e cs = .matchesText ↔ applies check_c490ba76abd3_14 e cs :=
  matches_iff check_c490ba76abd3_14 e cs
example : tests check_c490ba76abd3_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第二十七条（节选）　鼓励拥有关联专利的单位和个人建立专利联盟，开展专利资源共享、协作运用和联合维权。
政策表述与事项
-/
def check_c490ba76abd3_27 : Rule := ⟨"", [.encourage], .none, "拥有关联专利的单位和个人建立专利联盟，开展专利资源共享、协作运用和联合维权"⟩
theorem rule_c490ba76abd3_27 (e : Evidence) (cs : List Claim) :
    review check_c490ba76abd3_27 e cs = .matchesText ↔ applies check_c490ba76abd3_27 e cs :=
  matches_iff check_c490ba76abd3_27 e cs
example : tests check_c490ba76abd3_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第十一条（节选）　鼓励社会力量通过依法举办中医医疗机构或者捐赠、投资等方式参与中医药事业发展，满足人民群众多层次、多元化的医疗服务需求。
政策表述与事项
-/
def check_d630eb2dfddc_11 : Rule := ⟨"", [.encourage], .none, "社会力量通过依法举办中医医疗机构或者捐赠、投资等方式参与中医药事业发展，满足人民群众多层次、多元化的医疗服务需求"⟩
theorem rule_d630eb2dfddc_11 (e : Evidence) (cs : List Claim) :
    review check_d630eb2dfddc_11 e cs = .matchesText ↔ applies check_d630eb2dfddc_11 e cs :=
  matches_iff check_d630eb2dfddc_11 e cs
example : tests check_d630eb2dfddc_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第四十三条（节选）　支持有丰富临床经验和技术专长的中医药专业技术人员开展师承教育，在执业、业务活动中带徒授业，培养中医药专业技术人员。
政策表述与事项
-/
def check_d630eb2dfddc_43 : Rule := ⟨"", [.support], .none, "有丰富临床经验和技术专长的中医药专业技术人员开展师承教育，在执业、业务活动中带徒授业，培养中医药专业技术人员"⟩
theorem rule_d630eb2dfddc_43 (e : Evidence) (cs : List Claim) :
    review check_d630eb2dfddc_43 e cs = .matchesText ↔ applies check_d630eb2dfddc_43 e cs :=
  matches_iff check_d630eb2dfddc_43 e cs
example : tests check_d630eb2dfddc_43 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第十七条（节选）　支持金融机构对中小企业的科技成果转化和技术改造项目提供融资服务，对市场前景好、诚信经营但暂时有困难的中小企业不抽贷、断贷和压贷。
政策表述与事项
-/
def check_01a011b1d5d0_17 : Rule := ⟨"", [.support], .none, "金融机构对中小企业的科技成果转化和技术改造项目提供融资服务，对市场前景好、诚信经营但暂时有困难的中小企业不抽贷、断贷和压贷"⟩
theorem rule_01a011b1d5d0_17 (e : Evidence) (cs : List Claim) :
    review check_01a011b1d5d0_17 e cs = .matchesText ↔ applies check_01a011b1d5d0_17 e cs :=
  matches_iff check_01a011b1d5d0_17 e cs
example : tests check_01a011b1d5d0_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第三十一条（节选）　鼓励中小企业研发拥有自主知识产权的技术和产品，通过产业化实施、许可转让、质押融资、知识产权保险、作价入股等方式开展知识产权转移转化。
政策表述与事项
-/
def check_01a011b1d5d0_31 : Rule := ⟨"", [.encourage], .none, "中小企业研发拥有自主知识产权的技术和产品，通过产业化实施、许可转让、质押融资、知识产权保险、作价入股等方式开展知识产权转移转化"⟩
theorem rule_01a011b1d5d0_31 (e : Evidence) (cs : List Claim) :
    review check_01a011b1d5d0_31 e cs = .matchesText ↔ applies check_01a011b1d5d0_31 e cs :=
  matches_iff check_01a011b1d5d0_31 e cs
example : tests check_01a011b1d5d0_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第四十六条（节选）　支持中小企业开展技能人才自主评价，按照规定颁发职业技能等级证书。
政策表述与事项
-/
def check_01a011b1d5d0_46 : Rule := ⟨"", [.support], .none, "中小企业开展技能人才自主评价，按照规定颁发职业技能等级证书"⟩
theorem rule_01a011b1d5d0_46 (e : Evidence) (cs : List Claim) :
    review check_01a011b1d5d0_46 e cs = .matchesText ↔ applies check_01a011b1d5d0_46 e cs :=
  matches_iff check_01a011b1d5d0_46 e cs
example : tests check_01a011b1d5d0_46 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第四十条（节选）　鼓励新闻媒体对产品质量实施舆论监督，向消费者介绍产品质量知识，宣传有关产品质量监督管理的法律、法规，揭露和批评产品生产、销售、检验中的违法行为。
政策表述与事项
-/
def check_0dd2d8b7571c_40 : Rule := ⟨"", [.encourage], .none, "新闻媒体对产品质量实施舆论监督，向消费者介绍产品质量知识，宣传有关产品质量监督管理的法律、法规，揭露和批评产品生产、销售、检验中的违法行为"⟩
theorem rule_0dd2d8b7571c_40 (e : Evidence) (cs : List Claim) :
    review check_0dd2d8b7571c_40 e cs = .matchesText ↔ applies check_0dd2d8b7571c_40 e cs :=
  matches_iff check_0dd2d8b7571c_40 e cs
example : tests check_0dd2d8b7571c_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第十五条（节选）　鼓励和支持有条件的区县（自治县）建设符合市场需求、功能完善、特色鲜明的人力资源服务产业园，发挥园区集聚产业、拓展服务、孵化企业、培育市场的功能。
政策表述与资格
-/
def check_36aa6ed1d30c_15 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "区县（自治县）建设符合市场需求、功能完善、特色鲜明的人力资源服务产业园，发挥园区集聚产业、拓展服务、孵化企业、培育市场的功能"⟩
theorem rule_36aa6ed1d30c_15 (e : Evidence) (cs : List Claim) :
    review check_36aa6ed1d30c_15 e cs = .matchesText ↔ applies check_36aa6ed1d30c_15 e cs :=
  matches_iff check_36aa6ed1d30c_15 e cs
example : tests check_36aa6ed1d30c_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第十七条（节选）　鼓励开展平等、互利的人力资源国际国内交流合作，充分开发利用国际国内人力资源。
政策表述与事项
-/
def check_36aa6ed1d30c_17 : Rule := ⟨"", [.encourage], .none, "开展平等、互利的人力资源国际国内交流合作，充分开发利用国际国内人力资源"⟩
theorem rule_36aa6ed1d30c_17 (e : Evidence) (cs : List Claim) :
    review check_36aa6ed1d30c_17 e cs = .matchesText ↔ applies check_36aa6ed1d30c_17 e cs :=
  matches_iff check_36aa6ed1d30c_17 e cs
example : tests check_36aa6ed1d30c_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第八条（节选）　鼓励新闻媒体及时曝光损害营商环境的行为和典型案件，充分发挥舆论监督作用。
政策表述与事项
-/
def check_f5a18c8da102_8 : Rule := ⟨"", [.encourage], .none, "新闻媒体及时曝光损害营商环境的行为和典型案件，充分发挥舆论监督作用"⟩
theorem rule_f5a18c8da102_8 (e : Evidence) (cs : List Claim) :
    review check_f5a18c8da102_8 e cs = .matchesText ↔ applies check_f5a18c8da102_8 e cs :=
  matches_iff check_f5a18c8da102_8 e cs
example : tests check_f5a18c8da102_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第三十一条（节选）　鼓励公用企事业单位为市场主体提供全程代办服务，最大限度减少公用事业服务办理时间。
政策表述与事项
-/
def check_f5a18c8da102_31 : Rule := ⟨"", [.encourage], .none, "公用企事业单位为市场主体提供全程代办服务，最大限度减少公用事业服务办理时间"⟩
theorem rule_f5a18c8da102_31 (e : Evidence) (cs : List Claim) :
    review check_f5a18c8da102_31 e cs = .matchesText ↔ applies check_f5a18c8da102_31 e cs :=
  matches_iff check_f5a18c8da102_31 e cs
example : tests check_f5a18c8da102_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第十四条（节选）　支持和鼓励企业开展对外贸易，转变外贸发展方式，参与国际市场竞争，提高国际营销能力和水平。
政策表述与事项
-/
def check_6021afe05ab6_14 : Rule := ⟨"", [.support, .encourage], .none, "企业开展对外贸易，转变外贸发展方式，参与国际市场竞争，提高国际营销能力和水平"⟩
theorem rule_6021afe05ab6_14 (e : Evidence) (cs : List Claim) :
    review check_6021afe05ab6_14 e cs = .matchesText ↔ applies check_6021afe05ab6_14 e cs :=
  matches_iff check_6021afe05ab6_14 e cs
example : tests check_6021afe05ab6_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第十六条（节选）　支持和鼓励企业开展境外投资、从事境外加工贸易、建设境外经济贸易合作区、承接大型对外设计、咨询和工程承包项目，组织对外劳务输出，参与国际分工和资源配置。
政策表述与事项
-/
def check_6021afe05ab6_16 : Rule := ⟨"", [.support, .encourage], .none, "企业开展境外投资、从事境外加工贸易、建设境外经济贸易合作区、承接大型对外设计、咨询和工程承包项目，组织对外劳务输出，参与国际分工和资源配置"⟩
theorem rule_6021afe05ab6_16 (e : Evidence) (cs : List Claim) :
    review check_6021afe05ab6_16 e cs = .matchesText ↔ applies check_6021afe05ab6_16 e cs :=
  matches_iff check_6021afe05ab6_16 e cs
example : tests check_6021afe05ab6_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第二十三条（节选）　鼓励发展仓储、物流、广告、会展等生产性服务业，引进和发展会计、咨询、标准、评估、认证等中介组织。
政策表述与事项
-/
def check_6021afe05ab6_23 : Rule := ⟨"", [.encourage], .none, "发展仓储、物流、广告、会展等生产性服务业，引进和发展会计、咨询、标准、评估、认证等中介组织"⟩
theorem rule_6021afe05ab6_23 (e : Evidence) (cs : List Claim) :
    review check_6021afe05ab6_23 e cs = .matchesText ↔ applies check_6021afe05ab6_23 e cs :=
  matches_iff check_6021afe05ab6_23 e cs
example : tests check_6021afe05ab6_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第二十五条（节选）　鼓励银行、保险公司、风险投资机构等根据企业的信用状况，给予授信额度、投资额度或费率等方面的优惠或限制。
政策表述与事项
-/
def check_6021afe05ab6_25 : Rule := ⟨"", [.encourage], .none, "银行、保险公司、风险投资机构等根据企业的信用状况，给予授信额度、投资额度或费率等方面的优惠或限制"⟩
theorem rule_6021afe05ab6_25 (e : Evidence) (cs : List Claim) :
    review check_6021afe05ab6_25 e cs = .matchesText ↔ applies check_6021afe05ab6_25 e cs :=
  matches_iff check_6021afe05ab6_25 e cs
example : tests check_6021afe05ab6_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第九条（节选）　鼓励公民、法人和其他组织建设全民健身设施，举办全民健身活动，为全民健身活动提供市场化产品和服务，对全民健身事业进行捐赠和赞助。
政策表述与事项
-/
def check_324ff434fc20_9 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织建设全民健身设施，举办全民健身活动，为全民健身活动提供市场化产品和服务，对全民健身事业进行捐赠和赞助"⟩
theorem rule_324ff434fc20_9 (e : Evidence) (cs : List Claim) :
    review check_324ff434fc20_9 e cs = .matchesText ↔ applies check_324ff434fc20_9 e cs :=
  matches_iff check_324ff434fc20_9 e cs
example : tests check_324ff434fc20_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第二十条（节选）　鼓励建设公共文化设施时，同步建设公共体育设施，实现公共文化体育设施共建共享。
政策表述与事项
-/
def check_324ff434fc20_20 : Rule := ⟨"", [.encourage], .none, "建设公共文化设施时，同步建设公共体育设施，实现公共文化体育设施共建共享"⟩
theorem rule_324ff434fc20_20 (e : Evidence) (cs : List Claim) :
    review check_324ff434fc20_20 e cs = .matchesText ↔ applies check_324ff434fc20_20 e cs :=
  matches_iff check_324ff434fc20_20 e cs
example : tests check_324ff434fc20_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第七条（节选）　鼓励和支持公共汽车客运应用新技术、新能源，推广使用具有无障碍设施的车辆等新装备，推进现代信息技术应用，促进城市公共交通智能化发展。
政策表述与事项
-/
def check_e8bbcef12b25_7 : Rule := ⟨"", [.encourage, .support], .none, "公共汽车客运应用新技术、新能源，推广使用具有无障碍设施的车辆等新装备，推进现代信息技术应用，促进城市公共交通智能化发展"⟩
theorem rule_e8bbcef12b25_7 (e : Evidence) (cs : List Claim) :
    review check_e8bbcef12b25_7 e cs = .matchesText ↔ applies check_e8bbcef12b25_7 e cs :=
  matches_iff check_e8bbcef12b25_7 e cs
example : tests check_e8bbcef12b25_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第四十一条（节选）　鼓励为社会公众提供社区公交、定制公交、夜间公交等多样化服务，方便社会公众出行、优化公共汽车线网布局。
政策表述与事项
-/
def check_e8bbcef12b25_41 : Rule := ⟨"", [.encourage], .none, "为社会公众提供社区公交、定制公交、夜间公交等多样化服务，方便社会公众出行、优化公共汽车线网布局"⟩
theorem rule_e8bbcef12b25_41 (e : Evidence) (cs : List Claim) :
    review check_e8bbcef12b25_41 e cs = .matchesText ↔ applies check_e8bbcef12b25_41 e cs :=
  matches_iff check_e8bbcef12b25_41 e cs
example : tests check_e8bbcef12b25_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第八条（节选）　鼓励和支持自然人、法人和非法人组织通过多种形式参与和提供养老服务，激发市场主体活力，健全开放、竞争、公平、有序的养老服务市场。
政策表述与事项
-/
def check_d1e863f783fb_8 : Rule := ⟨"", [.encourage, .support], .none, "自然人、法人和非法人组织通过多种形式参与和提供养老服务，激发市场主体活力，健全开放、竞争、公平、有序的养老服务市场"⟩
theorem rule_d1e863f783fb_8 (e : Evidence) (cs : List Claim) :
    review check_d1e863f783fb_8 e cs = .matchesText ↔ applies check_d1e863f783fb_8 e cs :=
  matches_iff check_d1e863f783fb_8 e cs
example : tests check_d1e863f783fb_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第十五条（节选）　支持发展智慧养老服务，推动人工智能等新一代信息技术和智能产品在养老服务领域的应用。
政策表述与事项
-/
def check_d1e863f783fb_15 : Rule := ⟨"", [.support], .none, "发展智慧养老服务，推动人工智能等新一代信息技术和智能产品在养老服务领域的应用"⟩
theorem rule_d1e863f783fb_15 (e : Evidence) (cs : List Claim) :
    review check_d1e863f783fb_15 e cs = .matchesText ↔ applies check_d1e863f783fb_15 e cs :=
  matches_iff check_d1e863f783fb_15 e cs
example : tests check_d1e863f783fb_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第二十六条（节选）　鼓励商业保险机构开发适合老年人实际需求的健康保险、意外伤害保险、护理保险和雇主责任保险等产品，满足个人和家庭个性化、差异化养老保障需求。
政策表述与事项
-/
def check_d1e863f783fb_26 : Rule := ⟨"", [.encourage], .none, "商业保险机构开发适合老年人实际需求的健康保险、意外伤害保险、护理保险和雇主责任保险等产品，满足个人和家庭个性化、差异化养老保障需求"⟩
theorem rule_d1e863f783fb_26 (e : Evidence) (cs : List Claim) :
    review check_d1e863f783fb_26 e cs = .matchesText ↔ applies check_d1e863f783fb_26 e cs :=
  matches_iff check_d1e863f783fb_26 e cs
example : tests check_d1e863f783fb_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第二十七条（节选）　鼓励在家居生活、交通出行、社交通讯、生活购物、金融医疗等领域，开展适老化改造，提升养老消费的便捷度和可信度。
政策表述与事项
-/
def check_d1e863f783fb_27 : Rule := ⟨"", [.encourage], .none, "在家居生活、交通出行、社交通讯、生活购物、金融医疗等领域，开展适老化改造，提升养老消费的便捷度和可信度"⟩
theorem rule_d1e863f783fb_27 (e : Evidence) (cs : List Claim) :
    review check_d1e863f783fb_27 e cs = .matchesText ↔ applies check_d1e863f783fb_27 e cs :=
  matches_iff check_d1e863f783fb_27 e cs
example : tests check_d1e863f783fb_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第五十三条（节选）　支持医疗卫生机构在养老机构设立执业站点，为养老机构中的老年人提供医疗巡诊、健康管理、保健咨询、安宁疗护等服务，建立预约就诊、床位预留等医疗服务绿色通道。
政策表述与事项
-/
def check_d1e863f783fb_53 : Rule := ⟨"", [.support], .none, "医疗卫生机构在养老机构设立执业站点，为养老机构中的老年人提供医疗巡诊、健康管理、保健咨询、安宁疗护等服务，建立预约就诊、床位预留等医疗服务绿色通道"⟩
theorem rule_d1e863f783fb_53 (e : Evidence) (cs : List Claim) :
    review check_d1e863f783fb_53 e cs = .matchesText ↔ applies check_d1e863f783fb_53 e cs :=
  matches_iff check_d1e863f783fb_53 e cs
example : tests check_d1e863f783fb_53 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第五十六条（节选）　支持高等学校、中等职业学校开设养老服务管理、康复治疗、智慧健康服务等专业，在提供养老服务的机构内部设立实习实训基地。
政策表述与事项
-/
def check_d1e863f783fb_56 : Rule := ⟨"", [.support], .none, "高等学校、中等职业学校开设养老服务管理、康复治疗、智慧健康服务等专业，在提供养老服务的机构内部设立实习实训基地"⟩
theorem rule_d1e863f783fb_56 (e : Evidence) (cs : List Claim) :
    review check_d1e863f783fb_56 e cs = .matchesText ↔ applies check_d1e863f783fb_56 e cs :=
  matches_iff check_d1e863f783fb_56 e cs
example : tests check_d1e863f783fb_56 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第三十条（节选）　鼓励、支持农业机械生产者、经营者、维修者依法成立行业协会，实行行业自律。
政策表述与事项
-/
def check_546193f402a3_30 : Rule := ⟨"", [.encourage, .support], .none, "农业机械生产者、经营者、维修者依法成立行业协会，实行行业自律"⟩
theorem rule_546193f402a3_30 (e : Evidence) (cs : List Claim) :
    review check_546193f402a3_30 e cs = .matchesText ↔ applies check_546193f402a3_30 e cs :=
  matches_iff check_546193f402a3_30 e cs
example : tests check_546193f402a3_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市农村初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9
原文节选
第二十条（节选）　鼓励大学、中专医学院、校毕业生到农村边远、艰苦地区的乡（镇）卫生院工作，其工资待遇从优，具体办法由各区县（自治县）人民政府制定。
政策表述与事项
-/
def check_d6e6436cdffa_20 : Rule := ⟨"", [.encourage], .none, "大学、中专医学院、校毕业生到农村边远、艰苦地区的乡（镇）卫生院工作，其工资待遇从优，具体办法由各区县（自治县）人民政府制定"⟩
theorem rule_d6e6436cdffa_20 (e : Evidence) (cs : List Claim) :
    review check_d6e6436cdffa_20 e cs = .matchesText ↔ applies check_d6e6436cdffa_20 e cs :=
  matches_iff check_d6e6436cdffa_20 e cs
example : tests check_d6e6436cdffa_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第八条（节选）　鼓励、支持单位和个人以捐赠、资助、投资、提供保护线索、志愿服务、技术培训等方式，依法参与历史文化名城、名镇、名村、街区，传统风貌区，历史建筑和传统风貌建筑的保护和利用。
政策表述与事项
-/
def check_ddf2fb5a196c_8 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人以捐赠、资助、投资、提供保护线索、志愿服务、技术培训等方式，依法参与历史文化名城、名镇、名村、街区，传统风貌区，历史建筑和传统风貌建筑的保护和利用"⟩
theorem rule_ddf2fb5a196c_8 (e : Evidence) (cs : List Claim) :
    review check_ddf2fb5a196c_8 e cs = .matchesText ↔ applies check_ddf2fb5a196c_8 e cs :=
  matches_iff check_ddf2fb5a196c_8 e cs
example : tests check_ddf2fb5a196c_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第五十条（节选）　鼓励原住居民依据保护规划要求在原址居住，改善生产生活条件，从事当地特色产业的生产经营等相关活动。
政策表述与事项
-/
def check_ddf2fb5a196c_50 : Rule := ⟨"", [.encourage], .none, "原住居民依据保护规划要求在原址居住，改善生产生活条件，从事当地特色产业的生产经营等相关活动"⟩
theorem rule_ddf2fb5a196c_50 (e : Evidence) (cs : List Claim) :
    review check_ddf2fb5a196c_50 e cs = .matchesText ↔ applies check_ddf2fb5a196c_50 e cs :=
  matches_iff check_ddf2fb5a196c_50 e cs
example : tests check_ddf2fb5a196c_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第十三条（节选）　鼓励渝台两地科研机构、高等院校、职业技术学校、企业在本市设立合作研发平台，开展基础研究、前沿技术和关键共性技术研究，联合培养研发团队和技术人才。
政策表述与事项
-/
def check_da46986c004a_13 : Rule := ⟨"", [.encourage], .none, "渝台两地科研机构、高等院校、职业技术学校、企业在本市设立合作研发平台，开展基础研究、前沿技术和关键共性技术研究，联合培养研发团队和技术人才"⟩
theorem rule_da46986c004a_13 (e : Evidence) (cs : List Claim) :
    review check_da46986c004a_13 e cs = .matchesText ↔ applies check_da46986c004a_13 e cs :=
  matches_iff check_da46986c004a_13 e cs
example : tests check_da46986c004a_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第十五条（节选）　鼓励台湾同胞投资者在本市发展特色农业、现代农产品加工业、乡村休闲旅游等乡村产业，参与农村一二三产业融合发展。
政策表述与事项
-/
def check_da46986c004a_15 : Rule := ⟨"", [.encourage], .none, "台湾同胞投资者在本市发展特色农业、现代农产品加工业、乡村休闲旅游等乡村产业，参与农村一二三产业融合发展"⟩
theorem rule_da46986c004a_15 (e : Evidence) (cs : List Claim) :
    review check_da46986c004a_15 e cs = .matchesText ↔ applies check_da46986c004a_15 e cs :=
  matches_iff check_da46986c004a_15 e cs
example : tests check_da46986c004a_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第十九条（节选）　支持各类金融机构为本市台湾同胞投资提供金融服务，对台湾同胞投资者授信。
政策表述与事项
-/
def check_da46986c004a_19 : Rule := ⟨"", [.support], .none, "各类金融机构为本市台湾同胞投资提供金融服务，对台湾同胞投资者授信"⟩
theorem rule_da46986c004a_19 (e : Evidence) (cs : List Claim) :
    review check_da46986c004a_19 e cs = .matchesText ↔ applies check_da46986c004a_19 e cs :=
  matches_iff check_da46986c004a_19 e cs
example : tests check_da46986c004a_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第二十一条（节选）　鼓励开展地质灾害监测预警信息化建设，实现数据采集、传输、分析、共享和预警发布等全过程智能化管理。
政策表述与事项
-/
def check_f7dc296989df_21 : Rule := ⟨"", [.encourage], .none, "开展地质灾害监测预警信息化建设，实现数据采集、传输、分析、共享和预警发布等全过程智能化管理"⟩
theorem rule_f7dc296989df_21 (e : Evidence) (cs : List Claim) :
    review check_f7dc296989df_21 e cs = .matchesText ↔ applies check_f7dc296989df_21 e cs :=
  matches_iff check_f7dc296989df_21 e cs
example : tests check_f7dc296989df_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第三十七条（节选）　鼓励适度集中建设农村居民住宅，注重综合配套。
政策表述与事项
-/
def check_be7bfb6ca5d0_37 : Rule := ⟨"", [.encourage], .none, "适度集中建设农村居民住宅，注重综合配套"⟩
theorem rule_be7bfb6ca5d0_37 (e : Evidence) (cs : List Claim) :
    review check_be7bfb6ca5d0_37 e cs = .matchesText ↔ applies check_be7bfb6ca5d0_37 e cs :=
  matches_iff check_be7bfb6ca5d0_37 e cs
example : tests check_be7bfb6ca5d0_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第四十条（节选）　鼓励使用再生水，提高再生水利用率。
政策表述与事项
-/
def check_53c41b5a7915_40 : Rule := ⟨"", [.encourage], .none, "使用再生水，提高再生水利用率"⟩
theorem rule_53c41b5a7915_40 (e : Evidence) (cs : List Claim) :
    review check_53c41b5a7915_40 e cs = .matchesText ↔ applies check_53c41b5a7915_40 e cs :=
  matches_iff check_53c41b5a7915_40 e cs
example : tests check_53c41b5a7915_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第十九条（节选）　鼓励开展消落带绿化的科学研究和试点，培育、开发和推广适宜的消落带绿化植物，开展消落带生态治理与修复。
政策表述与事项
-/
def check_11d468cecb90_19 : Rule := ⟨"", [.encourage], .none, "开展消落带绿化的科学研究和试点，培育、开发和推广适宜的消落带绿化植物，开展消落带生态治理与修复"⟩
theorem rule_11d468cecb90_19 (e : Evidence) (cs : List Claim) :
    review check_11d468cecb90_19 e cs = .matchesText ↔ applies check_11d468cecb90_19 e cs :=
  matches_iff check_11d468cecb90_19 e cs
example : tests check_11d468cecb90_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第二十四条（节选）　鼓励城市道路两侧沿线单位、居住小区建设开放式绿地，相邻小区相对集中布置绿地，建设共有公共活动空间。
政策表述与事项
-/
def check_11d468cecb90_24 : Rule := ⟨"", [.encourage], .none, "城市道路两侧沿线单位、居住小区建设开放式绿地，相邻小区相对集中布置绿地，建设共有公共活动空间"⟩
theorem rule_11d468cecb90_24 (e : Evidence) (cs : List Claim) :
    review check_11d468cecb90_24 e cs = .matchesText ↔ applies check_11d468cecb90_24 e cs :=
  matches_iff check_11d468cecb90_24 e cs
example : tests check_11d468cecb90_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文节选
第四条（节选）　支持建设经济、适用、节地、节能、环保型住宅和发展成品住宅，推行住宅产业现代化。
政策表述与事项
-/
def check_3f74a22250d8_4 : Rule := ⟨"", [.support], .none, "建设经济、适用、节地、节能、环保型住宅和发展成品住宅，推行住宅产业现代化"⟩
theorem rule_3f74a22250d8_4 (e : Evidence) (cs : List Claim) :
    review check_3f74a22250d8_4 e cs = .matchesText ↔ applies check_3f74a22250d8_4 e cs :=
  matches_iff check_3f74a22250d8_4 e cs
example : tests check_3f74a22250d8_4 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第四十七条（节选）　鼓励发展节能环保型和新能源机动车船、非道路移动机械，加快充电设施等相关配套设施建设。
政策表述与事项
-/
def check_01c5111672d9_47 : Rule := ⟨"", [.encourage], .none, "发展节能环保型和新能源机动车船、非道路移动机械，加快充电设施等相关配套设施建设"⟩
theorem rule_01c5111672d9_47 (e : Evidence) (cs : List Claim) :
    review check_01c5111672d9_47 e cs = .matchesText ↔ applies check_01c5111672d9_47 e cs :=
  matches_iff check_01c5111672d9_47 e cs
example : tests check_01c5111672d9_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第七条（节选）　鼓励天然气科学技术研究，推广使用安全、节能、高效、环保的天然气新材料、新技术、新工艺和新产品。
政策表述与事项
-/
def check_bb459f0b56b4_7 : Rule := ⟨"", [.encourage], .none, "天然气科学技术研究，推广使用安全、节能、高效、环保的天然气新材料、新技术、新工艺和新产品"⟩
theorem rule_bb459f0b56b4_7 (e : Evidence) (cs : List Claim) :
    review check_bb459f0b56b4_7 e cs = .matchesText ↔ applies check_bb459f0b56b4_7 e cs :=
  matches_iff check_bb459f0b56b4_7 e cs
example : tests check_bb459f0b56b4_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第四十条（节选）　本市倡导使用安全节能环保型的天然气燃烧器具、连接管等。
政策表述与事项
-/
def check_bb459f0b56b4_40 : Rule := ⟨"本市", [.advocate], .none, "使用安全节能环保型的天然气燃烧器具、连接管等"⟩
theorem rule_bb459f0b56b4_40 (e : Evidence) (cs : List Claim) :
    review check_bb459f0b56b4_40 e cs = .matchesText ↔ applies check_bb459f0b56b4_40 e cs :=
  matches_iff check_bb459f0b56b4_40 e cs
example : tests check_bb459f0b56b4_40 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第三十一条（节选）　鼓励企业集团、连锁经营企业在遴选供应商和合作方时，综合考核供应商和合作方的安全生产条件、安全生产标准化建设水平以及风险管控情况，带动上下游生产经营单位安全生产管理水平的提升。
政策表述与事项
-/
def check_a76a38920ba6_31 : Rule := ⟨"", [.encourage], .none, "企业集团、连锁经营企业在遴选供应商和合作方时，综合考核供应商和合作方的安全生产条件、安全生产标准化建设水平以及风险管控情况，带动上下游生产经营单位安全生产管理水平的提升"⟩
theorem rule_a76a38920ba6_31 (e : Evidence) (cs : List Claim) :
    review check_a76a38920ba6_31 e cs = .matchesText ↔ applies check_a76a38920ba6_31 e cs :=
  matches_iff check_a76a38920ba6_31 e cs
example : tests check_a76a38920ba6_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第九条（节选）　鼓励和支持科技在公共文化服务中的应用，推进公共文化服务与科技融合发展，推动文化资源的大数据开发与转化、智能化传播与应用，提高公共文化服务的科技水平和公众的科学素养。
政策表述与事项
-/
def check_e5e70d0fa486_9 : Rule := ⟨"", [.encourage, .support], .none, "科技在公共文化服务中的应用，推进公共文化服务与科技融合发展，推动文化资源的大数据开发与转化、智能化传播与应用，提高公共文化服务的科技水平和公众的科学素养"⟩
theorem rule_e5e70d0fa486_9 (e : Evidence) (cs : List Claim) :
    review check_e5e70d0fa486_9 e cs = .matchesText ↔ applies check_e5e70d0fa486_9 e cs :=
  matches_iff check_e5e70d0fa486_9 e cs
example : tests check_e5e70d0fa486_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第十八条（节选）　鼓励农民专业合作社与供销合作社、农村集体经济组织、家庭农场、相关企业等整合资源、优势互补，融合发展。
政策表述与事项
-/
def check_e7d876fb22de_18 : Rule := ⟨"", [.encourage], .none, "农民专业合作社与供销合作社、农村集体经济组织、家庭农场、相关企业等整合资源、优势互补，融合发展"⟩
theorem rule_e7d876fb22de_18 (e : Evidence) (cs : List Claim) :
    review check_e7d876fb22de_18 e cs = .matchesText ↔ applies check_e7d876fb22de_18 e cs :=
  matches_iff check_e7d876fb22de_18 e cs
example : tests check_e7d876fb22de_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第二十四条（节选）　鼓励和支持保险机构开发适合农民专业合作社特点的保险产品，为农民专业合作社提供多种形式的保险服务，并在保险费率、办理手续等方面提供优惠和便利。
政策表述与事项
-/
def check_e7d876fb22de_24 : Rule := ⟨"", [.encourage, .support], .none, "保险机构开发适合农民专业合作社特点的保险产品，为农民专业合作社提供多种形式的保险服务，并在保险费率、办理手续等方面提供优惠和便利"⟩
theorem rule_e7d876fb22de_24 (e : Evidence) (cs : List Claim) :
    review check_e7d876fb22de_24 e cs = .matchesText ↔ applies check_e7d876fb22de_24 e cs :=
  matches_iff check_e7d876fb22de_24 e cs
example : tests check_e7d876fb22de_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第三条（节选）　鼓励、支持母婴保健教育和科学研究，推广先进、实用的母婴保健技术，普及母婴保健科学知识。
政策表述与事项
-/
def check_e957d3c4857e_3 : Rule := ⟨"", [.encourage, .support], .none, "母婴保健教育和科学研究，推广先进、实用的母婴保健技术，普及母婴保健科学知识"⟩
theorem rule_e957d3c4857e_3 (e : Evidence) (cs : List Claim) :
    review check_e957d3c4857e_3 e cs = .matchesText ↔ applies check_e957d3c4857e_3 e cs :=
  matches_iff check_e957d3c4857e_3 e cs
example : tests check_e957d3c4857e_3 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第十六条（节选）　鼓励和支持会展场所、体育场馆、影剧院、文化宫、车站、码头、机场、公园、商场等公共场所为红十字会活动提供便利，减免相关费用。
政策表述与事项
-/
def check_19c49ad7ff09_16 : Rule := ⟨"", [.encourage, .support], .none, "会展场所、体育场馆、影剧院、文化宫、车站、码头、机场、公园、商场等公共场所为红十字会活动提供便利，减免相关费用"⟩
theorem rule_19c49ad7ff09_16 (e : Evidence) (cs : List Claim) :
    review check_19c49ad7ff09_16 e cs = .matchesText ↔ applies check_19c49ad7ff09_16 e cs :=
  matches_iff check_19c49ad7ff09_16 e cs
example : tests check_19c49ad7ff09_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第六条（节选）　支持职业学校增设重点产业、新兴产业和未来产业急需专业，加快建设人才紧缺专业，优化升级传统专业，推动专业匹配产业发展需求。
政策表述与事项
-/
def check_7886f47ea6fe_6 : Rule := ⟨"", [.support], .none, "职业学校增设重点产业、新兴产业和未来产业急需专业，加快建设人才紧缺专业，优化升级传统专业，推动专业匹配产业发展需求"⟩
theorem rule_7886f47ea6fe_6 (e : Evidence) (cs : List Claim) :
    review check_7886f47ea6fe_6 e cs = .matchesText ↔ applies check_7886f47ea6fe_6 e cs :=
  matches_iff check_7886f47ea6fe_6 e cs
example : tests check_7886f47ea6fe_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第十四条（节选）　支持企业与职业学校联合招收学生，以工学结合、双师带徒等方式进行学徒培养。
政策表述与事项
-/
def check_7886f47ea6fe_14 : Rule := ⟨"", [.support], .none, "企业与职业学校联合招收学生，以工学结合、双师带徒等方式进行学徒培养"⟩
theorem rule_7886f47ea6fe_14 (e : Evidence) (cs : List Claim) :
    review check_7886f47ea6fe_14 e cs = .matchesText ↔ applies check_7886f47ea6fe_14 e cs :=
  matches_iff check_7886f47ea6fe_14 e cs
example : tests check_7886f47ea6fe_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第二十条（节选）　鼓励企业实施定向人才培养、人力资源提升等就业育人项目，举办校园宣讲会、招聘会等就业供需对接活动，畅通实习实训与就业创业的衔接渠道。
政策表述与事项
-/
def check_7886f47ea6fe_20 : Rule := ⟨"", [.encourage], .none, "企业实施定向人才培养、人力资源提升等就业育人项目，举办校园宣讲会、招聘会等就业供需对接活动，畅通实习实训与就业创业的衔接渠道"⟩
theorem rule_7886f47ea6fe_20 (e : Evidence) (cs : List Claim) :
    review check_7886f47ea6fe_20 e cs = .matchesText ↔ applies check_7886f47ea6fe_20 e cs :=
  matches_iff check_7886f47ea6fe_20 e cs
example : tests check_7886f47ea6fe_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
原文节选
第二十六条（节选）　支持职业学校和职业培训机构开展跨校、跨区域合作，促进资源共享、优势互补。
政策表述与事项
-/
def check_7886f47ea6fe_26 : Rule := ⟨"", [.support], .none, "职业学校和职业培训机构开展跨校、跨区域合作，促进资源共享、优势互补"⟩
theorem rule_7886f47ea6fe_26 (e : Evidence) (cs : List Claim) :
    review check_7886f47ea6fe_26 e cs = .matchesText ↔ applies check_7886f47ea6fe_26 e cs :=
  matches_iff check_7886f47ea6fe_26 e cs
example : tests check_7886f47ea6fe_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第四条（节选）　倡导劳动者树立正确的择业观念，提高自身素质，增强就业能力和创业能力。
政策表述与事项
-/
def check_e3ea40d64a96_4 : Rule := ⟨"", [.advocate], .none, "劳动者树立正确的择业观念，提高自身素质，增强就业能力和创业能力"⟩
theorem rule_e3ea40d64a96_4 (e : Evidence) (cs : List Claim) :
    review check_e3ea40d64a96_4 e cs = .matchesText ↔ applies check_e3ea40d64a96_4 e cs :=
  matches_iff check_e3ea40d64a96_4 e cs
example : tests check_e3ea40d64a96_4 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第九条（节选）　鼓励企业通过依法兴办产业或者拓展经营，增加就业岗位。
政策表述与事项
-/
def check_e3ea40d64a96_9 : Rule := ⟨"", [.encourage], .none, "企业通过依法兴办产业或者拓展经营，增加就业岗位"⟩
theorem rule_e3ea40d64a96_9 (e : Evidence) (cs : List Claim) :
    review check_e3ea40d64a96_9 e cs = .matchesText ↔ applies check_e3ea40d64a96_9 e cs :=
  matches_iff check_e3ea40d64a96_9 e cs
example : tests check_e3ea40d64a96_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文节选
第七条（节选）　鼓励、引导社会资本参与川剧保护传承工作。
政策表述与事项
-/
def check_4efb20da22f9_7 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本参与川剧保护传承工作"⟩
theorem rule_4efb20da22f9_7 (e : Evidence) (cs : List Claim) :
    review check_4efb20da22f9_7 e cs = .matchesText ↔ applies check_4efb20da22f9_7 e cs :=
  matches_iff check_4efb20da22f9_7 e cs
example : tests check_4efb20da22f9_7 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文节选
第二十九条（节选）　支持川渝两地在剧目传承、创作、演出等方面开展深度合作，共建常备剧目、曲目、演出资源库，建立川渝川剧艺术表演团体联盟，联合创作川剧艺术精品，共同推出体现巴蜀文化内涵的川剧演出。
政策表述与事项
-/
def check_4efb20da22f9_29 : Rule := ⟨"", [.support], .none, "川渝两地在剧目传承、创作、演出等方面开展深度合作，共建常备剧目、曲目、演出资源库，建立川渝川剧艺术表演团体联盟，联合创作川剧艺术精品，共同推出体现巴蜀文化内涵的川剧演出"⟩
theorem rule_4efb20da22f9_29 (e : Evidence) (cs : List Claim) :
    review check_4efb20da22f9_29 e cs = .matchesText ↔ applies check_4efb20da22f9_29 e cs :=
  matches_iff check_4efb20da22f9_29 e cs
example : tests check_4efb20da22f9_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
原文节选
第九条（节选）　支持工业设计机构创建设计服务品牌，提高工业设计全产业链服务能力，为企业提供研发设计、工艺流程设计、品牌策划、市场营销等工业设计整体解决方案。
政策表述与事项
-/
def check_0603ba94536e_9 : Rule := ⟨"", [.support], .none, "工业设计机构创建设计服务品牌，提高工业设计全产业链服务能力，为企业提供研发设计、工艺流程设计、品牌策划、市场营销等工业设计整体解决方案"⟩
theorem rule_0603ba94536e_9 (e : Evidence) (cs : List Claim) :
    review check_0603ba94536e_9 e cs = .matchesText ↔ applies check_0603ba94536e_9 e cs :=
  matches_iff check_0603ba94536e_9 e cs
example : tests check_0603ba94536e_9 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市工业设计促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929d17294542e8
原文节选
第十条（节选）　鼓励和支持有条件的区县（自治县）人民政府依托普通高等学校、职业学校、科研机构、企业等建设工业设计产业集聚区，促进基础研究、产品开发、品牌营销等工业设计全产业链集聚发展。
政策表述与资格
-/
def check_0603ba94536e_10 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "区县（自治县）人民政府依托普通高等学校、职业学校、科研机构、企业等建设工业设计产业集聚区，促进基础研究、产品开发、品牌营销等工业设计全产业链集聚发展"⟩
theorem rule_0603ba94536e_10 (e : Evidence) (cs : List Claim) :
    review check_0603ba94536e_10 e cs = .matchesText ↔ applies check_0603ba94536e_10 e cs :=
  matches_iff check_0603ba94536e_10 e cs
example : tests check_0603ba94536e_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第十三条（节选）　鼓励和支持业主委员会参与平安建设，化解邻里矛盾纠纷，维护业主合法权益。
政策表述与事项
-/
def check_0efdf1de99bd_13 : Rule := ⟨"", [.encourage, .support], .none, "业主委员会参与平安建设，化解邻里矛盾纠纷，维护业主合法权益"⟩
theorem rule_0efdf1de99bd_13 (e : Evidence) (cs : List Claim) :
    review check_0efdf1de99bd_13 e cs = .matchesText ↔ applies check_0efdf1de99bd_13 e cs :=
  matches_iff check_0efdf1de99bd_13 e cs
example : tests check_0efdf1de99bd_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第二十一条（节选）　鼓励开发区创新选人用人机制，实行编制分类管理、人员统筹使用。
政策表述与事项
-/
def check_319d75fe0530_21 : Rule := ⟨"", [.encourage], .none, "开发区创新选人用人机制，实行编制分类管理、人员统筹使用"⟩
theorem rule_319d75fe0530_21 (e : Evidence) (cs : List Claim) :
    review check_319d75fe0530_21 e cs = .matchesText ↔ applies check_319d75fe0530_21 e cs :=
  matches_iff check_319d75fe0530_21 e cs
example : tests check_319d75fe0530_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第三十三条（节选）　支持开发区发展软件信息、研发设计、工业设计、中试服务、检验检测、工业互联网、科技咨询、现代物流、知识产权服务、法律服务、资产评估、信用评级、人力资源服务等生产性服务业，为开发区的生产经营和创新创业活动提供服务。
政策表述与事项
-/
def check_319d75fe0530_33 : Rule := ⟨"", [.support], .none, "开发区发展软件信息、研发设计、工业设计、中试服务、检验检测、工业互联网、科技咨询、现代物流、知识产权服务、法律服务、资产评估、信用评级、人力资源服务等生产性服务业，为开发区的生产经营和创新创业活动提供服务"⟩
theorem rule_319d75fe0530_33 (e : Evidence) (cs : List Claim) :
    review check_319d75fe0530_33 e cs = .matchesText ↔ applies check_319d75fe0530_33 e cs :=
  matches_iff check_319d75fe0530_33 e cs
example : tests check_319d75fe0530_33 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第四十一条（节选）　支持跨区域合作平台加强战略协作、规划衔接、政策协同，实现重大基础设施、公共服务资源等互联互通、共建共享。
政策表述与事项
-/
def check_319d75fe0530_41 : Rule := ⟨"", [.support], .none, "跨区域合作平台加强战略协作、规划衔接、政策协同，实现重大基础设施、公共服务资源等互联互通、共建共享"⟩
theorem rule_319d75fe0530_41 (e : Evidence) (cs : List Claim) :
    review check_319d75fe0530_41 e cs = .matchesText ↔ applies check_319d75fe0530_41 e cs :=
  matches_iff check_319d75fe0530_41 e cs
example : tests check_319d75fe0530_41 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第四十八条（节选）　支持在开发区组建行业协（商）会等社会组织，依法开展工作。
政策表述与事项
-/
def check_319d75fe0530_48 : Rule := ⟨"", [.support], .none, "在开发区组建行业协（商）会等社会组织，依法开展工作"⟩
theorem rule_319d75fe0530_48 (e : Evidence) (cs : List Claim) :
    review check_319d75fe0530_48 e cs = .matchesText ↔ applies check_319d75fe0530_48 e cs :=
  matches_iff check_319d75fe0530_48 e cs
example : tests check_319d75fe0530_48 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第二十三条（节选）　鼓励和支持慈善组织采取协议委托、公益招投标、联合劝募、公益创投等方式与有服务专长的组织开展合作，提高款物的募集能力和使用效益。
政策表述与事项
-/
def check_ebebb7db639a_23 : Rule := ⟨"", [.encourage, .support], .none, "慈善组织采取协议委托、公益招投标、联合劝募、公益创投等方式与有服务专长的组织开展合作，提高款物的募集能力和使用效益"⟩
theorem rule_ebebb7db639a_23 (e : Evidence) (cs : List Claim) :
    review check_ebebb7db639a_23 e cs = .matchesText ↔ applies check_ebebb7db639a_23 e cs :=
  matches_iff check_ebebb7db639a_23 e cs
example : tests check_ebebb7db639a_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第二十三条（节选）　鼓励招标人综合考虑性价比、运营维护、质量安全等因素，结合项目特点合理设置价格权重。
政策表述与事项
-/
def check_52e643524797_23 : Rule := ⟨"", [.encourage], .none, "招标人综合考虑性价比、运营维护、质量安全等因素，结合项目特点合理设置价格权重"⟩
theorem rule_52e643524797_23 (e : Evidence) (cs : List Claim) :
    review check_52e643524797_23 e cs = .matchesText ↔ applies check_52e643524797_23 e cs :=
  matches_iff check_52e643524797_23 e cs
example : tests check_52e643524797_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff47068af51fc
原文节选
第六条（节选）　支持西部（重庆）科学城、两江新区引领推动创新资源集约整合、高效集聚，开展重大科技项目实施、科技基础设施建设、人才引进培养、科技金融服务等，辐射带动其他区域在创新要素配置上的贯通联动，壮大战略性新兴产业集群，培育未来产业集群。
政策表述与事项
-/
def check_502b691b0830_6 : Rule := ⟨"", [.support], .none, "西部（重庆）科学城、两江新区引领推动创新资源集约整合、高效集聚，开展重大科技项目实施、科技基础设施建设、人才引进培养、科技金融服务等，辐射带动其他区域在创新要素配置上的贯通联动，壮大战略性新兴产业集群，培育未来产业集群"⟩
theorem rule_502b691b0830_6 (e : Evidence) (cs : List Claim) :
    review check_502b691b0830_6 e cs = .matchesText ↔ applies check_502b691b0830_6 e cs :=
  matches_iff check_502b691b0830_6 e cs
example : tests check_502b691b0830_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff47068af51fc
原文节选
第八条（节选）　支持科技领军企业、链主企业牵头组建产业创新综合体，联合产业链上中下游企业、高等学校、科研机构等各类创新资源，协同开展产业链融通创新，提升产业创新能力。
政策表述与事项
-/
def check_502b691b0830_8 : Rule := ⟨"", [.support], .none, "科技领军企业、链主企业牵头组建产业创新综合体，联合产业链上中下游企业、高等学校、科研机构等各类创新资源，协同开展产业链融通创新，提升产业创新能力"⟩
theorem rule_502b691b0830_8 (e : Evidence) (cs : List Claim) :
    review check_502b691b0830_8 e cs = .matchesText ↔ applies check_502b691b0830_8 e cs :=
  matches_iff check_502b691b0830_8 e cs
example : tests check_502b691b0830_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文节选
第六条（节选）　支持教育督导机构加强国际国内交流与合作，提升教育督导水平。
政策表述与事项
-/
def check_c2f43f6bf354_6 : Rule := ⟨"", [.support], .none, "教育督导机构加强国际国内交流与合作，提升教育督导水平"⟩
theorem rule_c2f43f6bf354_6 (e : Evidence) (cs : List Claim) :
    review check_c2f43f6bf354_6 e cs = .matchesText ↔ applies check_c2f43f6bf354_6 e cs :=
  matches_iff check_c2f43f6bf354_6 e cs
example : tests check_c2f43f6bf354_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第十七条（节选）　支持整车企业发挥带动作用，扩大配套市场，推动聚链成群；
政策表述与事项
-/
def check_99ba332f51f2_17 : Rule := ⟨"", [.support], .none, "整车企业发挥带动作用，扩大配套市场，推动聚链成群"⟩
theorem rule_99ba332f51f2_17 (e : Evidence) (cs : List Claim) :
    review check_99ba332f51f2_17 e cs = .matchesText ↔ applies check_99ba332f51f2_17 e cs :=
  matches_iff check_99ba332f51f2_17 e cs
example : tests check_99ba332f51f2_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第二十四条（节选）　支持装备制造企业研制智能制造装备、智能施工装备以及智能化的能源装备、动力装备、低空装备、通航装备、农机装备、检测装备，加强新型智能传感器、智能测量仪表、工业控制系统、网络通信模块等智能核心装置的集成应用，提升智能装备供给能力。
政策表述与事项
-/
def check_99ba332f51f2_24 : Rule := ⟨"", [.support], .none, "装备制造企业研制智能制造装备、智能施工装备以及智能化的能源装备、动力装备、低空装备、通航装备、农机装备、检测装备，加强新型智能传感器、智能测量仪表、工业控制系统、网络通信模块等智能核心装置的集成应用，提升智能装备供给能力"⟩
theorem rule_99ba332f51f2_24 (e : Evidence) (cs : List Claim) :
    review check_99ba332f51f2_24 e cs = .matchesText ↔ applies check_99ba332f51f2_24 e cs :=
  matches_iff check_99ba332f51f2_24 e cs
example : tests check_99ba332f51f2_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第三十二条（节选）　鼓励和支持企业、高等学校、科研机构、学会、行业协会等围绕产业数字化转型，提供诊断咨询、应用培训、测试评估等服务。
政策表述与事项
-/
def check_99ba332f51f2_32 : Rule := ⟨"", [.encourage, .support], .none, "企业、高等学校、科研机构、学会、行业协会等围绕产业数字化转型，提供诊断咨询、应用培训、测试评估等服务"⟩
theorem rule_99ba332f51f2_32 (e : Evidence) (cs : List Claim) :
    review check_99ba332f51f2_32 e cs = .matchesText ↔ applies check_99ba332f51f2_32 e cs :=
  matches_iff check_99ba332f51f2_32 e cs
example : tests check_99ba332f51f2_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第三十九条（节选）　支持行业性、产业化数据商发展，有序培育数据集成、质量评价、数据经纪、合规认证、安全审计、资产评估等第三方专业服务机构。
政策表述与事项
-/
def check_99ba332f51f2_39 : Rule := ⟨"", [.support], .none, "行业性、产业化数据商发展，有序培育数据集成、质量评价、数据经纪、合规认证、安全审计、资产评估等第三方专业服务机构"⟩
theorem rule_99ba332f51f2_39 (e : Evidence) (cs : List Claim) :
    review check_99ba332f51f2_39 e cs = .matchesText ↔ applies check_99ba332f51f2_39 e cs :=
  matches_iff check_99ba332f51f2_39 e cs
example : tests check_99ba332f51f2_39 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第四十四条（节选）　本市支持举办数字经济领域的国内国际展览、赛事、论坛等活动，搭建展示、交易、交流、合作平台。
政策表述与事项
-/
def check_99ba332f51f2_44 : Rule := ⟨"本市", [.support], .none, "举办数字经济领域的国内国际展览、赛事、论坛等活动，搭建展示、交易、交流、合作平台"⟩
theorem rule_99ba332f51f2_44 (e : Evidence) (cs : List Claim) :
    review check_99ba332f51f2_44 e cs = .matchesText ↔ applies check_99ba332f51f2_44 e cs :=
  matches_iff check_99ba332f51f2_44 e cs
example : tests check_99ba332f51f2_44 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第十一条（节选）　本市支持数据开发利用和应用创新，规范数据高效便利安全流通，促进人工智能、智能网联新能源汽车、电子信息、软件、数字内容等数字产业创新发展。
政策表述与事项
-/
def check_6bd4072b5580_11 : Rule := ⟨"本市", [.support], .none, "数据开发利用和应用创新，规范数据高效便利安全流通，促进人工智能、智能网联新能源汽车、电子信息、软件、数字内容等数字产业创新发展"⟩
theorem rule_6bd4072b5580_11 (e : Evidence) (cs : List Claim) :
    review check_6bd4072b5580_11 e cs = .matchesText ↔ applies check_6bd4072b5580_11 e cs :=
  matches_iff check_6bd4072b5580_11 e cs
example : tests check_6bd4072b5580_11 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第十五条（节选）　鼓励旅游经营者依托本市社会资源开发旅游产品，创新文化旅游、温泉旅游、邮轮旅游、会展旅游、体育旅游、乡村旅游、研学旅游、自驾旅游、健康旅游、工业旅游和都市旅游等旅游产品，实现旅游业与相关产业融合发展。
政策表述与事项
-/
def check_f9de6045d20c_15 : Rule := ⟨"", [.encourage], .none, "旅游经营者依托本市社会资源开发旅游产品，创新文化旅游、温泉旅游、邮轮旅游、会展旅游、体育旅游、乡村旅游、研学旅游、自驾旅游、健康旅游、工业旅游和都市旅游等旅游产品，实现旅游业与相关产业融合发展"⟩
theorem rule_f9de6045d20c_15 (e : Evidence) (cs : List Claim) :
    review check_f9de6045d20c_15 e cs = .matchesText ↔ applies check_f9de6045d20c_15 e cs :=
  matches_iff check_f9de6045d20c_15 e cs
example : tests check_f9de6045d20c_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第十七条（节选）　鼓励和支持依法对温泉资源的保护、开发和利用，发展温泉养生、休闲、度假、医疗等旅游项目。
政策表述与事项
-/
def check_f9de6045d20c_17 : Rule := ⟨"", [.encourage, .support], .none, "依法对温泉资源的保护、开发和利用，发展温泉养生、休闲、度假、医疗等旅游项目"⟩
theorem rule_f9de6045d20c_17 (e : Evidence) (cs : List Claim) :
    review check_f9de6045d20c_17 e cs = .matchesText ↔ applies check_f9de6045d20c_17 e cs :=
  matches_iff check_f9de6045d20c_17 e cs
example : tests check_f9de6045d20c_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第十八条（节选）　鼓励旅游经营者建立旅游电子商务平台，为旅游者提供交通、住宿、餐饮、游览、购物、娱乐等网络信息查询、预订和支付等服务。
政策表述与事项
-/
def check_f9de6045d20c_18 : Rule := ⟨"", [.encourage], .none, "旅游经营者建立旅游电子商务平台，为旅游者提供交通、住宿、餐饮、游览、购物、娱乐等网络信息查询、预订和支付等服务"⟩
theorem rule_f9de6045d20c_18 (e : Evidence) (cs : List Claim) :
    review check_f9de6045d20c_18 e cs = .matchesText ↔ applies check_f9de6045d20c_18 e cs :=
  matches_iff check_f9de6045d20c_18 e cs
example : tests check_f9de6045d20c_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第十九条（节选）　鼓励单位和个人根据本市旅游资源的特点和市场需要，研究开发、升级换代、推广销售具有本地特色的旅游商品，加强知识产权保护，培育体现地方特色的旅游商品品牌。
政策表述与事项
-/
def check_f9de6045d20c_19 : Rule := ⟨"", [.encourage], .none, "单位和个人根据本市旅游资源的特点和市场需要，研究开发、升级换代、推广销售具有本地特色的旅游商品，加强知识产权保护，培育体现地方特色的旅游商品品牌"⟩
theorem rule_f9de6045d20c_19 (e : Evidence) (cs : List Claim) :
    review check_f9de6045d20c_19 e cs = .matchesText ↔ applies check_f9de6045d20c_19 e cs :=
  matches_iff check_f9de6045d20c_19 e cs
example : tests check_f9de6045d20c_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第二十五条（节选）　鼓励旅游经营者使用新能源、新材料、新技术，开发生态旅游产品，实现低碳、环保旅游。
政策表述与事项
-/
def check_f9de6045d20c_25 : Rule := ⟨"", [.encourage], .none, "旅游经营者使用新能源、新材料、新技术，开发生态旅游产品，实现低碳、环保旅游"⟩
theorem rule_f9de6045d20c_25 (e : Evidence) (cs : List Claim) :
    review check_f9de6045d20c_25 e cs = .matchesText ↔ applies check_f9de6045d20c_25 e cs :=
  matches_iff check_f9de6045d20c_25 e cs
example : tests check_f9de6045d20c_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第十四条（节选）　鼓励智能网联汽车产业与能源、交通、信息通信、人工智能、大数据、云计算等领域融合发展，加快构建产业互联、开放共享的智能网联汽车产业生态。
政策表述与事项
-/
def check_9b47cd5a9146_14 : Rule := ⟨"", [.encourage], .none, "智能网联汽车产业与能源、交通、信息通信、人工智能、大数据、云计算等领域融合发展，加快构建产业互联、开放共享的智能网联汽车产业生态"⟩
theorem rule_9b47cd5a9146_14 (e : Evidence) (cs : List Claim) :
    review check_9b47cd5a9146_14 e cs = .matchesText ↔ applies check_9b47cd5a9146_14 e cs :=
  matches_iff check_9b47cd5a9146_14 e cs
example : tests check_9b47cd5a9146_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第十八条（节选）　鼓励和支持通信运营企业根据智能网联汽车应用场景需求，优化升级通信网络，建设低时延、高可靠、高密度的智能网联汽车通信网络。
政策表述与事项
-/
def check_9b47cd5a9146_18 : Rule := ⟨"", [.encourage, .support], .none, "通信运营企业根据智能网联汽车应用场景需求，优化升级通信网络，建设低时延、高可靠、高密度的智能网联汽车通信网络"⟩
theorem rule_9b47cd5a9146_18 (e : Evidence) (cs : List Claim) :
    review check_9b47cd5a9146_18 e cs = .matchesText ↔ applies check_9b47cd5a9146_18 e cs :=
  matches_iff check_9b47cd5a9146_18 e cs
example : tests check_9b47cd5a9146_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第二十二条（节选）　支持符合条件的智能网联汽车按照国家和本市有关规定，开展自动驾驶功能道路测试、示范应用、示范运营，在完成示范运营的基础上，探索商业化运营，有序推进智能网联汽车自动驾驶全域应用。
政策表述与资格
-/
def check_9b47cd5a9146_22 : Rule := ⟨"", [.support], .qualification "符合条件的", "智能网联汽车按照国家和本市有关规定，开展自动驾驶功能道路测试、示范应用、示范运营，在完成示范运营的基础上，探索商业化运营，有序推进智能网联汽车自动驾驶全域应用"⟩
theorem rule_9b47cd5a9146_22 (e : Evidence) (cs : List Claim) :
    review check_9b47cd5a9146_22 e cs = .matchesText ↔ applies check_9b47cd5a9146_22 e cs :=
  matches_iff check_9b47cd5a9146_22 e cs
example : tests check_9b47cd5a9146_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第四十二条（节选）　支持企业、高等学校、科研机构和行业组织等主导或者参与制定、修订智能网联汽车相关国际标准、国家标准和行业标准，利用自主创新技术制定高质量的团体标准、企业标准。
政策表述与事项
-/
def check_9b47cd5a9146_42 : Rule := ⟨"", [.support], .none, "企业、高等学校、科研机构和行业组织等主导或者参与制定、修订智能网联汽车相关国际标准、国家标准和行业标准，利用自主创新技术制定高质量的团体标准、企业标准"⟩
theorem rule_9b47cd5a9146_42 (e : Evidence) (cs : List Claim) :
    review check_9b47cd5a9146_42 e cs = .matchesText ↔ applies check_9b47cd5a9146_42 e cs :=
  matches_iff check_9b47cd5a9146_42 e cs
example : tests check_9b47cd5a9146_42 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第四十四条（节选）　鼓励保险机构开发适应智能网联汽车特点的保险产品，为智能网联汽车相关主体提供保险服务。
政策表述与事项
-/
def check_9b47cd5a9146_44 : Rule := ⟨"", [.encourage], .none, "保险机构开发适应智能网联汽车特点的保险产品，为智能网联汽车相关主体提供保险服务"⟩
theorem rule_9b47cd5a9146_44 (e : Evidence) (cs : List Claim) :
    review check_9b47cd5a9146_44 e cs = .matchesText ↔ applies check_9b47cd5a9146_44 e cs :=
  matches_iff check_9b47cd5a9146_44 e cs
example : tests check_9b47cd5a9146_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第七条（节选）　鼓励研究、推广应用村镇供水先进技术、工艺、设备和材料，提高工程建设质量和供水水质。
政策表述与事项
-/
def check_c4c5ea623b58_7 : Rule := ⟨"", [.encourage], .none, "研究、推广应用村镇供水先进技术、工艺、设备和材料，提高工程建设质量和供水水质"⟩
theorem rule_c4c5ea623b58_7 (e : Evidence) (cs : List Claim) :
    review check_c4c5ea623b58_7 e cs = .matchesText ↔ applies check_c4c5ea623b58_7 e cs :=
  matches_iff check_c4c5ea623b58_7 e cs
example : tests check_c4c5ea623b58_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第九条（节选）　鼓励在村镇规划、建设和管理中，选用适宜村镇建设的节能、节地、节水、节材和有利于保护环境的新型建筑技术和材料，开发、推广和应用建筑产业化部品部件及技术。
政策表述与事项
-/
def check_1130839cb8ba_9 : Rule := ⟨"", [.encourage], .none, "在村镇规划、建设和管理中，选用适宜村镇建设的节能、节地、节水、节材和有利于保护环境的新型建筑技术和材料，开发、推广和应用建筑产业化部品部件及技术"⟩
theorem rule_1130839cb8ba_9 (e : Evidence) (cs : List Claim) :
    review check_1130839cb8ba_9 e cs = .matchesText ↔ applies check_1130839cb8ba_9 e cs :=
  matches_iff check_1130839cb8ba_9 e cs
example : tests check_1130839cb8ba_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第四十七条（节选）　引导和鼓励社会资金用于名镇名村保护和利用。
政策表述与事项
-/
def check_1130839cb8ba_47 : Rule := ⟨"", [.guide, .encourage], .none, "社会资金用于名镇名村保护和利用"⟩
theorem rule_1130839cb8ba_47 (e : Evidence) (cs : List Claim) :
    review check_1130839cb8ba_47 e cs = .matchesText ↔ applies check_1130839cb8ba_47 e cs :=
  matches_iff check_1130839cb8ba_47 e cs
example : tests check_1130839cb8ba_47 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第七条（节选）　鼓励社会团体、企业联合其他区域的社会团体、企业开展标准化合作，提高产业协同效率。
政策表述与事项
-/
def check_3439c55e06f6_7 : Rule := ⟨"", [.encourage], .none, "社会团体、企业联合其他区域的社会团体、企业开展标准化合作，提高产业协同效率"⟩
theorem rule_3439c55e06f6_7 (e : Evidence) (cs : List Claim) :
    review check_3439c55e06f6_7 e cs = .matchesText ↔ applies check_3439c55e06f6_7 e cs :=
  matches_iff check_3439c55e06f6_7 e cs
example : tests check_3439c55e06f6_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第三十七条（节选）　本市支持高等院校开设标准化专业或者课程，开展标准化学历教育或者专业知识教育。
政策表述与事项
-/
def check_3439c55e06f6_37 : Rule := ⟨"本市", [.support], .none, "高等院校开设标准化专业或者课程，开展标准化学历教育或者专业知识教育"⟩
theorem rule_3439c55e06f6_37 (e : Evidence) (cs : List Claim) :
    review check_3439c55e06f6_37 e cs = .matchesText ↔ applies check_3439c55e06f6_37 e cs :=
  matches_iff check_3439c55e06f6_37 e cs
example : tests check_3439c55e06f6_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第二十七条（节选）　鼓励档案馆与高等院校、科研机构、新型智库以及其他组织建立合作关系，加强开发利用，强化资政编研，推动资源共享，为经济社会发展提供档案服务。
政策表述与事项
-/
def check_c2fc4ef72123_27 : Rule := ⟨"", [.encourage], .none, "档案馆与高等院校、科研机构、新型智库以及其他组织建立合作关系，加强开发利用，强化资政编研，推动资源共享，为经济社会发展提供档案服务"⟩
theorem rule_c2fc4ef72123_27 (e : Evidence) (cs : List Claim) :
    review check_c2fc4ef72123_27 e cs = .matchesText ↔ applies check_c2fc4ef72123_27 e cs :=
  matches_iff check_c2fc4ef72123_27 e cs
example : tests check_c2fc4ef72123_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第四十一条（节选）　鼓励档案馆以及机关、团体、企业事业单位和其他组织积极创造条件，开展数字档案馆（室）建设。
政策表述与事项
-/
def check_c2fc4ef72123_41 : Rule := ⟨"", [.encourage], .none, "档案馆以及机关、团体、企业事业单位和其他组织积极创造条件，开展数字档案馆（室）建设"⟩
theorem rule_c2fc4ef72123_41 (e : Evidence) (cs : List Claim) :
    review check_c2fc4ef72123_41 e cs = .matchesText ↔ applies check_c2fc4ef72123_41 e cs :=
  matches_iff check_c2fc4ef72123_41 e cs
example : tests check_c2fc4ef72123_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第五十一条（节选）　鼓励和支持航空运输企业、航空物流企业在本市设立运营基地，加大运力投入，打造航空货运网络体系和航空物流中心。
政策表述与事项
-/
def check_aeaff8dfa986_51 : Rule := ⟨"", [.encourage, .support], .none, "航空运输企业、航空物流企业在本市设立运营基地，加大运力投入，打造航空货运网络体系和航空物流中心"⟩
theorem rule_aeaff8dfa986_51 (e : Evidence) (cs : List Claim) :
    review check_aeaff8dfa986_51 e cs = .matchesText ↔ applies check_aeaff8dfa986_51 e cs :=
  matches_iff check_aeaff8dfa986_51 e cs
example : tests check_aeaff8dfa986_51 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第五十二条（节选）　鼓励支线航空运输企业与其他航空运输企业开展合作，建立干线、支线协同发展网络，推动支线航空运输与旅游资源市场开发相结合。
政策表述与事项
-/
def check_aeaff8dfa986_52 : Rule := ⟨"", [.encourage], .none, "支线航空运输企业与其他航空运输企业开展合作，建立干线、支线协同发展网络，推动支线航空运输与旅游资源市场开发相结合"⟩
theorem rule_aeaff8dfa986_52 (e : Evidence) (cs : List Claim) :
    review check_aeaff8dfa986_52 e cs = .matchesText ↔ applies check_aeaff8dfa986_52 e cs :=
  matches_iff check_aeaff8dfa986_52 e cs
example : tests check_aeaff8dfa986_52 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第十七条（节选）　鼓励和支持民营经济组织通过出资入股、收购股权、认购可转债、股权置换等方式，依法参与国有企业改革、国有资产盘活等，提高资源利用效率。
政策表述与事项
-/
def check_b9136bcbbbc2_17 : Rule := ⟨"", [.encourage, .support], .none, "民营经济组织通过出资入股、收购股权、认购可转债、股权置换等方式，依法参与国有企业改革、国有资产盘活等，提高资源利用效率"⟩
theorem rule_b9136bcbbbc2_17 (e : Evidence) (cs : List Claim) :
    review check_b9136bcbbbc2_17 e cs = .matchesText ↔ applies check_b9136bcbbbc2_17 e cs :=
  matches_iff check_b9136bcbbbc2_17 e cs
example : tests check_b9136bcbbbc2_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第十九条（节选）　鼓励和支持民营经济组织参与建设现代制造业集群体系和投资生产性服务业，拓展民营经济组织投资空间，释放民间投资活力。
政策表述与事项
-/
def check_b9136bcbbbc2_19 : Rule := ⟨"", [.encourage, .support], .none, "民营经济组织参与建设现代制造业集群体系和投资生产性服务业，拓展民营经济组织投资空间，释放民间投资活力"⟩
theorem rule_b9136bcbbbc2_19 (e : Evidence) (cs : List Claim) :
    review check_b9136bcbbbc2_19 e cs = .matchesText ↔ applies check_b9136bcbbbc2_19 e cs :=
  matches_iff check_b9136bcbbbc2_19 e cs
example : tests check_b9136bcbbbc2_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第二十六条（节选）　支持符合条件的民营经济组织依法依规在境内境外资本市场上市，或者在全国中小企业股份转让系统和区域性股权市场挂牌，通过发行股票、债券等多种方式平等获得直接融资。
政策表述与资格
-/
def check_b9136bcbbbc2_26 : Rule := ⟨"", [.support], .qualification "符合条件的", "民营经济组织依法依规在境内境外资本市场上市，或者在全国中小企业股份转让系统和区域性股权市场挂牌，通过发行股票、债券等多种方式平等获得直接融资"⟩
theorem rule_b9136bcbbbc2_26 (e : Evidence) (cs : List Claim) :
    review check_b9136bcbbbc2_26 e cs = .matchesText ↔ applies check_b9136bcbbbc2_26 e cs :=
  matches_iff check_b9136bcbbbc2_26 e cs
example : tests check_b9136bcbbbc2_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第二十七条（节选）　鼓励国有投资基金投资种子期、初创期、成长期民营经济组织，促进民营经济组织创新创业、产业升级。
政策表述与事项
-/
def check_b9136bcbbbc2_27 : Rule := ⟨"", [.encourage], .none, "国有投资基金投资种子期、初创期、成长期民营经济组织，促进民营经济组织创新创业、产业升级"⟩
theorem rule_b9136bcbbbc2_27 (e : Evidence) (cs : List Claim) :
    review check_b9136bcbbbc2_27 e cs = .matchesText ↔ applies check_b9136bcbbbc2_27 e cs :=
  matches_iff check_b9136bcbbbc2_27 e cs
example : tests check_b9136bcbbbc2_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第二十八条（节选）　支持征信机构为民营经济组织融资提供多元化征信产品与服务，增加信用信息有效供给。
政策表述与事项
-/
def check_b9136bcbbbc2_28 : Rule := ⟨"", [.support], .none, "征信机构为民营经济组织融资提供多元化征信产品与服务，增加信用信息有效供给"⟩
theorem rule_b9136bcbbbc2_28 (e : Evidence) (cs : List Claim) :
    review check_b9136bcbbbc2_28 e cs = .matchesText ↔ applies check_b9136bcbbbc2_28 e cs :=
  matches_iff check_b9136bcbbbc2_28 e cs
example : tests check_b9136bcbbbc2_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第三十二条（节选）　鼓励和支持各类企业和高等学校、科研院所、职业学校与民营经济组织以合作开发、委托开发、组建产学研联合体、建立创新联盟等多种形式开展技术交流和成果转移转化，推动产学研深度融合，提升产业技术创新能力。
政策表述与事项
-/
def check_b9136bcbbbc2_32 : Rule := ⟨"", [.encourage, .support], .none, "各类企业和高等学校、科研院所、职业学校与民营经济组织以合作开发、委托开发、组建产学研联合体、建立创新联盟等多种形式开展技术交流和成果转移转化，推动产学研深度融合，提升产业技术创新能力"⟩
theorem rule_b9136bcbbbc2_32 (e : Evidence) (cs : List Claim) :
    review check_b9136bcbbbc2_32 e cs = .matchesText ↔ applies check_b9136bcbbbc2_32 e cs :=
  matches_iff check_b9136bcbbbc2_32 e cs
example : tests check_b9136bcbbbc2_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第三十八条（节选）　鼓励广播、电视、报刊、网络等媒体刊播气象防灾减灾公益广告，宣传气象灾害防御法律、法规和科学知识。
政策表述与事项
-/
def check_655ed2704514_38 : Rule := ⟨"", [.encourage], .none, "广播、电视、报刊、网络等媒体刊播气象防灾减灾公益广告，宣传气象灾害防御法律、法规和科学知识"⟩
theorem rule_655ed2704514_38 (e : Evidence) (cs : List Claim) :
    review check_655ed2704514_38 e cs = .matchesText ↔ applies check_655ed2704514_38 e cs :=
  matches_iff check_655ed2704514_38 e cs
example : tests check_655ed2704514_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第二十六条（节选）　鼓励企业事业单位和其他生产经营者根据环境安全的需要，投保环境污染责任保险。
政策表述与事项
-/
def check_a2ce1adef102_26 : Rule := ⟨"", [.encourage], .none, "企业事业单位和其他生产经营者根据环境安全的需要，投保环境污染责任保险"⟩
theorem rule_a2ce1adef102_26 (e : Evidence) (cs : List Claim) :
    review check_a2ce1adef102_26 e cs = .matchesText ↔ applies check_a2ce1adef102_26 e cs :=
  matches_iff check_a2ce1adef102_26 e cs
example : tests check_a2ce1adef102_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第四十七条（节选）　鼓励和支持采取种植和养殖相结合等方式消纳利用畜禽养殖废弃物，促进畜禽粪便、污水等废弃物就地就近利用。
政策表述与事项
-/
def check_a2ce1adef102_47 : Rule := ⟨"", [.encourage, .support], .none, "采取种植和养殖相结合等方式消纳利用畜禽养殖废弃物，促进畜禽粪便、污水等废弃物就地就近利用"⟩
theorem rule_a2ce1adef102_47 (e : Evidence) (cs : List Claim) :
    review check_a2ce1adef102_47 e cs = .matchesText ↔ applies check_a2ce1adef102_47 e cs :=
  matches_iff check_a2ce1adef102_47 e cs
example : tests check_a2ce1adef102_47 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第七条（节选）　鼓励和支持河流管理保护科学研究、技术创新、人才培训，推动科技成果转化。
政策表述与事项
-/
def check_f39c581669da_7 : Rule := ⟨"", [.encourage, .support], .none, "河流管理保护科学研究、技术创新、人才培训，推动科技成果转化"⟩
theorem rule_f39c581669da_7 (e : Evidence) (cs : List Claim) :
    review check_f39c581669da_7 e cs = .matchesText ↔ applies check_f39c581669da_7 e cs :=
  matches_iff check_f39c581669da_7 e cs
example : tests check_f39c581669da_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第八条（节选）　鼓励公民、法人和非法人组织以捐资、志愿行动等方式，参与河流管理保护与监督。
政策表述与事项
-/
def check_f39c581669da_8 : Rule := ⟨"", [.encourage], .none, "公民、法人和非法人组织以捐资、志愿行动等方式，参与河流管理保护与监督"⟩
theorem rule_f39c581669da_8 (e : Evidence) (cs : List Claim) :
    review check_f39c581669da_8 e cs = .matchesText ↔ applies check_f39c581669da_8 e cs :=
  matches_iff check_f39c581669da_8 e cs
example : tests check_f39c581669da_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第六条（节选）　本市鼓励和支持测绘地理信息领域的技术创新，采用先进的技术和装备，提高测绘地理信息水平，促进测绘地理信息成果的推广和应用，依法保护测绘地理信息成果的知识产权。
政策表述与事项
-/
def check_df27ece25c7e_6 : Rule := ⟨"本市", [.encourage, .support], .none, "测绘地理信息领域的技术创新，采用先进的技术和装备，提高测绘地理信息水平，促进测绘地理信息成果的推广和应用，依法保护测绘地理信息成果的知识产权"⟩
theorem rule_df27ece25c7e_6 (e : Evidence) (cs : List Claim) :
    review check_df27ece25c7e_6 e cs = .matchesText ↔ applies check_df27ece25c7e_6 e cs :=
  matches_iff check_df27ece25c7e_6 e cs
example : tests check_df27ece25c7e_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第九条（节选）　鼓励、引导单位和个人采用消防安全地方标准。
政策表述与事项
-/
def check_e044c29a15fc_9 : Rule := ⟨"", [.encourage, .guide], .none, "单位和个人采用消防安全地方标准"⟩
theorem rule_e044c29a15fc_9 (e : Evidence) (cs : List Claim) :
    review check_e044c29a15fc_9 e cs = .matchesText ↔ applies check_e044c29a15fc_9 e cs :=
  matches_iff check_e044c29a15fc_9 e cs
example : tests check_e044c29a15fc_9 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第十一条（节选）　支持和鼓励社会力量开展消防宣传、火灾预防、消防安全救助等公益活动，捐资用于消防设施和消防装备建设。
政策表述与事项
-/
def check_e044c29a15fc_11 : Rule := ⟨"", [.support, .encourage], .none, "社会力量开展消防宣传、火灾预防、消防安全救助等公益活动，捐资用于消防设施和消防装备建设"⟩
theorem rule_e044c29a15fc_11 (e : Evidence) (cs : List Claim) :
    review check_e044c29a15fc_11 e cs = .matchesText ↔ applies check_e044c29a15fc_11 e cs :=
  matches_iff check_e044c29a15fc_11 e cs
example : tests check_e044c29a15fc_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文节选
第十条（节选）　鼓励和支持公民、法人和其他组织，以宣传教育、志愿服务、捐赠等形式参与湿地保护。
政策表述与事项
-/
def check_9640681e89ec_10 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织，以宣传教育、志愿服务、捐赠等形式参与湿地保护"⟩
theorem rule_9640681e89ec_10 (e : Evidence) (cs : List Claim) :
    review check_9640681e89ec_10 e cs = .matchesText ↔ applies check_9640681e89ec_10 e cs :=
  matches_iff check_9640681e89ec_10 e cs
example : tests check_9640681e89ec_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第七条（节选）　鼓励采用新技术、新方法，促进互联网与物业管理深度融合，提升物业管理质量和服务水平，推动物业服务向智能、绿色方向发展。
政策表述与事项
-/
def check_53b44a05d5c7_7 : Rule := ⟨"", [.encourage], .none, "采用新技术、新方法，促进互联网与物业管理深度融合，提升物业管理质量和服务水平，推动物业服务向智能、绿色方向发展"⟩
theorem rule_53b44a05d5c7_7 (e : Evidence) (cs : List Claim) :
    review check_53b44a05d5c7_7 e cs = .matchesText ↔ applies check_53b44a05d5c7_7 e cs :=
  matches_iff check_53b44a05d5c7_7 e cs
example : tests check_53b44a05d5c7_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第二十一条（节选）　鼓励和引导业主采用业主决策信息系统举行业主大会会议，提倡采用信息化技术手段改进业主大会表决方式。
政策表述与事项
-/
def check_53b44a05d5c7_21 : Rule := ⟨"", [.encourage, .guide], .none, "业主采用业主决策信息系统举行业主大会会议，提倡采用信息化技术手段改进业主大会表决方式"⟩
theorem rule_53b44a05d5c7_21 (e : Evidence) (cs : List Claim) :
    review check_53b44a05d5c7_21 e cs = .matchesText ↔ applies check_53b44a05d5c7_21 e cs :=
  matches_iff check_53b44a05d5c7_21 e cs
example : tests check_53b44a05d5c7_21 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第八条（节选）　鼓励特种设备生产、经营、使用单位和检验、检测机构采用物联网、大数据、云计算以及其他先进技术和推荐性国家标准，提高特种设备安全性能和风险管理水平，促进特种设备节能降耗，增强事故防范和应急救援的能力。
政策表述与事项
-/
def check_27101f8a98b3_8 : Rule := ⟨"", [.encourage], .none, "特种设备生产、经营、使用单位和检验、检测机构采用物联网、大数据、云计算以及其他先进技术和推荐性国家标准，提高特种设备安全性能和风险管理水平，促进特种设备节能降耗，增强事故防范和应急救援的能力"⟩
theorem rule_27101f8a98b3_8 (e : Evidence) (cs : List Claim) :
    review check_27101f8a98b3_8 e cs = .matchesText ↔ applies check_27101f8a98b3_8 e cs :=
  matches_iff check_27101f8a98b3_8 e cs
example : tests check_27101f8a98b3_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文节选
第十一条（节选）　鼓励各类网络平台积极参与生态文明宣传，在信息推送、公益广告投放等方面优先保障生态文明相关内容。
政策表述与事项
-/
def check_37dd5b3ab33a_11 : Rule := ⟨"", [.encourage], .none, "各类网络平台积极参与生态文明宣传，在信息推送、公益广告投放等方面优先保障生态文明相关内容"⟩
theorem rule_37dd5b3ab33a_11 (e : Evidence) (cs : List Claim) :
    review check_37dd5b3ab33a_11 e cs = .matchesText ↔ applies check_37dd5b3ab33a_11 e cs :=
  matches_iff check_37dd5b3ab33a_11 e cs
example : tests check_37dd5b3ab33a_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文节选
第十二条（节选）　鼓励车站、港口、码头、机场、商场、公园、展览馆等公共场所，利用宣传栏、广告牌、显示屏、广播等载体开展生态文明宣传。
政策表述与事项
-/
def check_37dd5b3ab33a_12 : Rule := ⟨"", [.encourage], .none, "车站、港口、码头、机场、商场、公园、展览馆等公共场所，利用宣传栏、广告牌、显示屏、广播等载体开展生态文明宣传"⟩
theorem rule_37dd5b3ab33a_12 (e : Evidence) (cs : List Claim) :
    review check_37dd5b3ab33a_12 e cs = .matchesText ↔ applies check_37dd5b3ab33a_12 e cs :=
  matches_iff check_37dd5b3ab33a_12 e cs
example : tests check_37dd5b3ab33a_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文节选
第十五条（节选）　鼓励依托节庆民俗、文化交流、文旅推介、展示展览、自然教育等活动，推介具有地方特色的生态文化。
政策表述与事项
-/
def check_37dd5b3ab33a_15 : Rule := ⟨"", [.encourage], .none, "依托节庆民俗、文化交流、文旅推介、展示展览、自然教育等活动，推介具有地方特色的生态文化"⟩
theorem rule_37dd5b3ab33a_15 (e : Evidence) (cs : List Claim) :
    review check_37dd5b3ab33a_15 e cs = .matchesText ↔ applies check_37dd5b3ab33a_15 e cs :=
  matches_iff check_37dd5b3ab33a_15 e cs
example : tests check_37dd5b3ab33a_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市生态文明宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c5519501179b
原文节选
第二十七条（节选）　鼓励和引导社会资本参与生态文明宣传教育活动。
政策表述与事项
-/
def check_37dd5b3ab33a_27 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本参与生态文明宣传教育活动"⟩
theorem rule_37dd5b3ab33a_27 (e : Evidence) (cs : List Claim) :
    review check_37dd5b3ab33a_27 e cs = .matchesText ↔ applies check_37dd5b3ab33a_27 e cs :=
  matches_iff check_37dd5b3ab33a_27 e cs
example : tests check_37dd5b3ab33a_27 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第十二条（节选）　本市鼓励和支持生活垃圾管理领域的科技创新，促进新技术、新工艺、新材料、新设备等的研究开发、成果转化和推广应用，推动生活垃圾相关产业与现代制造业、现代物流业、现代服务业、现代农业等产业融合发展，推进生活垃圾管理工作信息化、智能化。
政策表述与事项
-/
def check_087a2ec4ec71_12 : Rule := ⟨"本市", [.encourage, .support], .none, "生活垃圾管理领域的科技创新，促进新技术、新工艺、新材料、新设备等的研究开发、成果转化和推广应用，推动生活垃圾相关产业与现代制造业、现代物流业、现代服务业、现代农业等产业融合发展，推进生活垃圾管理工作信息化、智能化"⟩
theorem rule_087a2ec4ec71_12 (e : Evidence) (cs : List Claim) :
    review check_087a2ec4ec71_12 e cs = .matchesText ↔ applies check_087a2ec4ec71_12 e cs :=
  matches_iff check_087a2ec4ec71_12 e cs
example : tests check_087a2ec4ec71_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第二十一条（节选）　鼓励有条件的农贸市场安装符合标准的厨余垃圾处理设施，进行就地处理。
政策表述与资格
-/
def check_087a2ec4ec71_21 : Rule := ⟨"", [.encourage], .qualification "有条件的", "农贸市场安装符合标准的厨余垃圾处理设施，进行就地处理"⟩
theorem rule_087a2ec4ec71_21 (e : Evidence) (cs : List Claim) :
    review check_087a2ec4ec71_21 e cs = .matchesText ↔ applies check_087a2ec4ec71_21 e cs :=
  matches_iff check_087a2ec4ec71_21 e cs
example : tests check_087a2ec4ec71_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第三十条（节选）　鼓励志愿服务组织和志愿者开展生活垃圾源头减量、分类投放的宣传、示范和监督等活动，参与生活垃圾治理。
政策表述与事项
-/
def check_087a2ec4ec71_30 : Rule := ⟨"", [.encourage], .none, "志愿服务组织和志愿者开展生活垃圾源头减量、分类投放的宣传、示范和监督等活动，参与生活垃圾治理"⟩
theorem rule_087a2ec4ec71_30 (e : Evidence) (cs : List Claim) :
    review check_087a2ec4ec71_30 e cs = .matchesText ↔ applies check_087a2ec4ec71_30 e cs :=
  matches_iff check_087a2ec4ec71_30 e cs
example : tests check_087a2ec4ec71_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第四十三条（节选）　鼓励生产者、销售者通过自主回收、联合回收或者委托回收等模式，提高废弃产品和包装物的回收再利用率。
政策表述与事项
-/
def check_087a2ec4ec71_43 : Rule := ⟨"", [.encourage], .none, "生产者、销售者通过自主回收、联合回收或者委托回收等模式，提高废弃产品和包装物的回收再利用率"⟩
theorem rule_087a2ec4ec71_43 (e : Evidence) (cs : List Claim) :
    review check_087a2ec4ec71_43 e cs = .matchesText ↔ applies check_087a2ec4ec71_43 e cs :=
  matches_iff check_087a2ec4ec71_43 e cs
example : tests check_087a2ec4ec71_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第四十五条（节选）　鼓励单位和个人使用可循环利用的产品，通过线上、线下交易等方式，促进闲置物品再使用。
政策表述与事项
-/
def check_087a2ec4ec71_45 : Rule := ⟨"", [.encourage], .none, "单位和个人使用可循环利用的产品，通过线上、线下交易等方式，促进闲置物品再使用"⟩
theorem rule_087a2ec4ec71_45 (e : Evidence) (cs : List Claim) :
    review check_087a2ec4ec71_45 e cs = .matchesText ↔ applies check_087a2ec4ec71_45 e cs :=
  matches_iff check_087a2ec4ec71_45 e cs
example : tests check_087a2ec4ec71_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第二十五条（节选）　鼓励商会、行业协会、民办非企业单位、商事仲裁机构、律师事务所、公证机构等依法成立商事调解组织，在投资、贸易、金融等领域提供商事调解服务。
政策表述与事项
-/
def check_1200e13e8daf_25 : Rule := ⟨"", [.encourage], .none, "商会、行业协会、民办非企业单位、商事仲裁机构、律师事务所、公证机构等依法成立商事调解组织，在投资、贸易、金融等领域提供商事调解服务"⟩
theorem rule_1200e13e8daf_25 (e : Evidence) (cs : List Claim) :
    review check_1200e13e8daf_25 e cs = .matchesText ↔ applies check_1200e13e8daf_25 e cs :=
  matches_iff check_1200e13e8daf_25 e cs
example : tests check_1200e13e8daf_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第十二条（节选）　鼓励和支持企业、高等学校、科研机构等单位和个人加强自主创新，提升知识产权高质量创造能力，培育重点产业高价值知识产权，促进知识产权高效益运用。
政策表述与事项
-/
def check_cadb0a146849_12 : Rule := ⟨"", [.encourage, .support], .none, "企业、高等学校、科研机构等单位和个人加强自主创新，提升知识产权高质量创造能力，培育重点产业高价值知识产权，促进知识产权高效益运用"⟩
theorem rule_cadb0a146849_12 (e : Evidence) (cs : List Claim) :
    review check_cadb0a146849_12 e cs = .matchesText ↔ applies check_cadb0a146849_12 e cs :=
  matches_iff check_cadb0a146849_12 e cs
example : tests check_cadb0a146849_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第四十二条（节选）　鼓励公证机构创新知识产权保护公证证明方式，优化公证流程，依托电子签名、数据加密等技术为申请人提供远程公证服务。
政策表述与事项
-/
def check_cadb0a146849_42 : Rule := ⟨"", [.encourage], .none, "公证机构创新知识产权保护公证证明方式，优化公证流程，依托电子签名、数据加密等技术为申请人提供远程公证服务"⟩
theorem rule_cadb0a146849_42 (e : Evidence) (cs : List Claim) :
    review check_cadb0a146849_42 e cs = .matchesText ↔ applies check_cadb0a146849_42 e cs :=
  matches_iff check_cadb0a146849_42 e cs
example : tests check_cadb0a146849_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第五十条（节选）　鼓励企业、行业协会、商会等建立境外知识产权维权联盟，设立境外维权援助互助基金，提高境外知识产权风险防范和纠纷应对能力。
政策表述与事项
-/
def check_cadb0a146849_50 : Rule := ⟨"", [.encourage], .none, "企业、行业协会、商会等建立境外知识产权维权联盟，设立境外维权援助互助基金，提高境外知识产权风险防范和纠纷应对能力"⟩
theorem rule_cadb0a146849_50 (e : Evidence) (cs : List Claim) :
    review check_cadb0a146849_50 e cs = .matchesText ↔ applies check_cadb0a146849_50 e cs :=
  matches_iff check_cadb0a146849_50 e cs
example : tests check_cadb0a146849_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第二十五条（节选）　鼓励建立公共信用信息和市场信用信息的互通融合机制，推动公共信用信息和市场信用信息的互通、共享，创新社会信用信息应用。
政策表述与事项
-/
def check_380fb232551f_25 : Rule := ⟨"", [.encourage], .none, "建立公共信用信息和市场信用信息的互通融合机制，推动公共信用信息和市场信用信息的互通、共享，创新社会信用信息应用"⟩
theorem rule_380fb232551f_25 (e : Evidence) (cs : List Claim) :
    review check_380fb232551f_25 e cs = .matchesText ↔ applies check_380fb232551f_25 e cs :=
  matches_iff check_380fb232551f_25 e cs
example : tests check_380fb232551f_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第三十八条（节选）　鼓励市场主体在进行生产经营、交易谈判等市场经济活动中利用信用信息对守信主体采取优惠便利、增加交易机会等降低市场交易成本的措施，对失信主体采取取消优惠、提高保证金等增加交易成本的措施。
政策表述与事项
-/
def check_380fb232551f_38 : Rule := ⟨"", [.encourage], .none, "市场主体在进行生产经营、交易谈判等市场经济活动中利用信用信息对守信主体采取优惠便利、增加交易机会等降低市场交易成本的措施，对失信主体采取取消优惠、提高保证金等增加交易成本的措施"⟩
theorem rule_380fb232551f_38 (e : Evidence) (cs : List Claim) :
    review check_380fb232551f_38 e cs = .matchesText ↔ applies check_380fb232551f_38 e cs :=
  matches_iff check_380fb232551f_38 e cs
example : tests check_380fb232551f_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第五十条（节选）　鼓励信用服务机构利用大数据、云计算、区块链、人工智能等技术开发具有自主知识产权的信用产品，满足社会需求。
政策表述与事项
-/
def check_380fb232551f_50 : Rule := ⟨"", [.encourage], .none, "信用服务机构利用大数据、云计算、区块链、人工智能等技术开发具有自主知识产权的信用产品，满足社会需求"⟩
theorem rule_380fb232551f_50 (e : Evidence) (cs : List Claim) :
    review check_380fb232551f_50 e cs = .matchesText ↔ applies check_380fb232551f_50 e cs :=
  matches_iff check_380fb232551f_50 e cs
example : tests check_380fb232551f_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第二十九条（节选）　鼓励并支持保险机构开展种业保险业务，探索制种保险保单质押增信模式，开发种业收入保险、种业科技研发保险、种子产品责任保险等保险产品。
政策表述与事项
-/
def check_a6e075c21a58_29 : Rule := ⟨"", [.encourage, .support], .none, "保险机构开展种业保险业务，探索制种保险保单质押增信模式，开发种业收入保险、种业科技研发保险、种子产品责任保险等保险产品"⟩
theorem rule_a6e075c21a58_29 (e : Evidence) (cs : List Claim) :
    review check_a6e075c21a58_29 e cs = .matchesText ↔ applies check_a6e075c21a58_29 e cs :=
  matches_iff check_a6e075c21a58_29 e cs
example : tests check_a6e075c21a58_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第六条（节选）　鼓励不同领域、不同专业之间开展科普交流，共享科普资源。
政策表述与事项
-/
def check_2d5068a3b091_6 : Rule := ⟨"", [.encourage], .none, "不同领域、不同专业之间开展科普交流，共享科普资源"⟩
theorem rule_2d5068a3b091_6 (e : Evidence) (cs : List Claim) :
    review check_2d5068a3b091_6 e cs = .matchesText ↔ applies check_2d5068a3b091_6 e cs :=
  matches_iff check_2d5068a3b091_6 e cs
example : tests check_2d5068a3b091_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第十九条（节选）　鼓励企业创办行业或者企业展览馆、博物馆等科普设施，利用自身的产品、技术和设施优势，面向公众开展形式多样的科普活动，展示行业与企业的科技实力。
政策表述与事项
-/
def check_2d5068a3b091_19 : Rule := ⟨"", [.encourage], .none, "企业创办行业或者企业展览馆、博物馆等科普设施，利用自身的产品、技术和设施优势，面向公众开展形式多样的科普活动，展示行业与企业的科技实力"⟩
theorem rule_2d5068a3b091_19 (e : Evidence) (cs : List Claim) :
    review check_2d5068a3b091_19 e cs = .matchesText ↔ applies check_2d5068a3b091_19 e cs :=
  matches_iff check_2d5068a3b091_19 e cs
example : tests check_2d5068a3b091_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第二十一条（节选）　鼓励在高等学校周边布局建设创新生态圈、创新科技园等孵化载体，推动科技成果就近转移转化、培养科技创新人才、孵化培育科技型企业。
政策表述与事项
-/
def check_5d8cb914bc4c_21 : Rule := ⟨"", [.encourage], .none, "在高等学校周边布局建设创新生态圈、创新科技园等孵化载体，推动科技成果就近转移转化、培养科技创新人才、孵化培育科技型企业"⟩
theorem rule_5d8cb914bc4c_21 (e : Evidence) (cs : List Claim) :
    review check_5d8cb914bc4c_21 e cs = .matchesText ↔ applies check_5d8cb914bc4c_21 e cs :=
  matches_iff check_5d8cb914bc4c_21 e cs
example : tests check_5d8cb914bc4c_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第二十五条（节选）　支持科技领军企业牵头组建创新联合体，加强共性技术平台建设，协同开展关键核心技术研发攻关与创新突破，参与产业政策、创新政策制定，推动产业链上中下游、大中小企业融通创新。
政策表述与事项
-/
def check_5d8cb914bc4c_25 : Rule := ⟨"", [.support], .none, "科技领军企业牵头组建创新联合体，加强共性技术平台建设，协同开展关键核心技术研发攻关与创新突破，参与产业政策、创新政策制定，推动产业链上中下游、大中小企业融通创新"⟩
theorem rule_5d8cb914bc4c_25 (e : Evidence) (cs : List Claim) :
    review check_5d8cb914bc4c_25 e cs = .matchesText ↔ applies check_5d8cb914bc4c_25 e cs :=
  matches_iff check_5d8cb914bc4c_25 e cs
example : tests check_5d8cb914bc4c_25 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第三十条（节选）　鼓励已经转制为企业的科学技术研究开发机构建立以市场为导向的技术创新机制，强化行业共性技术研发与服务功能。
政策表述与事项
-/
def check_5d8cb914bc4c_30 : Rule := ⟨"", [.encourage], .none, "已经转制为企业的科学技术研究开发机构建立以市场为导向的技术创新机制，强化行业共性技术研发与服务功能"⟩
theorem rule_5d8cb914bc4c_30 (e : Evidence) (cs : List Claim) :
    review check_5d8cb914bc4c_30 e cs = .matchesText ↔ applies check_5d8cb914bc4c_30 e cs :=
  matches_iff check_5d8cb914bc4c_30 e cs
example : tests check_5d8cb914bc4c_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第三十一条（节选）　鼓励新型研发机构制定现代化管理制度，实行理事会、董事会决策制和院长、所长、总经理负责制，根据法律法规和出资方协议制定章程，依照章程管理运行。
政策表述与事项
-/
def check_5d8cb914bc4c_31 : Rule := ⟨"", [.encourage], .none, "新型研发机构制定现代化管理制度，实行理事会、董事会决策制和院长、所长、总经理负责制，根据法律法规和出资方协议制定章程，依照章程管理运行"⟩
theorem rule_5d8cb914bc4c_31 (e : Evidence) (cs : List Claim) :
    review check_5d8cb914bc4c_31 e cs = .matchesText ↔ applies check_5d8cb914bc4c_31 e cs :=
  matches_iff check_5d8cb914bc4c_31 e cs
example : tests check_5d8cb914bc4c_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第三十八条（节选）　鼓励高等学校和科学技术研究开发机构对引进的高层次人才，开辟职称评审绿色通道。
政策表述与事项
-/
def check_5d8cb914bc4c_38 : Rule := ⟨"", [.encourage], .none, "高等学校和科学技术研究开发机构对引进的高层次人才，开辟职称评审绿色通道"⟩
theorem rule_5d8cb914bc4c_38 (e : Evidence) (cs : List Claim) :
    review check_5d8cb914bc4c_38 e cs = .matchesText ↔ applies check_5d8cb914bc4c_38 e cs :=
  matches_iff check_5d8cb914bc4c_38 e cs
example : tests check_5d8cb914bc4c_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第四十五条（节选）　支持两江协同创新区建设科技创新和产业创新的重要策源地，打造集技术研发、科技服务、成果交易、新产业培育于一体的多功能创新综合体，构建全要素全链条创新生态系统。
政策表述与事项
-/
def check_5d8cb914bc4c_45 : Rule := ⟨"", [.support], .none, "两江协同创新区建设科技创新和产业创新的重要策源地，打造集技术研发、科技服务、成果交易、新产业培育于一体的多功能创新综合体，构建全要素全链条创新生态系统"⟩
theorem rule_5d8cb914bc4c_45 (e : Evidence) (cs : List Claim) :
    review check_5d8cb914bc4c_45 e cs = .matchesText ↔ applies check_5d8cb914bc4c_45 e cs :=
  matches_iff check_5d8cb914bc4c_45 e cs
example : tests check_5d8cb914bc4c_45 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
