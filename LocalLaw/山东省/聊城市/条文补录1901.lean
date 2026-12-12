import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第二十七条（节选）　支持社会资本参与投资体育产业，建设体育设施，开发体育产品，提供体育服务。
政策表述与事项
-/
def check_b5d95046d618_27 : Rule := ⟨"", [.support], .none, "社会资本参与投资体育产业，建设体育设施，开发体育产品，提供体育服务"⟩
theorem rule_b5d95046d618_27 (e : Evidence) (cs : List Claim) :
    review check_b5d95046d618_27 e cs = .matchesText ↔ applies check_b5d95046d618_27 e cs :=
  matches_iff check_b5d95046d618_27 e cs
example : tests check_b5d95046d618_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第三十二条（节选）　鼓励利用公共体育用地、商业设施、废旧厂房、仓库等城市空间和场地设施资源，建设新型体育服务综合体，利用存量建设用地等场地资源，建设气膜体育场馆等新型体育场所。
政策表述与事项
-/
def check_b5d95046d618_32 : Rule := ⟨"", [.encourage], .none, "利用公共体育用地、商业设施、废旧厂房、仓库等城市空间和场地设施资源，建设新型体育服务综合体，利用存量建设用地等场地资源，建设气膜体育场馆等新型体育场所"⟩
theorem rule_b5d95046d618_32 (e : Evidence) (cs : List Claim) :
    review check_b5d95046d618_32 e cs = .matchesText ↔ applies check_b5d95046d618_32 e cs :=
  matches_iff check_b5d95046d618_32 e cs
example : tests check_b5d95046d618_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第六条（节选）　鼓励利用工业余热、清洁能源和可再生能源发展供热事业，推广应用节能、高效、环保、安全的供热新技术、新工艺、新设备、新材料，促进节能减排降耗。
政策表述与事项
-/
def check_4e48627bf47d_6 : Rule := ⟨"", [.encourage], .none, "利用工业余热、清洁能源和可再生能源发展供热事业，推广应用节能、高效、环保、安全的供热新技术、新工艺、新设备、新材料，促进节能减排降耗"⟩
theorem rule_4e48627bf47d_6 (e : Evidence) (cs : List Claim) :
    review check_4e48627bf47d_6 e cs = .matchesText ↔ applies check_4e48627bf47d_6 e cs :=
  matches_iff check_4e48627bf47d_6 e cs
example : tests check_4e48627bf47d_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第十八条（节选）　鼓励热源企业和供热企业建立与自身供热能力相适应的备用热源或者储热设施，提高热源保障能力和供热服务质量。
政策表述与事项
-/
def check_4e48627bf47d_18 : Rule := ⟨"", [.encourage], .none, "热源企业和供热企业建立与自身供热能力相适应的备用热源或者储热设施，提高热源保障能力和供热服务质量"⟩
theorem rule_4e48627bf47d_18 (e : Evidence) (cs : List Claim) :
    review check_4e48627bf47d_18 e cs = .matchesText ↔ applies check_4e48627bf47d_18 e cs :=
  matches_iff check_4e48627bf47d_18 e cs
example : tests check_4e48627bf47d_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第二十二条（节选）　鼓励供热企业和银行等金融机构合作，建立互联网交费平台，方便用户多渠道交纳热费。
政策表述与事项
-/
def check_4e48627bf47d_22 : Rule := ⟨"", [.encourage], .none, "供热企业和银行等金融机构合作，建立互联网交费平台，方便用户多渠道交纳热费"⟩
theorem rule_4e48627bf47d_22 (e : Evidence) (cs : List Claim) :
    review check_4e48627bf47d_22 e cs = .matchesText ↔ applies check_4e48627bf47d_22 e cs :=
  matches_iff check_4e48627bf47d_22 e cs
example : tests check_4e48627bf47d_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第九条（节选）　鼓励单位和个人通过捐赠、资助、投资、提供技术和志愿服务等方式，依法参与历史文化名城、名镇、名村保护。
政策表述与事项
-/
def check_3fcc33cad437_9 : Rule := ⟨"", [.encourage], .none, "单位和个人通过捐赠、资助、投资、提供技术和志愿服务等方式，依法参与历史文化名城、名镇、名村保护"⟩
theorem rule_3fcc33cad437_9 (e : Evidence) (cs : List Claim) :
    review check_3fcc33cad437_9 e cs = .matchesText ↔ applies check_3fcc33cad437_9 e cs :=
  matches_iff check_3fcc33cad437_9 e cs
example : tests check_3fcc33cad437_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第五十三条（节选）　鼓励在保护和继承的基础上，对保护对象合理利用，促进历史文化遗产创造性转化和创新性发展，统筹各类业态，推动具有地方特色的文化产业发展。
政策表述与事项
-/
def check_3fcc33cad437_53 : Rule := ⟨"", [.encourage], .none, "在保护和继承的基础上，对保护对象合理利用，促进历史文化遗产创造性转化和创新性发展，统筹各类业态，推动具有地方特色的文化产业发展"⟩
theorem rule_3fcc33cad437_53 (e : Evidence) (cs : List Claim) :
    review check_3fcc33cad437_53 e cs = .matchesText ↔ applies check_3fcc33cad437_53 e cs :=
  matches_iff check_3fcc33cad437_53 e cs
example : tests check_3fcc33cad437_53 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第五十五条（节选）　鼓励、支持、引导单位和个人适当对社会公众开放历史建筑、传统风貌建筑，开办展馆、博物馆等，弘扬地方传统文化，丰富商业、文化、教育等活动。
政策表述与事项
-/
def check_3fcc33cad437_55 : Rule := ⟨"", [.encourage, .support, .guide], .none, "单位和个人适当对社会公众开放历史建筑、传统风貌建筑，开办展馆、博物馆等，弘扬地方传统文化，丰富商业、文化、教育等活动"⟩
theorem rule_3fcc33cad437_55 (e : Evidence) (cs : List Claim) :
    review check_3fcc33cad437_55 e cs = .matchesText ↔ applies check_3fcc33cad437_55 e cs :=
  matches_iff check_3fcc33cad437_55 e cs
example : tests check_3fcc33cad437_55 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第五十六条（节选）　鼓励物质文化遗产和非物质文化遗产保护相结合，在历史文化名城、名镇、名村等保护范围内，依照有关规定设立民间美术、曲艺、杂技、手工技艺和传统武术等当地非物质文化代表性项目展演、传习场所。
政策表述与事项
-/
def check_3fcc33cad437_56 : Rule := ⟨"", [.encourage], .none, "物质文化遗产和非物质文化遗产保护相结合，在历史文化名城、名镇、名村等保护范围内，依照有关规定设立民间美术、曲艺、杂技、手工技艺和传统武术等当地非物质文化代表性项目展演、传习场所"⟩
theorem rule_3fcc33cad437_56 (e : Evidence) (cs : List Claim) :
    review check_3fcc33cad437_56 e cs = .matchesText ↔ applies check_3fcc33cad437_56 e cs :=
  matches_iff check_3fcc33cad437_56 e cs
example : tests check_3fcc33cad437_56 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第十条（节选）　鼓励基层群众性自治组织、社会组织、企业、生态环境保护志愿者等开展生态环境法律法规和大气污染防治科学知识的宣传，营造保护生态环境、建设生态文明的良好风气。
政策表述与事项
-/
def check_f51297b3b9c9_10 : Rule := ⟨"", [.encourage], .none, "基层群众性自治组织、社会组织、企业、生态环境保护志愿者等开展生态环境法律法规和大气污染防治科学知识的宣传，营造保护生态环境、建设生态文明的良好风气"⟩
theorem rule_f51297b3b9c9_10 (e : Evidence) (cs : List Claim) :
    review check_f51297b3b9c9_10 e cs = .matchesText ↔ applies check_f51297b3b9c9_10 e cs :=
  matches_iff check_f51297b3b9c9_10 e cs
example : tests check_f51297b3b9c9_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第十七条（节选）　鼓励开展以大运河文化为主题的戏曲、曲艺、文学、影视、书法、工艺美术等文艺创作、展演展播活动，丰富大运河文化艺术创作体系，弘扬传播大运河文化。
政策表述与事项
-/
def check_3f97e241c666_17 : Rule := ⟨"", [.encourage], .none, "开展以大运河文化为主题的戏曲、曲艺、文学、影视、书法、工艺美术等文艺创作、展演展播活动，丰富大运河文化艺术创作体系，弘扬传播大运河文化"⟩
theorem rule_3f97e241c666_17 (e : Evidence) (cs : List Claim) :
    review check_3f97e241c666_17 e cs = .matchesText ↔ applies check_3f97e241c666_17 e cs :=
  matches_iff check_3f97e241c666_17 e cs
example : tests check_3f97e241c666_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第二十条（节选）　鼓励运用大数据、人工智能、虚拟现实等技术，对大运河文化遗产进行数字化采集与存档，开发智慧导览、线上展馆、沉浸式体验等数字化产品，拓展大运河文化遗产的展示场景，提升公共文化服务的覆盖面和便利性。
政策表述与事项
-/
def check_3f97e241c666_20 : Rule := ⟨"", [.encourage], .none, "运用大数据、人工智能、虚拟现实等技术，对大运河文化遗产进行数字化采集与存档，开发智慧导览、线上展馆、沉浸式体验等数字化产品，拓展大运河文化遗产的展示场景，提升公共文化服务的覆盖面和便利性"⟩
theorem rule_3f97e241c666_20 (e : Evidence) (cs : List Claim) :
    review check_3f97e241c666_20 e cs = .matchesText ↔ applies check_3f97e241c666_20 e cs :=
  matches_iff check_3f97e241c666_20 e cs
example : tests check_3f97e241c666_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
原文节选
第十一条（节选）　支持养老机构开展日间照护、短期托养等社区照护业务，为失能老年人提供照料护理、送餐助餐、康复辅助、精神慰藉、心理咨询、交通接送等服务。
政策表述与事项
-/
def check_ce119d5a9910_11 : Rule := ⟨"", [.support], .none, "养老机构开展日间照护、短期托养等社区照护业务，为失能老年人提供照料护理、送餐助餐、康复辅助、精神慰藉、心理咨询、交通接送等服务"⟩
theorem rule_ce119d5a9910_11 (e : Evidence) (cs : List Claim) :
    review check_ce119d5a9910_11 e cs = .matchesText ↔ applies check_ce119d5a9910_11 e cs :=
  matches_iff check_ce119d5a9910_11 e cs
example : tests check_ce119d5a9910_11 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第二十一条（节选）　鼓励、支持、引导单位和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明宣传。
政策表述与事项
-/
def check_fe26c23acc48_21 : Rule := ⟨"", [.encourage, .support, .guide], .none, "单位和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明宣传"⟩
theorem rule_fe26c23acc48_21 (e : Evidence) (cs : List Claim) :
    review check_fe26c23acc48_21 e cs = .matchesText ↔ applies check_fe26c23acc48_21 e cs :=
  matches_iff check_fe26c23acc48_21 e cs
example : tests check_fe26c23acc48_21 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第二十二条（节选）　鼓励单位和个人主动开展赈灾捐赠、扶贫、助残、救孤、济困以及助老、助学、助医等慈善公益活动，对社会弱势群体提供帮助。
政策表述与事项
-/
def check_fe26c23acc48_22 : Rule := ⟨"", [.encourage], .none, "单位和个人主动开展赈灾捐赠、扶贫、助残、救孤、济困以及助老、助学、助医等慈善公益活动，对社会弱势群体提供帮助"⟩
theorem rule_fe26c23acc48_22 (e : Evidence) (cs : List Claim) :
    review check_fe26c23acc48_22 e cs = .matchesText ↔ applies check_fe26c23acc48_22 e cs :=
  matches_iff check_fe26c23acc48_22 e cs
example : tests check_fe26c23acc48_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第二十八条（节选）　鼓励机场、车站、商场、医疗卫生机构等公共场所配备独立的母婴室，为老年人、残疾人、儿童等特殊群体配建安全便利的通行、卫生设施。
政策表述与事项
-/
def check_fe26c23acc48_28 : Rule := ⟨"", [.encourage], .none, "机场、车站、商场、医疗卫生机构等公共场所配备独立的母婴室，为老年人、残疾人、儿童等特殊群体配建安全便利的通行、卫生设施"⟩
theorem rule_fe26c23acc48_28 (e : Evidence) (cs : List Claim) :
    review check_fe26c23acc48_28 e cs = .matchesText ↔ applies check_fe26c23acc48_28 e cs :=
  matches_iff check_fe26c23acc48_28 e cs
example : tests check_fe26c23acc48_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第八条（节选）　鼓励公民、法人和其他组织通过捐赠等方式设立文物保护基金，专门用于文物保护。
政策表述与事项
-/
def check_306def16cd77_8 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织通过捐赠等方式设立文物保护基金，专门用于文物保护"⟩
theorem rule_306def16cd77_8 (e : Evidence) (cs : List Claim) :
    review check_306def16cd77_8 e cs = .matchesText ↔ applies check_306def16cd77_8 e cs :=
  matches_iff check_306def16cd77_8 e cs
example : tests check_306def16cd77_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第三十一条（节选）　鼓励公民、法人和其他组织利用其合法收藏的非国有文物设立非国有博物馆、纪念馆等文物收藏单位，并按照规定备案、登记。
政策表述与事项
-/
def check_306def16cd77_31 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织利用其合法收藏的非国有文物设立非国有博物馆、纪念馆等文物收藏单位，并按照规定备案、登记"⟩
theorem rule_306def16cd77_31 (e : Evidence) (cs : List Claim) :
    review check_306def16cd77_31 e cs = .matchesText ↔ applies check_306def16cd77_31 e cs :=
  matches_iff check_306def16cd77_31 e cs
example : tests check_306def16cd77_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第八条（节选）　倡导绿色、智慧物业管理。
政策表述与事项
-/
def check_1d5ed61d42c6_8 : Rule := ⟨"", [.advocate], .none, "绿色、智慧物业管理"⟩
theorem rule_1d5ed61d42c6_8 (e : Evidence) (cs : List Claim) :
    review check_1d5ed61d42c6_8 e cs = .matchesText ↔ applies check_1d5ed61d42c6_8 e cs :=
  matches_iff check_1d5ed61d42c6_8 e cs
example : tests check_1d5ed61d42c6_8 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《聊城市献血办法》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c44b09fb137f
原文节选
第五条（节选）　鼓励国家机关、企事业单位、社会团体、基层群众性自治组织建立献血志愿服务组织，纳入志愿服务体系。
政策表述与事项
-/
def check_420836ea8bfc_5 : Rule := ⟨"", [.encourage], .none, "国家机关、企事业单位、社会团体、基层群众性自治组织建立献血志愿服务组织，纳入志愿服务体系"⟩
theorem rule_420836ea8bfc_5 (e : Evidence) (cs : List Claim) :
    review check_420836ea8bfc_5 e cs = .matchesText ↔ applies check_420836ea8bfc_5 e cs :=
  matches_iff check_420836ea8bfc_5 e cs
example : tests check_420836ea8bfc_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第二十条（节选）　鼓励开放性小区建设，逐步实现内部道路公共化。
政策表述与事项
-/
def check_c558358b5288_20 : Rule := ⟨"", [.encourage], .none, "开放性小区建设，逐步实现内部道路公共化"⟩
theorem rule_c558358b5288_20 (e : Evidence) (cs : List Claim) :
    review check_c558358b5288_20 e cs = .matchesText ↔ applies check_c558358b5288_20 e cs :=
  matches_iff check_c558358b5288_20 e cs
example : tests check_c558358b5288_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
