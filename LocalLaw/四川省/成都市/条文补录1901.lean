import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第二十二条（节选）　本市鼓励、支持市场主体建立健全合规管理制度，完善重大决策法律审核和风险识别预警机制。
政策表述与事项
-/
def check_aafa900937ca_22 : Rule := ⟨"本市", [.encourage, .support], .none, "市场主体建立健全合规管理制度，完善重大决策法律审核和风险识别预警机制"⟩
theorem rule_aafa900937ca_22 (e : Evidence) (cs : List Claim) :
    review check_aafa900937ca_22 e cs = .matchesText ↔ applies check_aafa900937ca_22 e cs :=
  matches_iff check_aafa900937ca_22 e cs
example : tests check_aafa900937ca_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第六十三条（节选）　本市支持跨区域市场主体信息查询，便利开展司法协作。
政策表述与事项
-/
def check_aafa900937ca_63 : Rule := ⟨"本市", [.support], .none, "跨区域市场主体信息查询，便利开展司法协作"⟩
theorem rule_aafa900937ca_63 (e : Evidence) (cs : List Claim) :
    review check_aafa900937ca_63 e cs = .matchesText ↔ applies check_aafa900937ca_63 e cs :=
  matches_iff check_aafa900937ca_63 e cs
example : tests check_aafa900937ca_63 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898
原文节选
第十一条（节选）　本市支持土地、劳动力、资本、技术、数据要素资源向会展产业聚集，培育名展、名馆、名企、名业，构建产业链条完整、基础设施完善、生产生活配套的会展产业生态体系。
政策表述与事项
-/
def check_4043a63a668d_11 : Rule := ⟨"本市", [.support], .none, "土地、劳动力、资本、技术、数据要素资源向会展产业聚集，培育名展、名馆、名企、名业，构建产业链条完整、基础设施完善、生产生活配套的会展产业生态体系"⟩
theorem rule_4043a63a668d_11 (e : Evidence) (cs : List Claim) :
    review check_4043a63a668d_11 e cs = .matchesText ↔ applies check_4043a63a668d_11 e cs :=
  matches_iff check_4043a63a668d_11 e cs
example : tests check_4043a63a668d_11 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898
原文节选
第十五条（节选）　本市支持会展业品牌培育和保护，加强文化特色品牌会展的宣传与推广，提升城市影响力和知名度。
政策表述与事项
-/
def check_4043a63a668d_15 : Rule := ⟨"本市", [.support], .none, "会展业品牌培育和保护，加强文化特色品牌会展的宣传与推广，提升城市影响力和知名度"⟩
theorem rule_4043a63a668d_15 (e : Evidence) (cs : List Claim) :
    review check_4043a63a668d_15 e cs = .matchesText ↔ applies check_4043a63a668d_15 e cs :=
  matches_iff check_4043a63a668d_15 e cs
example : tests check_4043a63a668d_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898
原文节选
第十六条（节选）　本市支持引进具有全球视野和国际经营水平的高层次、紧缺会展人才，并根据相关规定在户籍和居住证办理、住房保障等方面提供便利。
政策表述与事项
-/
def check_4043a63a668d_16 : Rule := ⟨"本市", [.support], .none, "引进具有全球视野和国际经营水平的高层次、紧缺会展人才，并根据相关规定在户籍和居住证办理、住房保障等方面提供便利"⟩
theorem rule_4043a63a668d_16 (e : Evidence) (cs : List Claim) :
    review check_4043a63a668d_16 e cs = .matchesText ↔ applies check_4043a63a668d_16 e cs :=
  matches_iff check_4043a63a668d_16 e cs
example : tests check_4043a63a668d_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898
原文节选
第十七条（节选）　本市鼓励行业组织、企事业单位积极参与国际会展行业标准认证，推行会展行业标准化运营，推动建立会展管理和服务等的行业标准或者地方标准。
政策表述与事项
-/
def check_4043a63a668d_17 : Rule := ⟨"本市", [.encourage], .none, "行业组织、企事业单位积极参与国际会展行业标准认证，推行会展行业标准化运营，推动建立会展管理和服务等的行业标准或者地方标准"⟩
theorem rule_4043a63a668d_17 (e : Evidence) (cs : List Claim) :
    review check_4043a63a668d_17 e cs = .matchesText ↔ applies check_4043a63a668d_17 e cs :=
  matches_iff check_4043a63a668d_17 e cs
example : tests check_4043a63a668d_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898
原文节选
第十八条（节选）　支持会展企业运用现代信息技术，举办网上会展活动，拓展城市绿道、公园等会展展示新空间，推动线上线下双线融合创新发展。
政策表述与事项
-/
def check_4043a63a668d_18 : Rule := ⟨"", [.support], .none, "会展企业运用现代信息技术，举办网上会展活动，拓展城市绿道、公园等会展展示新空间，推动线上线下双线融合创新发展"⟩
theorem rule_4043a63a668d_18 (e : Evidence) (cs : List Claim) :
    review check_4043a63a668d_18 e cs = .matchesText ↔ applies check_4043a63a668d_18 e cs :=
  matches_iff check_4043a63a668d_18 e cs
example : tests check_4043a63a668d_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第八条（节选）　本市支持体育科学研究和技术创新应用，培养体育科技人才，推动开展竞技训练、科学健身、运动处方、运动康复、体育装备制造等领域的科学研究，促进科研成果转化。
政策表述与事项
-/
def check_96e70077625b_8 : Rule := ⟨"本市", [.support], .none, "体育科学研究和技术创新应用，培养体育科技人才，推动开展竞技训练、科学健身、运动处方、运动康复、体育装备制造等领域的科学研究，促进科研成果转化"⟩
theorem rule_96e70077625b_8 (e : Evidence) (cs : List Claim) :
    review check_96e70077625b_8 e cs = .matchesText ↔ applies check_96e70077625b_8 e cs :=
  matches_iff check_96e70077625b_8 e cs
example : tests check_96e70077625b_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第三十九条（节选）　本市鼓励体育与农业、商业、文化、旅游、医疗、健康、养老等产业融合发展，促进体育旅游、体育康养、体育传媒、体育会展等业态发展。
政策表述与事项
-/
def check_96e70077625b_39 : Rule := ⟨"本市", [.encourage], .none, "体育与农业、商业、文化、旅游、医疗、健康、养老等产业融合发展，促进体育旅游、体育康养、体育传媒、体育会展等业态发展"⟩
theorem rule_96e70077625b_39 (e : Evidence) (cs : List Claim) :
    review check_96e70077625b_39 e cs = .matchesText ↔ applies check_96e70077625b_39 e cs :=
  matches_iff check_96e70077625b_39 e cs
example : tests check_96e70077625b_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第四十一条（节选）　鼓励依托体育资源交易平台，推动场馆运营权、赛事招商等体育要素资源面向社会公开交易。
政策表述与事项
-/
def check_96e70077625b_41 : Rule := ⟨"", [.encourage], .none, "依托体育资源交易平台，推动场馆运营权、赛事招商等体育要素资源面向社会公开交易"⟩
theorem rule_96e70077625b_41 (e : Evidence) (cs : List Claim) :
    review check_96e70077625b_41 e cs = .matchesText ↔ applies check_96e70077625b_41 e cs :=
  matches_iff check_96e70077625b_41 e cs
example : tests check_96e70077625b_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第四十五条（节选）　鼓励依法在绿道规划体育场地设施点位，建设室外项目为主、室内项目为辅，传统和新兴项目相结合的健身新空间。
政策表述与事项
-/
def check_96e70077625b_45 : Rule := ⟨"", [.encourage], .none, "依法在绿道规划体育场地设施点位，建设室外项目为主、室内项目为辅，传统和新兴项目相结合的健身新空间"⟩
theorem rule_96e70077625b_45 (e : Evidence) (cs : List Claim) :
    review check_96e70077625b_45 e cs = .matchesText ↔ applies check_96e70077625b_45 e cs :=
  matches_iff check_96e70077625b_45 e cs
example : tests check_96e70077625b_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第七条（节选）　鼓励开展供水科学技术研究，推广应用供水新技术、新工艺、新设备、新材料，提高供水工程建设质量和供水水质。
政策表述与事项
-/
def check_2b41c3236617_7 : Rule := ⟨"", [.encourage], .none, "开展供水科学技术研究，推广应用供水新技术、新工艺、新设备、新材料，提高供水工程建设质量和供水水质"⟩
theorem rule_2b41c3236617_7 (e : Evidence) (cs : List Claim) :
    review check_2b41c3236617_7 e cs = .matchesText ↔ applies check_2b41c3236617_7 e cs :=
  matches_iff check_2b41c3236617_7 e cs
example : tests check_2b41c3236617_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第二十条（节选）　鼓励经业主共同决定，将验收合格的住宅小区共用供水设施，依法移交供水单位运行维护。
政策表述与事项
-/
def check_2b41c3236617_20 : Rule := ⟨"", [.encourage], .none, "经业主共同决定，将验收合格的住宅小区共用供水设施，依法移交供水单位运行维护"⟩
theorem rule_2b41c3236617_20 (e : Evidence) (cs : List Claim) :
    review check_2b41c3236617_20 e cs = .matchesText ↔ applies check_2b41c3236617_20 e cs :=
  matches_iff check_2b41c3236617_20 e cs
example : tests check_2b41c3236617_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市促进律师业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15303fa5f2e91
原文节选
第十二条（节选）　鼓励和支持律师、律师事务所围绕产业园区质量效益提升和产业集聚发展，在产业链整合、并购、重组和法律风险预警、纠纷处置等方面提供综合法律服务。
政策表述与事项
-/
def check_ec88b77a0d40_12 : Rule := ⟨"", [.encourage, .support], .none, "律师、律师事务所围绕产业园区质量效益提升和产业集聚发展，在产业链整合、并购、重组和法律风险预警、纠纷处置等方面提供综合法律服务"⟩
theorem rule_ec88b77a0d40_12 (e : Evidence) (cs : List Claim) :
    review check_ec88b77a0d40_12 e cs = .matchesText ↔ applies check_ec88b77a0d40_12 e cs :=
  matches_iff check_ec88b77a0d40_12 e cs
example : tests check_ec88b77a0d40_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第九条（节选）　鼓励创作推出以成都历史文化、都市生活为题材的大型实景演出、沉浸式戏剧等旅游演艺项目，打造具有全国影响力的城市文化演艺品牌。
政策表述与事项
-/
def check_81eb5e09953f_9 : Rule := ⟨"", [.encourage], .none, "创作推出以成都历史文化、都市生活为题材的大型实景演出、沉浸式戏剧等旅游演艺项目，打造具有全国影响力的城市文化演艺品牌"⟩
theorem rule_81eb5e09953f_9 (e : Evidence) (cs : List Claim) :
    review check_81eb5e09953f_9 e cs = .matchesText ↔ applies check_81eb5e09953f_9 e cs :=
  matches_iff check_81eb5e09953f_9 e cs
example : tests check_81eb5e09953f_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第十条（节选）　鼓励传统住宿业态转型升级，引进品牌酒店，推动农家乐、乡村酒店改造提升，培育具有国际影响力的住宿品牌。
政策表述与事项
-/
def check_81eb5e09953f_10 : Rule := ⟨"", [.encourage], .none, "传统住宿业态转型升级，引进品牌酒店，推动农家乐、乡村酒店改造提升，培育具有国际影响力的住宿品牌"⟩
theorem rule_81eb5e09953f_10 (e : Evidence) (cs : List Claim) :
    review check_81eb5e09953f_10 e cs = .matchesText ↔ applies check_81eb5e09953f_10 e cs :=
  matches_iff check_81eb5e09953f_10 e cs
example : tests check_81eb5e09953f_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第十三条（节选）　鼓励音乐与旅游产业创新融合发展，建设成都音乐文创园、特色音乐街区，开发音乐主题旅游线路。
政策表述与事项
-/
def check_81eb5e09953f_13 : Rule := ⟨"", [.encourage], .none, "音乐与旅游产业创新融合发展，建设成都音乐文创园、特色音乐街区，开发音乐主题旅游线路"⟩
theorem rule_81eb5e09953f_13 (e : Evidence) (cs : List Claim) :
    review check_81eb5e09953f_13 e cs = .matchesText ↔ applies check_81eb5e09953f_13 e cs :=
  matches_iff check_81eb5e09953f_13 e cs
example : tests check_81eb5e09953f_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第十八条（节选）　鼓励依法利用生态资源、医药资源和医疗资源，按照国家康养旅游相关标准，开发集医疗、康复、疗愈、养生、养老等功能于一体的特色生态康养旅游项目和产品。
政策表述与事项
-/
def check_81eb5e09953f_18 : Rule := ⟨"", [.encourage], .none, "依法利用生态资源、医药资源和医疗资源，按照国家康养旅游相关标准，开发集医疗、康复、疗愈、养生、养老等功能于一体的特色生态康养旅游项目和产品"⟩
theorem rule_81eb5e09953f_18 (e : Evidence) (cs : List Claim) :
    review check_81eb5e09953f_18 e cs = .matchesText ↔ applies check_81eb5e09953f_18 e cs :=
  matches_iff check_81eb5e09953f_18 e cs
example : tests check_81eb5e09953f_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第二十八条（节选）　鼓励旅游经营者依托互联网、大数据、云计算、区块链、人工智能、超高清等信息技术，迭代升级旅游产品和供给模式，培育发展旅游直播、旅游带货等新兴业态，构建全域智慧旅游服务。
政策表述与事项
-/
def check_81eb5e09953f_28 : Rule := ⟨"", [.encourage], .none, "旅游经营者依托互联网、大数据、云计算、区块链、人工智能、超高清等信息技术，迭代升级旅游产品和供给模式，培育发展旅游直播、旅游带货等新兴业态，构建全域智慧旅游服务"⟩
theorem rule_81eb5e09953f_28 (e : Evidence) (cs : List Claim) :
    review check_81eb5e09953f_28 e cs = .matchesText ↔ applies check_81eb5e09953f_28 e cs :=
  matches_iff check_81eb5e09953f_28 e cs
example : tests check_81eb5e09953f_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文节选
第十七条（节选）　鼓励公厕建设使用智能设备，配置环境监测、异味控制、智能照明、安全监控、应急求助等智慧管理系统。
政策表述与事项
-/
def check_a88d2e34a41d_17 : Rule := ⟨"", [.encourage], .none, "公厕建设使用智能设备，配置环境监测、异味控制、智能照明、安全监控、应急求助等智慧管理系统"⟩
theorem rule_a88d2e34a41d_17 (e : Evidence) (cs : List Claim) :
    review check_a88d2e34a41d_17 e cs = .matchesText ↔ applies check_a88d2e34a41d_17 e cs :=
  matches_iff check_a88d2e34a41d_17 e cs
example : tests check_a88d2e34a41d_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第三十五条（节选）　支持养老服务从业人员参加继续教育和远程学历教育，提高养老服务人员的专业素质和工作技能。
政策表述与事项
-/
def check_f429f881d0e9_35 : Rule := ⟨"", [.support], .none, "养老服务从业人员参加继续教育和远程学历教育，提高养老服务人员的专业素质和工作技能"⟩
theorem rule_f429f881d0e9_35 (e : Evidence) (cs : List Claim) :
    review check_f429f881d0e9_35 e cs = .matchesText ↔ applies check_f429f881d0e9_35 e cs :=
  matches_iff check_f429f881d0e9_35 e cs
example : tests check_f429f881d0e9_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文节选
第七条（节选）　鼓励单位和个人以捐赠、资助、投资、咨询建议、志愿服务、技术培训、提供保护线索等方式，依法参与历史文化名镇、名村和传统村落的保护、利用和管理。
政策表述与事项
-/
def check_9df9ff1376d5_7 : Rule := ⟨"", [.encourage], .none, "单位和个人以捐赠、资助、投资、咨询建议、志愿服务、技术培训、提供保护线索等方式，依法参与历史文化名镇、名村和传统村落的保护、利用和管理"⟩
theorem rule_9df9ff1376d5_7 (e : Evidence) (cs : List Claim) :
    review check_9df9ff1376d5_7 e cs = .matchesText ↔ applies check_9df9ff1376d5_7 e cs :=
  matches_iff check_9df9ff1376d5_7 e cs
example : tests check_9df9ff1376d5_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文节选
第十六条（节选）　鼓励结合古镇古村落、古民居保护，挖掘提炼古树名木自然生态和历史人文价值，探索建设古树名木公园和保护小区，开展自然、历史教育体验活动。
政策表述与事项
-/
def check_986f4c53a5f9_16 : Rule := ⟨"", [.encourage], .none, "结合古镇古村落、古民居保护，挖掘提炼古树名木自然生态和历史人文价值，探索建设古树名木公园和保护小区，开展自然、历史教育体验活动"⟩
theorem rule_986f4c53a5f9_16 (e : Evidence) (cs : List Claim) :
    review check_986f4c53a5f9_16 e cs = .matchesText ↔ applies check_986f4c53a5f9_16 e cs :=
  matches_iff check_986f4c53a5f9_16 e cs
example : tests check_986f4c53a5f9_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第六条（节选）　本市鼓励推广新技术、新装备，加强公共汽车客运智慧化建设，推进移动互联网、大数据、物联网等现代信息技术在城市公共汽车客运规划、建设、运营服务和管理方面的应用。
政策表述与事项
-/
def check_dcffcea8d02f_6 : Rule := ⟨"本市", [.encourage], .none, "推广新技术、新装备，加强公共汽车客运智慧化建设，推进移动互联网、大数据、物联网等现代信息技术在城市公共汽车客运规划、建设、运营服务和管理方面的应用"⟩
theorem rule_dcffcea8d02f_6 (e : Evidence) (cs : List Claim) :
    review check_dcffcea8d02f_6 e cs = .matchesText ↔ applies check_dcffcea8d02f_6 e cs :=
  matches_iff check_dcffcea8d02f_6 e cs
example : tests check_dcffcea8d02f_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第四十三条（节选）　鼓励运营企业充分利用智慧化、信息化手段加强安全管理，并安全有效地保存数据信息。
政策表述与事项
-/
def check_dcffcea8d02f_43 : Rule := ⟨"", [.encourage], .none, "运营企业充分利用智慧化、信息化手段加强安全管理，并安全有效地保存数据信息"⟩
theorem rule_dcffcea8d02f_43 (e : Evidence) (cs : List Claim) :
    review check_dcffcea8d02f_43 e cs = .matchesText ↔ applies check_dcffcea8d02f_43 e cs :=
  matches_iff check_dcffcea8d02f_43 e cs
example : tests check_dcffcea8d02f_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第五十八条（节选）　本市鼓励城市公共汽车客运运营企业在做好基础公交服务的前提下，探索开展定制公交、旅游公交等多元化客运服务。
政策表述与事项
-/
def check_dcffcea8d02f_58 : Rule := ⟨"本市", [.encourage], .none, "城市公共汽车客运运营企业在做好基础公交服务的前提下，探索开展定制公交、旅游公交等多元化客运服务"⟩
theorem rule_dcffcea8d02f_58 (e : Evidence) (cs : List Claim) :
    review check_dcffcea8d02f_58 e cs = .matchesText ↔ applies check_dcffcea8d02f_58 e cs :=
  matches_iff check_dcffcea8d02f_58 e cs
example : tests check_dcffcea8d02f_58 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第三十条（节选）　鼓励同一宗土地兼具两种或者两种以上用地性质混合利用，提升城市活力和功能集聚度、节约集约利用土地。
政策表述与事项
-/
def check_8b551e7085db_30 : Rule := ⟨"", [.encourage], .none, "同一宗土地兼具两种或者两种以上用地性质混合利用，提升城市活力和功能集聚度、节约集约利用土地"⟩
theorem rule_8b551e7085db_30 (e : Evidence) (cs : List Claim) :
    review check_8b551e7085db_30 e cs = .matchesText ↔ applies check_8b551e7085db_30 e cs :=
  matches_iff check_8b551e7085db_30 e cs
example : tests check_8b551e7085db_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文节选
第六条（节选）　鼓励城市照明使用安全、节能、环保的新材料、新技术、新工艺，合理应用太阳能等可再生能源照明。
政策表述与事项
-/
def check_3c7f56a488ab_6 : Rule := ⟨"", [.encourage], .none, "城市照明使用安全、节能、环保的新材料、新技术、新工艺，合理应用太阳能等可再生能源照明"⟩
theorem rule_3c7f56a488ab_6 (e : Evidence) (cs : List Claim) :
    review check_3c7f56a488ab_6 e cs = .matchesText ↔ applies check_3c7f56a488ab_6 e cs :=
  matches_iff check_3c7f56a488ab_6 e cs
example : tests check_3c7f56a488ab_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第十七条（节选）　鼓励企事业单位和其他生产经营者将其大气污染防治设施，委托具有相应资质的第三方专业机构建设、运行或者维护。
政策表述与事项
-/
def check_e5d34c41c2db_17 : Rule := ⟨"", [.encourage], .none, "企事业单位和其他生产经营者将其大气污染防治设施，委托具有相应资质的第三方专业机构建设、运行或者维护"⟩
theorem rule_e5d34c41c2db_17 (e : Evidence) (cs : List Claim) :
    review check_e5d34c41c2db_17 e cs = .matchesText ↔ applies check_e5d34c41c2db_17 e cs :=
  matches_iff check_e5d34c41c2db_17 e cs
example : tests check_e5d34c41c2db_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文节选
第十九条（节选）　本市鼓励运用现代科技手段创新文物展示方式，利用媒体广泛宣传大遗址蕴含的文化精髓和时代价值。
政策表述与事项
-/
def check_0dc2fec6ae05_19 : Rule := ⟨"本市", [.encourage], .none, "运用现代科技手段创新文物展示方式，利用媒体广泛宣传大遗址蕴含的文化精髓和时代价值"⟩
theorem rule_0dc2fec6ae05_19 (e : Evidence) (cs : List Claim) :
    review check_0dc2fec6ae05_19 e cs = .matchesText ↔ applies check_0dc2fec6ae05_19 e cs :=
  matches_iff check_0dc2fec6ae05_19 e cs
example : tests check_0dc2fec6ae05_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文节选
第二十条（节选）　本市鼓励开展大遗址相关的文化交流、文艺创作、文化创意和旅游产品开发，在确保文物安全的前提下丰富文化体验场景，推进文化遗产开发利用与创意设计、旅游、乡村振兴有机融合，实现文化遗产资源社会共享和活化利用。
政策表述与事项
-/
def check_0dc2fec6ae05_20 : Rule := ⟨"本市", [.encourage], .none, "开展大遗址相关的文化交流、文艺创作、文化创意和旅游产品开发，在确保文物安全的前提下丰富文化体验场景，推进文化遗产开发利用与创意设计、旅游、乡村振兴有机融合，实现文化遗产资源社会共享和活化利用"⟩
theorem rule_0dc2fec6ae05_20 (e : Evidence) (cs : List Claim) :
    review check_0dc2fec6ae05_20 e cs = .matchesText ↔ applies check_0dc2fec6ae05_20 e cs :=
  matches_iff check_0dc2fec6ae05_20 e cs
example : tests check_0dc2fec6ae05_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第三十条（节选）　鼓励用人单位按照国家制定的职业标准，对技术、技能要求较高的技术职业工种，优先招用取得相应职业资格证书的人员，国家有就业准人规定的，依照其规定。
政策表述与事项
-/
def check_b038cac912cf_30 : Rule := ⟨"", [.encourage], .none, "用人单位按照国家制定的职业标准，对技术、技能要求较高的技术职业工种，优先招用取得相应职业资格证书的人员，国家有就业准人规定的，依照其规定"⟩
theorem rule_b038cac912cf_30 (e : Evidence) (cs : List Claim) :
    review check_b038cac912cf_30 e cs = .matchesText ↔ applies check_b038cac912cf_30 e cs :=
  matches_iff check_b038cac912cf_30 e cs
example : tests check_b038cac912cf_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第三十五条（节选）　鼓励民间资本参与创业园区和创业孵化基地建设，扩大创业孵化基地规模。
政策表述与事项
-/
def check_b038cac912cf_35 : Rule := ⟨"", [.encourage], .none, "民间资本参与创业园区和创业孵化基地建设，扩大创业孵化基地规模"⟩
theorem rule_b038cac912cf_35 (e : Evidence) (cs : List Claim) :
    review check_b038cac912cf_35 e cs = .matchesText ↔ applies check_b038cac912cf_35 e cs :=
  matches_iff check_b038cac912cf_35 e cs
example : tests check_b038cac912cf_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第十二条（节选）　本市鼓励和支持市容和环境卫生的科学技术研究，推广运用先进技术、装备和经验，不断提高市容和环境卫生管理水平。
政策表述与事项
-/
def check_20990d653258_12 : Rule := ⟨"本市", [.encourage, .support], .none, "市容和环境卫生的科学技术研究，推广运用先进技术、装备和经验，不断提高市容和环境卫生管理水平"⟩
theorem rule_20990d653258_12 (e : Evidence) (cs : List Claim) :
    review check_20990d653258_12 e cs = .matchesText ↔ applies check_20990d653258_12 e cs :=
  matches_iff check_20990d653258_12 e cs
example : tests check_20990d653258_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第四条（节选）　本市鼓励建筑垃圾的减排，提倡采用新技术、新工艺、新材料、新设备对建筑垃圾进行综合利用。
政策表述与事项
-/
def check_56daf865b7ca_4 : Rule := ⟨"本市", [.encourage], .none, "建筑垃圾的减排，提倡采用新技术、新工艺、新材料、新设备对建筑垃圾进行综合利用"⟩
theorem rule_56daf865b7ca_4 (e : Evidence) (cs : List Claim) :
    review check_56daf865b7ca_4 e cs = .matchesText ↔ applies check_56daf865b7ca_4 e cs :=
  matches_iff check_56daf865b7ca_4 e cs
example : tests check_56daf865b7ca_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第八条（节选）　本市鼓励建筑工业化，逐步推行建（构）筑物配件的标准化设计、工厂化生产和现场装配。
政策表述与事项
-/
def check_56daf865b7ca_8 : Rule := ⟨"本市", [.encourage], .none, "建筑工业化，逐步推行建（构）筑物配件的标准化设计、工厂化生产和现场装配"⟩
theorem rule_56daf865b7ca_8 (e : Evidence) (cs : List Claim) :
    review check_56daf865b7ca_8 e cs = .matchesText ↔ applies check_56daf865b7ca_8 e cs :=
  matches_iff check_56daf865b7ca_8 e cs
example : tests check_56daf865b7ca_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文节选
第三十八条（节选）　本市鼓励开展数据加密、数据脱敏、数据溯源、数据备份等数据安全技术创新研究和关键技术攻关，加强数据生产、运用、销毁等全生命周期安全可靠技术应用创新，推动完善数据安全技术体系。
政策表述与事项
-/
def check_d102e837a934_38 : Rule := ⟨"本市", [.encourage], .none, "开展数据加密、数据脱敏、数据溯源、数据备份等数据安全技术创新研究和关键技术攻关，加强数据生产、运用、销毁等全生命周期安全可靠技术应用创新，推动完善数据安全技术体系"⟩
theorem rule_d102e837a934_38 (e : Evidence) (cs : List Claim) :
    review check_d102e837a934_38 e cs = .matchesText ↔ applies check_d102e837a934_38 e cs :=
  matches_iff check_d102e837a934_38 e cs
example : tests check_d102e837a934_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文节选
第八条（节选）　鼓励建立文物价值传播推广体系，将文物保护利用常识纳入中小学教育体系和干部教育体系。
政策表述与事项
-/
def check_188a14e6b874_8 : Rule := ⟨"", [.encourage], .none, "建立文物价值传播推广体系，将文物保护利用常识纳入中小学教育体系和干部教育体系"⟩
theorem rule_188a14e6b874_8 (e : Evidence) (cs : List Claim) :
    review check_188a14e6b874_8 e cs = .matchesText ↔ applies check_188a14e6b874_8 e cs :=
  matches_iff check_188a14e6b874_8 e cs
example : tests check_188a14e6b874_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文节选
第三十一条（节选）　鼓励博物馆与高等院校、科研院所、高新技术企业等合作，开展古蜀文明保护传承、古籍文献保护利用、三国蜀汉文化传承、革命文化传承弘扬等研究，用文物和研究成果弘扬传播天府文化。
政策表述与事项
-/
def check_188a14e6b874_31 : Rule := ⟨"", [.encourage], .none, "博物馆与高等院校、科研院所、高新技术企业等合作，开展古蜀文明保护传承、古籍文献保护利用、三国蜀汉文化传承、革命文化传承弘扬等研究，用文物和研究成果弘扬传播天府文化"⟩
theorem rule_188a14e6b874_31 (e : Evidence) (cs : List Claim) :
    review check_188a14e6b874_31 e cs = .matchesText ↔ applies check_188a14e6b874_31 e cs :=
  matches_iff check_188a14e6b874_31 e cs
example : tests check_188a14e6b874_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文节选
第三十二条（节选）　鼓励文化文物单位开发文化创意和旅游产品，丰富文化体验场景，推进文化遗产开发利用与创意设计、旅游、乡村振兴有机融合，实现文化遗产资源社会共享和活化利用。
政策表述与事项
-/
def check_188a14e6b874_32 : Rule := ⟨"", [.encourage], .none, "文化文物单位开发文化创意和旅游产品，丰富文化体验场景，推进文化遗产开发利用与创意设计、旅游、乡村振兴有机融合，实现文化遗产资源社会共享和活化利用"⟩
theorem rule_188a14e6b874_32 (e : Evidence) (cs : List Claim) :
    review check_188a14e6b874_32 e cs = .matchesText ↔ applies check_188a14e6b874_32 e cs :=
  matches_iff check_188a14e6b874_32 e cs
example : tests check_188a14e6b874_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第二十四条（节选）　鼓励和支持各类机动车停车场或者道路临时停车泊位经营管理者进行信息化、智能化建设或者改造，开展预约停车、泊位查询、在线支付等信息化、智能化服务，提高停车资源利用率和机动车停车场管理水平，促进智慧停车发展。
政策表述与事项
-/
def check_7ec8d810156a_24 : Rule := ⟨"", [.encourage, .support], .none, "各类机动车停车场或者道路临时停车泊位经营管理者进行信息化、智能化建设或者改造，开展预约停车、泊位查询、在线支付等信息化、智能化服务，提高停车资源利用率和机动车停车场管理水平，促进智慧停车发展"⟩
theorem rule_7ec8d810156a_24 (e : Evidence) (cs : List Claim) :
    review check_7ec8d810156a_24 e cs = .matchesText ↔ applies check_7ec8d810156a_24 e cs :=
  matches_iff check_7ec8d810156a_24 e cs
example : tests check_7ec8d810156a_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第八条（节选）　本市支持运用物联网、大数据、云计算、人工智能等技术手段，依托智慧蓉城建设，建立和完善水生态环境智慧监管系统，推进精准治污。
政策表述与事项
-/
def check_709a0cf85ff7_8 : Rule := ⟨"本市", [.support], .none, "运用物联网、大数据、云计算、人工智能等技术手段，依托智慧蓉城建设，建立和完善水生态环境智慧监管系统，推进精准治污"⟩
theorem rule_709a0cf85ff7_8 (e : Evidence) (cs : List Claim) :
    review check_709a0cf85ff7_8 e cs = .matchesText ↔ applies check_709a0cf85ff7_8 e cs :=
  matches_iff check_709a0cf85ff7_8 e cs
example : tests check_709a0cf85ff7_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第九条（节选）　鼓励和引导居（村）民委员会在居民公约、村规民约等制度中纳入水污染防治相关内容。
政策表述与事项
-/
def check_709a0cf85ff7_9 : Rule := ⟨"", [.encourage, .guide], .none, "居（村）民委员会在居民公约、村规民约等制度中纳入水污染防治相关内容"⟩
theorem rule_709a0cf85ff7_9 (e : Evidence) (cs : List Claim) :
    review check_709a0cf85ff7_9 e cs = .matchesText ↔ applies check_709a0cf85ff7_9 e cs :=
  matches_iff check_709a0cf85ff7_9 e cs
example : tests check_709a0cf85ff7_9 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第八条（节选）　鼓励、支持燃气科学技术研究，推广使用安全、节能、高效、环保的燃气新技术、新工艺和新产品。
政策表述与事项
-/
def check_4188d2d5268c_8 : Rule := ⟨"", [.encourage, .support], .none, "燃气科学技术研究，推广使用安全、节能、高效、环保的燃气新技术、新工艺和新产品"⟩
theorem rule_4188d2d5268c_8 (e : Evidence) (cs : List Claim) :
    review check_4188d2d5268c_8 e cs = .matchesText ↔ applies check_4188d2d5268c_8 e cs :=
  matches_iff check_4188d2d5268c_8 e cs
example : tests check_4188d2d5268c_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第八十条（节选）　鼓励业主委员会、物业服务人委托法律、会计、审计、工程、评估、咨询等专业机构为物业管理活动提供专业服务，并向全体业主公布相关报告。
政策表述与事项
-/
def check_82d30cd49249_80 : Rule := ⟨"", [.encourage], .none, "业主委员会、物业服务人委托法律、会计、审计、工程、评估、咨询等专业机构为物业管理活动提供专业服务，并向全体业主公布相关报告"⟩
theorem rule_82d30cd49249_80 (e : Evidence) (cs : List Claim) :
    review check_82d30cd49249_80 e cs = .matchesText ↔ applies check_82d30cd49249_80 e cs :=
  matches_iff check_82d30cd49249_80 e cs
example : tests check_82d30cd49249_80 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第五十一条（节选）　本市鼓励和引导社会资本以特许经营、承包经营、租赁经营等方式，参与生活垃圾源头减量和分类投放、收集、运输、处理以及资源化利用等活动。
政策表述与事项
-/
def check_2a90d6335968_51 : Rule := ⟨"本市", [.encourage, .guide], .none, "社会资本以特许经营、承包经营、租赁经营等方式，参与生活垃圾源头减量和分类投放、收集、运输、处理以及资源化利用等活动"⟩
theorem rule_2a90d6335968_51 (e : Evidence) (cs : List Claim) :
    review check_2a90d6335968_51 e cs = .matchesText ↔ applies check_2a90d6335968_51 e cs :=
  matches_iff check_2a90d6335968_51 e cs
example : tests check_2a90d6335968_51 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第五十四条（节选）　本市鼓励和支持再生资源产品生产、销售和使用，建立涵盖生产、流通、消费等领域的生活垃圾减量和资源化利用机制，完善生活垃圾产业生态链。
政策表述与事项
-/
def check_2a90d6335968_54 : Rule := ⟨"本市", [.encourage, .support], .none, "再生资源产品生产、销售和使用，建立涵盖生产、流通、消费等领域的生活垃圾减量和资源化利用机制，完善生活垃圾产业生态链"⟩
theorem rule_2a90d6335968_54 (e : Evidence) (cs : List Claim) :
    review check_2a90d6335968_54 e cs = .matchesText ↔ applies check_2a90d6335968_54 e cs :=
  matches_iff check_2a90d6335968_54 e cs
example : tests check_2a90d6335968_54 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第二十七条（节选）　鼓励经过培训取得合格证书等具备急救专业技能的社会人员，对急危重症患者按照操作规范实施紧急现场救护，其紧急现场救护行为受法律保护。
政策表述与事项
-/
def check_584a32c36a02_27 : Rule := ⟨"", [.encourage], .none, "经过培训取得合格证书等具备急救专业技能的社会人员，对急危重症患者按照操作规范实施紧急现场救护，其紧急现场救护行为受法律保护"⟩
theorem rule_584a32c36a02_27 (e : Evidence) (cs : List Claim) :
    review check_584a32c36a02_27 e cs = .matchesText ↔ applies check_584a32c36a02_27 e cs :=
  matches_iff check_584a32c36a02_27 e cs
example : tests check_584a32c36a02_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第十三条（节选）　鼓励采取新技术和运用新模式，构建社区生活性服务业新场景，培育新型社区商业，建设发展型、现代型、服务型社区，促进社区业态提升。
政策表述与事项
-/
def check_67152250d4cb_13 : Rule := ⟨"", [.encourage], .none, "采取新技术和运用新模式，构建社区生活性服务业新场景，培育新型社区商业，建设发展型、现代型、服务型社区，促进社区业态提升"⟩
theorem rule_67152250d4cb_13 (e : Evidence) (cs : List Claim) :
    review check_67152250d4cb_13 e cs = .matchesText ↔ applies check_67152250d4cb_13 e cs :=
  matches_iff check_67152250d4cb_13 e cs
example : tests check_67152250d4cb_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第二十八条（节选）　鼓励社区综合体、社区党群服务中心、小区党群服务站、商务楼宇党群服务中心（站），向居民提供一站式服务。
政策表述与事项
-/
def check_67152250d4cb_28 : Rule := ⟨"", [.encourage], .none, "社区综合体、社区党群服务中心、小区党群服务站、商务楼宇党群服务中心（站），向居民提供一站式服务"⟩
theorem rule_67152250d4cb_28 (e : Evidence) (cs : List Claim) :
    review check_67152250d4cb_28 e cs = .matchesText ↔ applies check_67152250d4cb_28 e cs :=
  matches_iff check_67152250d4cb_28 e cs
example : tests check_67152250d4cb_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第二十九条（节选）　鼓励和支持社会组织、社会企业和其他各类公益组织，在社区综合体、社区党群服务中心、小区党群服务站等社区综合服务设施中，为居民提供无偿服务或者低偿服务。
政策表述与事项
-/
def check_67152250d4cb_29 : Rule := ⟨"", [.encourage, .support], .none, "社会组织、社会企业和其他各类公益组织，在社区综合体、社区党群服务中心、小区党群服务站等社区综合服务设施中，为居民提供无偿服务或者低偿服务"⟩
theorem rule_67152250d4cb_29 (e : Evidence) (cs : List Claim) :
    review check_67152250d4cb_29 e cs = .matchesText ↔ applies check_67152250d4cb_29 e cs :=
  matches_iff check_67152250d4cb_29 e cs
example : tests check_67152250d4cb_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第三十三条（节选）　鼓励居民和各类组织参与社区志愿服务，建立社区志愿服务保障和激励机制，推进社区志愿服务制度化、常态化。
政策表述与事项
-/
def check_67152250d4cb_33 : Rule := ⟨"", [.encourage], .none, "居民和各类组织参与社区志愿服务，建立社区志愿服务保障和激励机制，推进社区志愿服务制度化、常态化"⟩
theorem rule_67152250d4cb_33 (e : Evidence) (cs : List Claim) :
    review check_67152250d4cb_33 e cs = .matchesText ↔ applies check_67152250d4cb_33 e cs :=
  matches_iff check_67152250d4cb_33 e cs
example : tests check_67152250d4cb_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第十四条（节选）　鼓励和支持企事业单位、社会团体、其他社会组织及公民依法组建社区教育培训机构，面向社区居民提供社区教育服务。
政策表述与事项
-/
def check_946588ca726c_14 : Rule := ⟨"", [.encourage, .support], .none, "企事业单位、社会团体、其他社会组织及公民依法组建社区教育培训机构，面向社区居民提供社区教育服务"⟩
theorem rule_946588ca726c_14 (e : Evidence) (cs : List Claim) :
    review check_946588ca726c_14 e cs = .matchesText ↔ applies check_946588ca726c_14 e cs :=
  matches_iff check_946588ca726c_14 e cs
example : tests check_946588ca726c_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第二十一条（节选）　鼓励各级各类学校在不影响正常教学前提下，充分利用各自资源优势，在师资、设施、场所等方面为社区教育提供便利，开展社区教育活动。
政策表述与事项
-/
def check_946588ca726c_21 : Rule := ⟨"", [.encourage], .none, "各级各类学校在不影响正常教学前提下，充分利用各自资源优势，在师资、设施、场所等方面为社区教育提供便利，开展社区教育活动"⟩
theorem rule_946588ca726c_21 (e : Evidence) (cs : List Claim) :
    review check_946588ca726c_21 e cs = .matchesText ↔ applies check_946588ca726c_21 e cs :=
  matches_iff check_946588ca726c_21 e cs
example : tests check_946588ca726c_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第三十三条（节选）　鼓励广播、电视、报刊、网络等媒体积极开展社区教育的公益宣传，为社区教育发展营造良好的社会舆论环境。
政策表述与事项
-/
def check_946588ca726c_33 : Rule := ⟨"", [.encourage], .none, "广播、电视、报刊、网络等媒体积极开展社区教育的公益宣传，为社区教育发展营造良好的社会舆论环境"⟩
theorem rule_946588ca726c_33 (e : Evidence) (cs : List Claim) :
    review check_946588ca726c_33 e cs = .matchesText ↔ applies check_946588ca726c_33 e cs :=
  matches_iff check_946588ca726c_33 e cs
example : tests check_946588ca726c_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第十三条（节选）　本市支持企业加大科学技术研究开发投入，加强技术创新能力建设，建立健全技术储备制度，提高持续创新能力和核心竞争力。
政策表述与事项
-/
def check_dc9e860d555c_13 : Rule := ⟨"本市", [.support], .none, "企业加大科学技术研究开发投入，加强技术创新能力建设，建立健全技术储备制度，提高持续创新能力和核心竞争力"⟩
theorem rule_dc9e860d555c_13 (e : Evidence) (cs : List Claim) :
    review check_dc9e860d555c_13 e cs = .matchesText ↔ applies check_dc9e860d555c_13 e cs :=
  matches_iff check_dc9e860d555c_13 e cs
example : tests check_dc9e860d555c_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第十七条（节选）　鼓励和支持本市的科学技术研究开发机构、高等院校设立博士后科研工作站或者流动站，依法在国内外设立分支机构。
政策表述与事项
-/
def check_dc9e860d555c_17 : Rule := ⟨"", [.encourage, .support], .none, "本市的科学技术研究开发机构、高等院校设立博士后科研工作站或者流动站，依法在国内外设立分支机构"⟩
theorem rule_dc9e860d555c_17 (e : Evidence) (cs : List Claim) :
    review check_dc9e860d555c_17 e cs = .matchesText ↔ applies check_dc9e860d555c_17 e cs :=
  matches_iff check_dc9e860d555c_17 e cs
example : tests check_dc9e860d555c_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第二十三条（节选）　鼓励企业采取各种激励措施培养和引进科学技术研究人才，建立有利于技术创新的培训、分配机制，提升职工技术水平和科学文化素质，激发职工从事技术创新、发明创造的积极性，推动企业的科学技术创新。
政策表述与事项
-/
def check_dc9e860d555c_23 : Rule := ⟨"", [.encourage], .none, "企业采取各种激励措施培养和引进科学技术研究人才，建立有利于技术创新的培训、分配机制，提升职工技术水平和科学文化素质，激发职工从事技术创新、发明创造的积极性，推动企业的科学技术创新"⟩
theorem rule_dc9e860d555c_23 (e : Evidence) (cs : List Claim) :
    review check_dc9e860d555c_23 e cs = .matchesText ↔ applies check_dc9e860d555c_23 e cs :=
  matches_iff check_dc9e860d555c_23 e cs
example : tests check_dc9e860d555c_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第二十四条（节选）　鼓励科学技术研究开发机构、高等院校建立完善科学技术创新人才激励机制，实施以增加知识价值为导向的收入分配机制，提高科研人员收入水平，发挥科研人员创新创业积极性。
政策表述与事项
-/
def check_dc9e860d555c_24 : Rule := ⟨"", [.encourage], .none, "科学技术研究开发机构、高等院校建立完善科学技术创新人才激励机制，实施以增加知识价值为导向的收入分配机制，提高科研人员收入水平，发挥科研人员创新创业积极性"⟩
theorem rule_dc9e860d555c_24 (e : Evidence) (cs : List Claim) :
    review check_dc9e860d555c_24 e cs = .matchesText ↔ applies check_dc9e860d555c_24 e cs :=
  matches_iff check_dc9e860d555c_24 e cs
example : tests check_dc9e860d555c_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第三十五条（节选）　鼓励和支持科学技术研究开发机构、高等院校、企业等建设众创空间、科学技术企业孵化器、大学科学技术园等科学技术成果孵化载体，为科学技术成果转化提供技术研发、中试熟化、工程化开发、技术推广与示范、技术交易与投融资等服务。
政策表述与事项
-/
def check_dc9e860d555c_35 : Rule := ⟨"", [.encourage, .support], .none, "科学技术研究开发机构、高等院校、企业等建设众创空间、科学技术企业孵化器、大学科学技术园等科学技术成果孵化载体，为科学技术成果转化提供技术研发、中试熟化、工程化开发、技术推广与示范、技术交易与投融资等服务"⟩
theorem rule_dc9e860d555c_35 (e : Evidence) (cs : List Claim) :
    review check_dc9e860d555c_35 e cs = .matchesText ↔ applies check_dc9e860d555c_35 e cs :=
  matches_iff check_dc9e860d555c_35 e cs
example : tests check_dc9e860d555c_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第四十条（节选）　鼓励和支持科学技术研究开发机构、高等院校、企业举办各类国际性科学技术交流、展会和展览等活动，促进国际科学技术创新资源交流交易和国际技术转移。
政策表述与事项
-/
def check_dc9e860d555c_40 : Rule := ⟨"", [.encourage, .support], .none, "科学技术研究开发机构、高等院校、企业举办各类国际性科学技术交流、展会和展览等活动，促进国际科学技术创新资源交流交易和国际技术转移"⟩
theorem rule_dc9e860d555c_40 (e : Evidence) (cs : List Claim) :
    review check_dc9e860d555c_40 e cs = .matchesText ↔ applies check_dc9e860d555c_40 e cs :=
  matches_iff check_dc9e860d555c_40 e cs
example : tests check_dc9e860d555c_40 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第四十二条（节选）　鼓励和支持科学技术研究开发机构、高等院校、企业建立多种形式的合作机制，协同开展科学技术创新活动。
政策表述与事项
-/
def check_dc9e860d555c_42 : Rule := ⟨"", [.encourage, .support], .none, "科学技术研究开发机构、高等院校、企业建立多种形式的合作机制，协同开展科学技术创新活动"⟩
theorem rule_dc9e860d555c_42 (e : Evidence) (cs : List Claim) :
    review check_dc9e860d555c_42 e cs = .matchesText ↔ applies check_dc9e860d555c_42 e cs :=
  matches_iff check_dc9e860d555c_42 e cs
example : tests check_dc9e860d555c_42 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第四十九条（节选）　鼓励和支持金融机构创新科学技术金融服务模式和信贷产品，完善投融资担保机制和风险分担机制，扩大对科技企业信贷投放规模，开展科学技术担保、知识产权质押等投融资服务。
政策表述与事项
-/
def check_dc9e860d555c_49 : Rule := ⟨"", [.encourage, .support], .none, "金融机构创新科学技术金融服务模式和信贷产品，完善投融资担保机制和风险分担机制，扩大对科技企业信贷投放规模，开展科学技术担保、知识产权质押等投融资服务"⟩
theorem rule_dc9e860d555c_49 (e : Evidence) (cs : List Claim) :
    review check_dc9e860d555c_49 e cs = .matchesText ↔ applies check_dc9e860d555c_49 e cs :=
  matches_iff check_dc9e860d555c_49 e cs
example : tests check_dc9e860d555c_49 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第五十条（节选）　鼓励和支持保险机构根据市场需求开发科学技术保险新品种，为自主创新提供风险保障，推动科学技术成果的产业化。
政策表述与事项
-/
def check_dc9e860d555c_50 : Rule := ⟨"", [.encourage, .support], .none, "保险机构根据市场需求开发科学技术保险新品种，为自主创新提供风险保障，推动科学技术成果的产业化"⟩
theorem rule_dc9e860d555c_50 (e : Evidence) (cs : List Claim) :
    review check_dc9e860d555c_50 e cs = .matchesText ↔ applies check_dc9e860d555c_50 e cs :=
  matches_iff check_dc9e860d555c_50 e cs
example : tests check_dc9e860d555c_50 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第十八条（节选）　本市鼓励企业、高等院校、科研院所、社会组织、个人等各类创新主体参与科技创新中心建设，开展创新创业活动。
政策表述与事项
-/
def check_74e310a9e7a9_18 : Rule := ⟨"本市", [.encourage], .none, "企业、高等院校、科研院所、社会组织、个人等各类创新主体参与科技创新中心建设，开展创新创业活动"⟩
theorem rule_74e310a9e7a9_18 (e : Evidence) (cs : List Claim) :
    review check_74e310a9e7a9_18 e cs = .matchesText ↔ applies check_74e310a9e7a9_18 e cs :=
  matches_iff check_74e310a9e7a9_18 e cs
example : tests check_74e310a9e7a9_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第十九条（节选）　本市支持企业增加研究开发投入，建立企业技术研发平台，根据市场需求制定创新发展规划，自主开展技术、装备和标准的研发应用。
政策表述与事项
-/
def check_74e310a9e7a9_19 : Rule := ⟨"本市", [.support], .none, "企业增加研究开发投入，建立企业技术研发平台，根据市场需求制定创新发展规划，自主开展技术、装备和标准的研发应用"⟩
theorem rule_74e310a9e7a9_19 (e : Evidence) (cs : List Claim) :
    review check_74e310a9e7a9_19 e cs = .matchesText ↔ applies check_74e310a9e7a9_19 e cs :=
  matches_iff check_74e310a9e7a9_19 e cs
example : tests check_74e310a9e7a9_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第二十一条（节选）　本市支持在蓉高等院校、科研院所增强科研能力，建设世界一流大学（学科）和一流科研院所。
政策表述与事项
-/
def check_74e310a9e7a9_21 : Rule := ⟨"本市", [.support], .none, "在蓉高等院校、科研院所增强科研能力，建设世界一流大学（学科）和一流科研院所"⟩
theorem rule_74e310a9e7a9_21 (e : Evidence) (cs : List Claim) :
    review check_74e310a9e7a9_21 e cs = .matchesText ↔ applies check_74e310a9e7a9_21 e cs :=
  matches_iff check_74e310a9e7a9_21 e cs
example : tests check_74e310a9e7a9_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第二十五条（节选）　支持高等院校、科研院所和企业等各类创新主体开展基础研究和应用基础研究，推动关键核心技术领域实现突破，产生颠覆性技术。
政策表述与事项
-/
def check_74e310a9e7a9_25 : Rule := ⟨"", [.support], .none, "高等院校、科研院所和企业等各类创新主体开展基础研究和应用基础研究，推动关键核心技术领域实现突破，产生颠覆性技术"⟩
theorem rule_74e310a9e7a9_25 (e : Evidence) (cs : List Claim) :
    review check_74e310a9e7a9_25 e cs = .matchesText ↔ applies check_74e310a9e7a9_25 e cs :=
  matches_iff check_74e310a9e7a9_25 e cs
example : tests check_74e310a9e7a9_25 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第二十九条（节选）　本市鼓励围绕前沿医学、人工智能、区块链、量子通信、氢能等重点领域，推进前沿交叉研发平台建设，开展技术预测和基础前沿技术、关键核心技术攻关，发展前沿技术和未来产业。
政策表述与事项
-/
def check_74e310a9e7a9_29 : Rule := ⟨"本市", [.encourage], .none, "围绕前沿医学、人工智能、区块链、量子通信、氢能等重点领域，推进前沿交叉研发平台建设，开展技术预测和基础前沿技术、关键核心技术攻关，发展前沿技术和未来产业"⟩
theorem rule_74e310a9e7a9_29 (e : Evidence) (cs : List Claim) :
    review check_74e310a9e7a9_29 e cs = .matchesText ↔ applies check_74e310a9e7a9_29 e cs :=
  matches_iff check_74e310a9e7a9_29 e cs
example : tests check_74e310a9e7a9_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第三十五条（节选）　本市鼓励用人单位按照国家有关规定和自身实际，以品德、能力、业绩为导向，完善人才评价要素和标准，推行代表性成果评价。
政策表述与事项
-/
def check_74e310a9e7a9_35 : Rule := ⟨"本市", [.encourage], .none, "用人单位按照国家有关规定和自身实际，以品德、能力、业绩为导向，完善人才评价要素和标准，推行代表性成果评价"⟩
theorem rule_74e310a9e7a9_35 (e : Evidence) (cs : List Claim) :
    review check_74e310a9e7a9_35 e cs = .matchesText ↔ applies check_74e310a9e7a9_35 e cs :=
  matches_iff check_74e310a9e7a9_35 e cs
example : tests check_74e310a9e7a9_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第三十八条（节选）　鼓励金融机构、金融科技企业以金融科技手段，创新科技金融产品和服务，有效提升金融服务科技创新企业能力。
政策表述与事项
-/
def check_74e310a9e7a9_38 : Rule := ⟨"", [.encourage], .none, "金融机构、金融科技企业以金融科技手段，创新科技金融产品和服务，有效提升金融服务科技创新企业能力"⟩
theorem rule_74e310a9e7a9_38 (e : Evidence) (cs : List Claim) :
    review check_74e310a9e7a9_38 e cs = .matchesText ↔ applies check_74e310a9e7a9_38 e cs :=
  matches_iff check_74e310a9e7a9_38 e cs
example : tests check_74e310a9e7a9_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第四十条（节选）　本市鼓励商业银行建立专门的组织、风险控制和激励考核体系，设立科技支行等科技金融专营机构，开展信用贷款、知识产权质押贷款、股权质押贷款、履约保证保险贷款等融资业务。
政策表述与事项
-/
def check_74e310a9e7a9_40 : Rule := ⟨"本市", [.encourage], .none, "商业银行建立专门的组织、风险控制和激励考核体系，设立科技支行等科技金融专营机构，开展信用贷款、知识产权质押贷款、股权质押贷款、履约保证保险贷款等融资业务"⟩
theorem rule_74e310a9e7a9_40 (e : Evidence) (cs : List Claim) :
    review check_74e310a9e7a9_40 e cs = .matchesText ↔ applies check_74e310a9e7a9_40 e cs :=
  matches_iff check_74e310a9e7a9_40 e cs
example : tests check_74e310a9e7a9_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第三十二条（节选）　本市鼓励在绿色建筑运行和既有建筑绿色改造中，采用合同能源管理、绿色运行专业托管以及其他创新模式。
政策表述与事项
-/
def check_f0914e60044f_32 : Rule := ⟨"本市", [.encourage], .none, "在绿色建筑运行和既有建筑绿色改造中，采用合同能源管理、绿色运行专业托管以及其他创新模式"⟩
theorem rule_f0914e60044f_32 (e : Evidence) (cs : List Claim) :
    review check_f0914e60044f_32 e cs = .matchesText ↔ applies check_f0914e60044f_32 e cs :=
  matches_iff check_f0914e60044f_32 e cs
example : tests check_f0914e60044f_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文节选
第五十六条（节选）　本市鼓励以生态建设营造景观，以招引企业集聚资源，以产业融合实现增值，在乡村形成特色镇（村）、川西林盘、新型社区、精品民宿互为支撑的旅游目的地和消费场景、生活空间、商业形态。
政策表述与事项
-/
def check_959632bbfd68_56 : Rule := ⟨"本市", [.encourage], .none, "以生态建设营造景观，以招引企业集聚资源，以产业融合实现增值，在乡村形成特色镇（村）、川西林盘、新型社区、精品民宿互为支撑的旅游目的地和消费场景、生活空间、商业形态"⟩
theorem rule_959632bbfd68_56 (e : Evidence) (cs : List Claim) :
    review check_959632bbfd68_56 e cs = .matchesText ↔ applies check_959632bbfd68_56 e cs :=
  matches_iff check_959632bbfd68_56 e cs
example : tests check_959632bbfd68_56 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第二十九条（节选）　本市鼓励职业院校学生取得学历证书并通过职业鉴定机构考核，取得相应的职业资格证书。
政策表述与事项
-/
def check_76cf1a8fa0d1_29 : Rule := ⟨"本市", [.encourage], .none, "职业院校学生取得学历证书并通过职业鉴定机构考核，取得相应的职业资格证书"⟩
theorem rule_76cf1a8fa0d1_29 (e : Evidence) (cs : List Claim) :
    review check_76cf1a8fa0d1_29 e cs = .matchesText ↔ applies check_76cf1a8fa0d1_29 e cs :=
  matches_iff check_76cf1a8fa0d1_29 e cs
example : tests check_76cf1a8fa0d1_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第五条（节选）　鼓励、支持计量科学技术研究，采取先进的科学技术和管理方法，为国家法定计量检定机构配备先进的技术设备。
政策表述与事项
-/
def check_0cf9e7f12707_5 : Rule := ⟨"", [.encourage, .support], .none, "计量科学技术研究，采取先进的科学技术和管理方法，为国家法定计量检定机构配备先进的技术设备"⟩
theorem rule_0cf9e7f12707_5 (e : Evidence) (cs : List Claim) :
    review check_0cf9e7f12707_5 e cs = .matchesText ↔ applies check_0cf9e7f12707_5 e cs :=
  matches_iff check_0cf9e7f12707_5 e cs
example : tests check_0cf9e7f12707_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文节选
第八条（节选）　本市支持邮政企业、快递企业加大科技研发投入，推广应用先进技术和设备，提升信息化、智能化发展水平。
政策表述与事项
-/
def check_a05e978f9e4b_8 : Rule := ⟨"本市", [.support], .none, "邮政企业、快递企业加大科技研发投入，推广应用先进技术和设备，提升信息化、智能化发展水平"⟩
theorem rule_a05e978f9e4b_8 (e : Evidence) (cs : List Claim) :
    review check_a05e978f9e4b_8 e cs = .matchesText ↔ applies check_a05e978f9e4b_8 e cs :=
  matches_iff check_a05e978f9e4b_8 e cs
example : tests check_a05e978f9e4b_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第二十一条（节选）　支持灌区实施水旱轮作或者稻鱼共生等稻田保护性耕作制度，优化提升稻田湿地农业生态系统。
政策表述与事项
-/
def check_54ccddac04ca_21 : Rule := ⟨"", [.support], .none, "灌区实施水旱轮作或者稻鱼共生等稻田保护性耕作制度，优化提升稻田湿地农业生态系统"⟩
theorem rule_54ccddac04ca_21 (e : Evidence) (cs : List Claim) :
    review check_54ccddac04ca_21 e cs = .matchesText ↔ applies check_54ccddac04ca_21 e cs :=
  matches_iff check_54ccddac04ca_21 e cs
example : tests check_54ccddac04ca_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
