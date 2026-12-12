import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第十五条（节选）　鼓励开发利用清洁能源和可再生能源，推广应用低碳技术和产品。
政策表述与事项
-/
def check_9227e2f3ffe9_15 : Rule := ⟨"", [.encourage], .none, "开发利用清洁能源和可再生能源，推广应用低碳技术和产品"⟩
theorem rule_9227e2f3ffe9_15 (e : Evidence) (cs : List Claim) :
    review check_9227e2f3ffe9_15 e cs = .matchesText ↔ applies check_9227e2f3ffe9_15 e cs :=
  matches_iff check_9227e2f3ffe9_15 e cs
example : tests check_9227e2f3ffe9_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第十七条（节选）　鼓励合理利用本省旅游资源，开发更具特色的旅游产品，发展具有热带海岛特色和本地民族文化风情的休闲度假、森林生态、休闲农业、休闲疗养、自驾车旅游、体育运动等旅游项目，优化旅游产品结构。
政策表述与事项
-/
def check_9227e2f3ffe9_17 : Rule := ⟨"", [.encourage], .none, "合理利用本省旅游资源，开发更具特色的旅游产品，发展具有热带海岛特色和本地民族文化风情的休闲度假、森林生态、休闲农业、休闲疗养、自驾车旅游、体育运动等旅游项目，优化旅游产品结构"⟩
theorem rule_9227e2f3ffe9_17 (e : Evidence) (cs : List Claim) :
    review check_9227e2f3ffe9_17 e cs = .matchesText ↔ applies check_9227e2f3ffe9_17 e cs :=
  matches_iff check_9227e2f3ffe9_17 e cs
example : tests check_9227e2f3ffe9_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第二十五条（节选）　鼓励国内外金融机构在海南设立分支机构，开展信贷、债券、风险投资、金融租赁、担保、信托等业务；
政策表述与事项
-/
def check_9227e2f3ffe9_25 : Rule := ⟨"", [.encourage], .none, "国内外金融机构在海南设立分支机构，开展信贷、债券、风险投资、金融租赁、担保、信托等业务"⟩
theorem rule_9227e2f3ffe9_25 (e : Evidence) (cs : List Claim) :
    review check_9227e2f3ffe9_25 e cs = .matchesText ↔ applies check_9227e2f3ffe9_25 e cs :=
  matches_iff check_9227e2f3ffe9_25 e cs
example : tests check_9227e2f3ffe9_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第二十七条（节选）　鼓励发展高技术产业，引进国内外知名信息技术企业到本省发展软件和信息服务业；
政策表述与事项
-/
def check_9227e2f3ffe9_27 : Rule := ⟨"", [.encourage], .none, "发展高技术产业，引进国内外知名信息技术企业到本省发展软件和信息服务业"⟩
theorem rule_9227e2f3ffe9_27 (e : Evidence) (cs : List Claim) :
    review check_9227e2f3ffe9_27 e cs = .matchesText ↔ applies check_9227e2f3ffe9_27 e cs :=
  matches_iff check_9227e2f3ffe9_27 e cs
example : tests check_9227e2f3ffe9_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第三十条（节选）　支持发展核电、太阳能、潮汐等新能源，加快推进城乡电网改造，提高电力保障能力。
政策表述与事项
-/
def check_9227e2f3ffe9_30 : Rule := ⟨"", [.support], .none, "发展核电、太阳能、潮汐等新能源，加快推进城乡电网改造，提高电力保障能力"⟩
theorem rule_9227e2f3ffe9_30 (e : Evidence) (cs : List Claim) :
    review check_9227e2f3ffe9_30 e cs = .matchesText ↔ applies check_9227e2f3ffe9_30 e cs :=
  matches_iff check_9227e2f3ffe9_30 e cs
example : tests check_9227e2f3ffe9_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省东坡文化保护发展规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb519470a6cc8
原文节选
第十四条（节选）　鼓励文联、社科联等团体和高校、公共文化服务单位、相关行业组织、东坡文化研究和传播机构以及个人通过学术研究、文艺创作、技艺传授等方式，开展对东坡文化的研究阐释等保护传承活动，挖掘东坡文化的历史脉络和文化精髓，打造高水平东坡文化论坛品牌。
政策表述与事项
-/
def check_bdd693a2f082_14 : Rule := ⟨"", [.encourage], .none, "文联、社科联等团体和高校、公共文化服务单位、相关行业组织、东坡文化研究和传播机构以及个人通过学术研究、文艺创作、技艺传授等方式，开展对东坡文化的研究阐释等保护传承活动，挖掘东坡文化的历史脉络和文化精髓，打造高水平东坡文化论坛品牌"⟩
theorem rule_bdd693a2f082_14 (e : Evidence) (cs : List Claim) :
    review check_bdd693a2f082_14 e cs = .matchesText ↔ applies check_bdd693a2f082_14 e cs :=
  matches_iff check_bdd693a2f082_14 e cs
example : tests check_bdd693a2f082_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省东坡文化保护发展规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb519470a6cc8
原文节选
第十五条（节选）　鼓励依托东坡文化城市联盟，加强省内外东坡文化保护发展的交流合作，在东坡文化节庆活动、社会教育、文学艺术创作、学术研究阐释等方面开展深度合作。
政策表述与事项
-/
def check_bdd693a2f082_15 : Rule := ⟨"", [.encourage], .none, "依托东坡文化城市联盟，加强省内外东坡文化保护发展的交流合作，在东坡文化节庆活动、社会教育、文学艺术创作、学术研究阐释等方面开展深度合作"⟩
theorem rule_bdd693a2f082_15 (e : Evidence) (cs : List Claim) :
    review check_bdd693a2f082_15 e cs = .matchesText ↔ applies check_bdd693a2f082_15 e cs :=
  matches_iff check_bdd693a2f082_15 e cs
example : tests check_bdd693a2f082_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第十二条（节选）　鼓励单位和个人投资公路绿化建设，实行谁投资、谁经营、谁收益原则。
政策表述与事项
-/
def check_d41770e9370c_12 : Rule := ⟨"", [.encourage], .none, "单位和个人投资公路绿化建设，实行谁投资、谁经营、谁收益原则"⟩
theorem rule_d41770e9370c_12 (e : Evidence) (cs : List Claim) :
    review check_d41770e9370c_12 e cs = .matchesText ↔ applies check_d41770e9370c_12 e cs :=
  matches_iff check_d41770e9370c_12 e cs
example : tests check_d41770e9370c_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文节选
第二十条（节选）　支持养老机构设立医疗机构，医疗机构设立养老机构，新建医养结合机构。
政策表述与事项
-/
def check_0fd56186d8c8_20 : Rule := ⟨"", [.support], .none, "养老机构设立医疗机构，医疗机构设立养老机构，新建医养结合机构"⟩
theorem rule_0fd56186d8c8_20 (e : Evidence) (cs : List Claim) :
    review check_0fd56186d8c8_20 e cs = .matchesText ↔ applies check_0fd56186d8c8_20 e cs :=
  matches_iff check_0fd56186d8c8_20 e cs
example : tests check_0fd56186d8c8_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文节选
第二十六条（节选）　支持高等学校、职业院校开设老年服务和管理相关专业或者课程，建设养老服务实习实训基地，培养专业的养老服务人员。
政策表述与事项
-/
def check_0fd56186d8c8_26 : Rule := ⟨"", [.support], .none, "高等学校、职业院校开设老年服务和管理相关专业或者课程，建设养老服务实习实训基地，培养专业的养老服务人员"⟩
theorem rule_0fd56186d8c8_26 (e : Evidence) (cs : List Claim) :
    review check_0fd56186d8c8_26 e cs = .matchesText ↔ applies check_0fd56186d8c8_26 e cs :=
  matches_iff check_0fd56186d8c8_26 e cs
example : tests check_0fd56186d8c8_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第四十三条（节选）　鼓励南繁单位与国内外种业科研单位及相关企业开展科技合作与技术交流，吸引国际国内种业企业进驻南繁基地。
政策表述与事项
-/
def check_d9e6a14006ed_43 : Rule := ⟨"", [.encourage], .none, "南繁单位与国内外种业科研单位及相关企业开展科技合作与技术交流，吸引国际国内种业企业进驻南繁基地"⟩
theorem rule_d9e6a14006ed_43 (e : Evidence) (cs : List Claim) :
    review check_d9e6a14006ed_43 e cs = .matchesText ↔ applies check_d9e6a14006ed_43 e cs :=
  matches_iff check_d9e6a14006ed_43 e cs
example : tests check_d9e6a14006ed_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第二十五条（节选）　鼓励和支持华侨参与海南自由贸易港建设，在建设全面深化改革开放试验区、国家生态文明试验区、国际旅游消费中心、国家重大战略服务保障区中，发挥华侨在海内外联系广泛的独特作用。
政策表述与事项
-/
def check_ce186ae79d0c_25 : Rule := ⟨"", [.encourage, .support], .none, "华侨参与海南自由贸易港建设，在建设全面深化改革开放试验区、国家生态文明试验区、国际旅游消费中心、国家重大战略服务保障区中，发挥华侨在海内外联系广泛的独特作用"⟩
theorem rule_ce186ae79d0c_25 (e : Evidence) (cs : List Claim) :
    review check_ce186ae79d0c_25 e cs = .matchesText ↔ applies check_ce186ae79d0c_25 e cs :=
  matches_iff check_ce186ae79d0c_25 e cs
example : tests check_ce186ae79d0c_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第三十条（节选）　鼓励和支持华侨在本省依法设立研究开发机构，研究开发新技术、新产品、新工艺。
政策表述与事项
-/
def check_ce186ae79d0c_30 : Rule := ⟨"", [.encourage, .support], .none, "华侨在本省依法设立研究开发机构，研究开发新技术、新产品、新工艺"⟩
theorem rule_ce186ae79d0c_30 (e : Evidence) (cs : List Claim) :
    review check_ce186ae79d0c_30 e cs = .matchesText ↔ applies check_ce186ae79d0c_30 e cs :=
  matches_iff check_ce186ae79d0c_30 e cs
example : tests check_ce186ae79d0c_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977da8bea65670
原文节选
第二十五条（节选）　本省鼓励、支持反间谍工作领域的科学研究和技术创新，开发研究有助于提高反间谍工作水平的新技术、新设备；
政策表述与事项
-/
def check_6023e6f6b01e_25 : Rule := ⟨"本省", [.encourage, .support], .none, "反间谍工作领域的科学研究和技术创新，开发研究有助于提高反间谍工作水平的新技术、新设备"⟩
theorem rule_6023e6f6b01e_25 (e : Evidence) (cs : List Claim) :
    review check_6023e6f6b01e_25 e cs = .matchesText ↔ applies check_6023e6f6b01e_25 e cs :=
  matches_iff check_6023e6f6b01e_25 e cs
example : tests check_6023e6f6b01e_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第三十条（节选）　鼓励绿化、景观环境和其他公共用水使用雨水和再生水，逐步减少使用自来水。
政策表述与事项
-/
def check_f50b929bac03_30 : Rule := ⟨"", [.encourage], .none, "绿化、景观环境和其他公共用水使用雨水和再生水，逐步减少使用自来水"⟩
theorem rule_f50b929bac03_30 (e : Evidence) (cs : List Claim) :
    review check_f50b929bac03_30 e cs = .matchesText ↔ applies check_f50b929bac03_30 e cs :=
  matches_iff check_f50b929bac03_30 e cs
example : tests check_f50b929bac03_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第五条（节选）　鼓励国内外企业和其他组织以及个人，投资建设市政设施。
政策表述与事项
-/
def check_814bb514de71_5 : Rule := ⟨"", [.encourage], .none, "国内外企业和其他组织以及个人，投资建设市政设施"⟩
theorem rule_814bb514de71_5 (e : Evidence) (cs : List Claim) :
    review check_814bb514de71_5 e cs = .matchesText ↔ applies check_814bb514de71_5 e cs :=
  matches_iff check_814bb514de71_5 e cs
example : tests check_814bb514de71_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第四十条（节选）　鼓励和支持在劳动争议、道路交通、医疗卫生、旅游、物业管理、消费者权益保护、土地承包、环境保护以及其他矛盾纠纷集中的领域，探索建立专业化的一站式纠纷解决服务平台，提供化解纠纷服务。
政策表述与事项
-/
def check_efdd6ec6e3bf_40 : Rule := ⟨"", [.encourage, .support], .none, "在劳动争议、道路交通、医疗卫生、旅游、物业管理、消费者权益保护、土地承包、环境保护以及其他矛盾纠纷集中的领域，探索建立专业化的一站式纠纷解决服务平台，提供化解纠纷服务"⟩
theorem rule_efdd6ec6e3bf_40 (e : Evidence) (cs : List Claim) :
    review check_efdd6ec6e3bf_40 e cs = .matchesText ↔ applies check_efdd6ec6e3bf_40 e cs :=
  matches_iff check_efdd6ec6e3bf_40 e cs
example : tests check_efdd6ec6e3bf_40 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第十二条（节选）　鼓励和支持基础电信运营商建设国际海底光缆及省内登陆点等信息基础设施，构建安全便利的国际互联网数据专用通道，提高本省的国际通信互联互通水平。
政策表述与事项
-/
def check_9693e8ff41f2_12 : Rule := ⟨"", [.encourage, .support], .none, "基础电信运营商建设国际海底光缆及省内登陆点等信息基础设施，构建安全便利的国际互联网数据专用通道，提高本省的国际通信互联互通水平"⟩
theorem rule_9693e8ff41f2_12 (e : Evidence) (cs : List Claim) :
    review check_9693e8ff41f2_12 e cs = .matchesText ↔ applies check_9693e8ff41f2_12 e cs :=
  matches_iff check_9693e8ff41f2_12 e cs
example : tests check_9693e8ff41f2_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第二十二条（节选）　鼓励大数据生产经营单位将相关数据向全省统一的信息共享交换平台汇聚，或者开发利用政务信息资源开展业务。
政策表述与事项
-/
def check_9693e8ff41f2_22 : Rule := ⟨"", [.encourage], .none, "大数据生产经营单位将相关数据向全省统一的信息共享交换平台汇聚，或者开发利用政务信息资源开展业务"⟩
theorem rule_9693e8ff41f2_22 (e : Evidence) (cs : List Claim) :
    review check_9693e8ff41f2_22 e cs = .matchesText ↔ applies check_9693e8ff41f2_22 e cs :=
  matches_iff check_9693e8ff41f2_22 e cs
example : tests check_9693e8ff41f2_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第二十三条（节选）　鼓励行业协会、学会、商会等组织，医疗、教育、养老等社会服务机构以及从事供水、供电、供气、公共交通、金融、通信等公共服务的企业将依法收集、存储的相关数据，按照本省有关规定向全省统一的信息共享交换平台提供，用于数据的共享和开放。
政策表述与事项
-/
def check_9693e8ff41f2_23 : Rule := ⟨"", [.encourage], .none, "行业协会、学会、商会等组织，医疗、教育、养老等社会服务机构以及从事供水、供电、供气、公共交通、金融、通信等公共服务的企业将依法收集、存储的相关数据，按照本省有关规定向全省统一的信息共享交换平台提供，用于数据的共享和开放"⟩
theorem rule_9693e8ff41f2_23 (e : Evidence) (cs : List Claim) :
    review check_9693e8ff41f2_23 e cs = .matchesText ↔ applies check_9693e8ff41f2_23 e cs :=
  matches_iff check_9693e8ff41f2_23 e cs
example : tests check_9693e8ff41f2_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第三十条（节选）　支持运用大数据等信息技术，加强公共信用数据与互联网、电子商务、第三方信用信息等数据的汇聚整合，推动社会信用体系建设。
政策表述与事项
-/
def check_9693e8ff41f2_30 : Rule := ⟨"", [.support], .none, "运用大数据等信息技术，加强公共信用数据与互联网、电子商务、第三方信用信息等数据的汇聚整合，推动社会信用体系建设"⟩
theorem rule_9693e8ff41f2_30 (e : Evidence) (cs : List Claim) :
    review check_9693e8ff41f2_30 e cs = .matchesText ↔ applies check_9693e8ff41f2_30 e cs :=
  matches_iff check_9693e8ff41f2_30 e cs
example : tests check_9693e8ff41f2_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第十八条（节选）　支持和鼓励实行排污许可管理的企业事业单位和其他生产经营者选用污染防治先进可行技术，加强大气污染防治，减少大气污染物排放。
政策表述与事项
-/
def check_2d7c3fc23df0_18 : Rule := ⟨"", [.support, .encourage], .none, "实行排污许可管理的企业事业单位和其他生产经营者选用污染防治先进可行技术，加强大气污染防治，减少大气污染物排放"⟩
theorem rule_2d7c3fc23df0_18 (e : Evidence) (cs : List Claim) :
    review check_2d7c3fc23df0_18 e cs = .matchesText ↔ applies check_2d7c3fc23df0_18 e cs :=
  matches_iff check_2d7c3fc23df0_18 e cs
example : tests check_2d7c3fc23df0_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第四十五条（节选）　鼓励社会组织和个人向义务教育捐赠，或者按照国家有关基金会管理的规定设立义务教育基金。
政策表述与事项
-/
def check_ad1ec645f7f7_45 : Rule := ⟨"", [.encourage], .none, "社会组织和个人向义务教育捐赠，或者按照国家有关基金会管理的规定设立义务教育基金"⟩
theorem rule_ad1ec645f7f7_45 (e : Evidence) (cs : List Claim) :
    review check_ad1ec645f7f7_45 e cs = .matchesText ↔ applies check_ad1ec645f7f7_45 e cs :=
  matches_iff check_ad1ec645f7f7_45 e cs
example : tests check_ad1ec645f7f7_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b64a4fb54af8
原文节选
第六条（节选）　支持设立野生动物保护基金，推动野生动物保护公益事业发展。
政策表述与事项
-/
def check_a98e0f40762a_6 : Rule := ⟨"", [.support], .none, "设立野生动物保护基金，推动野生动物保护公益事业发展"⟩
theorem rule_a98e0f40762a_6 (e : Evidence) (cs : List Claim) :
    review check_a98e0f40762a_6 e cs = .matchesText ↔ applies check_a98e0f40762a_6 e cs :=
  matches_iff check_a98e0f40762a_6 e cs
example : tests check_a98e0f40762a_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b64a4fb54af8
原文节选
第十六条（节选）　支持建立野生动物检测鉴定机构，引进检测鉴定人才和先进技术设备。
政策表述与事项
-/
def check_a98e0f40762a_16 : Rule := ⟨"", [.support], .none, "建立野生动物检测鉴定机构，引进检测鉴定人才和先进技术设备"⟩
theorem rule_a98e0f40762a_16 (e : Evidence) (cs : List Claim) :
    review check_a98e0f40762a_16 e cs = .matchesText ↔ applies check_a98e0f40762a_16 e cs :=
  matches_iff check_a98e0f40762a_16 e cs
example : tests check_a98e0f40762a_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省少数民族文化保护与开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806e79748a4
原文节选
第二十一条（节选）　鼓励少数民族聚居的村庄根据本民族文化特点，发展少数民族乡村特色旅游。
政策表述与事项
-/
def check_a301548b3d4d_21 : Rule := ⟨"", [.encourage], .none, "少数民族聚居的村庄根据本民族文化特点，发展少数民族乡村特色旅游"⟩
theorem rule_a301548b3d4d_21 (e : Evidence) (cs : List Claim) :
    review check_a301548b3d4d_21 e cs = .matchesText ↔ applies check_a301548b3d4d_21 e cs :=
  matches_iff check_a301548b3d4d_21 e cs
example : tests check_a301548b3d4d_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省少数民族文化保护与开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806e79748a4
原文节选
第三十条（节选）　鼓励大中专院校和职业学校开设少数民族文化特色专业和选修课程，为发展少数民族文化培养实用型技术人才。
政策表述与事项
-/
def check_a301548b3d4d_30 : Rule := ⟨"", [.encourage], .none, "大中专院校和职业学校开设少数民族文化特色专业和选修课程，为发展少数民族文化培养实用型技术人才"⟩
theorem rule_a301548b3d4d_30 (e : Evidence) (cs : List Claim) :
    review check_a301548b3d4d_30 e cs = .matchesText ↔ applies check_a301548b3d4d_30 e cs :=
  matches_iff check_a301548b3d4d_30 e cs
example : tests check_a301548b3d4d_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第二十六条（节选）　鼓励国家机关、社会团体、企业事业单位和学校在招录公务员、招聘员工、招生时，在同等条件下优先录用、聘用、录取志愿服务业绩突出的志愿者。
政策表述与事项
-/
def check_6f1dcee04ca7_26 : Rule := ⟨"", [.encourage], .none, "国家机关、社会团体、企业事业单位和学校在招录公务员、招聘员工、招生时，在同等条件下优先录用、聘用、录取志愿服务业绩突出的志愿者"⟩
theorem rule_6f1dcee04ca7_26 (e : Evidence) (cs : List Claim) :
    review check_6f1dcee04ca7_26 e cs = .matchesText ↔ applies check_6f1dcee04ca7_26 e cs :=
  matches_iff check_6f1dcee04ca7_26 e cs
example : tests check_6f1dcee04ca7_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b349a0095c1b
原文节选
第二十条（节选）　鼓励利用新型传播载体，对文物进行多元化展示。
政策表述与事项
-/
def check_de2f62edfbfe_20 : Rule := ⟨"", [.encourage], .none, "利用新型传播载体，对文物进行多元化展示"⟩
theorem rule_de2f62edfbfe_20 (e : Evidence) (cs : List Claim) :
    review check_de2f62edfbfe_20 e cs = .matchesText ↔ applies check_de2f62edfbfe_20 e cs :=
  matches_iff check_de2f62edfbfe_20 e cs
example : tests check_de2f62edfbfe_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b349a0095c1b
原文节选
第二十六条（节选）　支持符合条件的企业采取关税保证保险、企业增信担保、企业集团财务公司担保等多元化税收担保方式，为文物离开海关特殊监管区域进行保税展览展示提供便利。
政策表述与资格
-/
def check_de2f62edfbfe_26 : Rule := ⟨"", [.support], .qualification "符合条件的", "企业采取关税保证保险、企业增信担保、企业集团财务公司担保等多元化税收担保方式，为文物离开海关特殊监管区域进行保税展览展示提供便利"⟩
theorem rule_de2f62edfbfe_26 (e : Evidence) (cs : List Claim) :
    review check_de2f62edfbfe_26 e cs = .matchesText ↔ applies check_de2f62edfbfe_26 e cs :=
  matches_iff check_de2f62edfbfe_26 e cs
example : tests check_de2f62edfbfe_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省校外托管机构管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912bb26f410144
原文节选
第十四条（节选）　鼓励校外托管机构购买人身意外伤害、安全生产责任等商业保险，分散托管期间的各种风险。
政策表述与事项
-/
def check_07ca87ca45ce_14 : Rule := ⟨"", [.encourage], .none, "校外托管机构购买人身意外伤害、安全生产责任等商业保险，分散托管期间的各种风险"⟩
theorem rule_07ca87ca45ce_14 (e : Evidence) (cs : List Claim) :
    review check_07ca87ca45ce_14 e cs = .matchesText ↔ applies check_07ca87ca45ce_14 e cs :=
  matches_iff check_07ca87ca45ce_14 e cs
example : tests check_07ca87ca45ce_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第十五条（节选）　鼓励气象灾害非防御重点单位，根据实际情况制定气象灾害应急预案，提高气象灾害防御的科学性和规范性。
政策表述与事项
-/
def check_8dff7c4621df_15 : Rule := ⟨"", [.encourage], .none, "气象灾害非防御重点单位，根据实际情况制定气象灾害应急预案，提高气象灾害防御的科学性和规范性"⟩
theorem rule_8dff7c4621df_15 (e : Evidence) (cs : List Claim) :
    review check_8dff7c4621df_15 e cs = .matchesText ↔ applies check_8dff7c4621df_15 e cs :=
  matches_iff check_8dff7c4621df_15 e cs
example : tests check_8dff7c4621df_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省河长制湖长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af6005950846
原文节选
第十九条（节选）　鼓励和引导公民、法人或者其他组织积极参加河湖管理保护，自愿担任义务巡查员、社会监督员等，为河湖管理提供志愿服务。
政策表述与事项
-/
def check_74a952cfd2f9_19 : Rule := ⟨"", [.encourage, .guide], .none, "公民、法人或者其他组织积极参加河湖管理保护，自愿担任义务巡查员、社会监督员等，为河湖管理提供志愿服务"⟩
theorem rule_74a952cfd2f9_19 (e : Evidence) (cs : List Claim) :
    review check_74a952cfd2f9_19 e cs = .matchesText ↔ applies check_74a952cfd2f9_19 e cs :=
  matches_iff check_74a952cfd2f9_19 e cs
example : tests check_74a952cfd2f9_19 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007add41cf
原文节选
第十九条（节选）　鼓励法学专家、法律工作者、法律专业学生等参与法制宣传教育工作，协助有关部门和单位开展法律咨询、法制讲座、法律援助等活动。
政策表述与事项
-/
def check_5f1c1849c1ef_19 : Rule := ⟨"", [.encourage], .none, "法学专家、法律工作者、法律专业学生等参与法制宣传教育工作，协助有关部门和单位开展法律咨询、法制讲座、法律援助等活动"⟩
theorem rule_5f1c1849c1ef_19 (e : Evidence) (cs : List Claim) :
    review check_5f1c1849c1ef_19 e cs = .matchesText ↔ applies check_5f1c1849c1ef_19 e cs :=
  matches_iff check_5f1c1849c1ef_19 e cs
example : tests check_5f1c1849c1ef_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第二十九条（节选）　鼓励国内外组织和个人捐赠、资助爱国卫生工作，投资修建卫生福利设施。
政策表述与事项
-/
def check_1e8dbf9f5a46_29 : Rule := ⟨"", [.encourage], .none, "国内外组织和个人捐赠、资助爱国卫生工作，投资修建卫生福利设施"⟩
theorem rule_1e8dbf9f5a46_29 (e : Evidence) (cs : List Claim) :
    review check_1e8dbf9f5a46_29 e cs = .matchesText ↔ applies check_1e8dbf9f5a46_29 e cs :=
  matches_iff check_1e8dbf9f5a46_29 e cs
example : tests check_1e8dbf9f5a46_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省生态保护补偿条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768950b6240a8f
原文节选
第八条（节选）　鼓励单位和个人按照有关规定向省或者市、县、自治县人民政府海洋主管部门提出申请，主动开展其环境责任之外的海洋生态保护活动。
政策表述与事项
-/
def check_edc8d98f497f_8 : Rule := ⟨"", [.encourage], .none, "单位和个人按照有关规定向省或者市、县、自治县人民政府海洋主管部门提出申请，主动开展其环境责任之外的海洋生态保护活动"⟩
theorem rule_edc8d98f497f_8 (e : Evidence) (cs : List Claim) :
    review check_edc8d98f497f_8 e cs = .matchesText ↔ applies check_edc8d98f497f_8 e cs :=
  matches_iff check_edc8d98f497f_8 e cs
example : tests check_edc8d98f497f_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省生态保护补偿条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768950b6240a8f
原文节选
第十四条（节选）　鼓励生态受益地区与生态保护地区通过签订生态保护补偿协议，采取资金补偿、对口协作、产业转移、人才培训、共建园区等方式开展横向生态保护补偿活动。
政策表述与事项
-/
def check_edc8d98f497f_14 : Rule := ⟨"", [.encourage], .none, "生态受益地区与生态保护地区通过签订生态保护补偿协议，采取资金补偿、对口协作、产业转移、人才培训、共建园区等方式开展横向生态保护补偿活动"⟩
theorem rule_edc8d98f497f_14 (e : Evidence) (cs : List Claim) :
    review check_edc8d98f497f_14 e cs = .matchesText ↔ applies check_edc8d98f497f_14 e cs :=
  matches_iff check_edc8d98f497f_14 e cs
example : tests check_edc8d98f497f_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f12af43ad68a3
原文节选
第二条（节选）　鼓励开发社会保障卡在智慧城市服务、社会便民服务等民生领域的应用功能，促进跨领域、跨行业集成应用。
政策表述与事项
-/
def check_9df6b84a995e_2 : Rule := ⟨"", [.encourage], .none, "开发社会保障卡在智慧城市服务、社会便民服务等民生领域的应用功能，促进跨领域、跨行业集成应用"⟩
theorem rule_9df6b84a995e_2 (e : Evidence) (cs : List Claim) :
    review check_9df6b84a995e_2 e cs = .matchesText ↔ applies check_9df6b84a995e_2 e cs :=
  matches_iff check_9df6b84a995e_2 e cs
example : tests check_9df6b84a995e_2 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第三十八条（节选）　鼓励设立维护社会治安奖励基金，奖励同违法犯罪行为作斗争的公民。
政策表述与事项
-/
def check_87004d71769d_38 : Rule := ⟨"", [.encourage], .none, "设立维护社会治安奖励基金，奖励同违法犯罪行为作斗争的公民"⟩
theorem rule_87004d71769d_38 (e : Evidence) (cs : List Claim) :
    review check_87004d71769d_38 e cs = .matchesText ↔ applies check_87004d71769d_38 e cs :=
  matches_iff check_87004d71769d_38 e cs
example : tests check_87004d71769d_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第二十条（节选）　各级人民政府支持科协及其所属科技团体依法开展工作和活动，根据当地科技、经济和社会发展的需要，将科学技术普及设施纳入建设规划，并保障其建设和发展；
政策表述与事项
-/
def check_6ad3129aa173_20 : Rule := ⟨"各级人民政府", [.support], .none, "科协及其所属科技团体依法开展工作和活动，根据当地科技、经济和社会发展的需要，将科学技术普及设施纳入建设规划，并保障其建设和发展"⟩
theorem rule_6ad3129aa173_20 (e : Evidence) (cs : List Claim) :
    review check_6ad3129aa173_20 e cs = .matchesText ↔ applies check_6ad3129aa173_20 e cs :=
  matches_iff check_6ad3129aa173_20 e cs
example : tests check_6ad3129aa173_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第八条（节选）　鼓励在道路、桥梁等市政基础设施建设中探索建立绿色评价标准，明确等级要求。
政策表述与事项
-/
def check_6f95e019e52d_8 : Rule := ⟨"", [.encourage], .none, "在道路、桥梁等市政基础设施建设中探索建立绿色评价标准，明确等级要求"⟩
theorem rule_6f95e019e52d_8 (e : Evidence) (cs : List Claim) :
    review check_6f95e019e52d_8 e cs = .matchesText ↔ applies check_6f95e019e52d_8 e cs :=
  matches_iff check_6f95e019e52d_8 e cs
example : tests check_6f95e019e52d_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第二十九条（节选）　鼓励城镇新建建筑安装太阳能光伏、太阳能光热系统，按照要求与建筑主体工程同步设计、同步施工、同步验收。
政策表述与事项
-/
def check_6f95e019e52d_29 : Rule := ⟨"", [.encourage], .none, "城镇新建建筑安装太阳能光伏、太阳能光热系统，按照要求与建筑主体工程同步设计、同步施工、同步验收"⟩
theorem rule_6f95e019e52d_29 (e : Evidence) (cs : List Claim) :
    review check_6f95e019e52d_29 e cs = .matchesText ↔ applies check_6f95e019e52d_29 e cs :=
  matches_iff check_6f95e019e52d_29 e cs
example : tests check_6f95e019e52d_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第七条（节选）　鼓励使用甲醇、液化天然气、氢等新能源或者清洁能源，及配备高标准防污染设施设备的国际船舶在中国洋浦港注册登记。
政策表述与事项
-/
def check_3ea86ae5dc84_7 : Rule := ⟨"", [.encourage], .none, "使用甲醇、液化天然气、氢等新能源或者清洁能源，及配备高标准防污染设施设备的国际船舶在中国洋浦港注册登记"⟩
theorem rule_3ea86ae5dc84_7 (e : Evidence) (cs : List Claim) :
    review check_3ea86ae5dc84_7 e cs = .matchesText ↔ applies check_3ea86ae5dc84_7 e cs :=
  matches_iff check_3ea86ae5dc84_7 e cs
example : tests check_3ea86ae5dc84_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第二十七条（节选）　县级以上人民政府鼓励和支持节能咨询、设计、评估、检测、审计等节能服务机构的发展，完善节能服务体系。
政策表述与事项
-/
def check_2eb23fab9946_27 : Rule := ⟨"县级以上人民政府", [.encourage, .support], .none, "节能咨询、设计、评估、检测、审计等节能服务机构的发展，完善节能服务体系"⟩
theorem rule_2eb23fab9946_27 (e : Evidence) (cs : List Claim) :
    review check_2eb23fab9946_27 e cs = .matchesText ↔ applies check_2eb23fab9946_27 e cs :=
  matches_iff check_2eb23fab9946_27 e cs
example : tests check_2eb23fab9946_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第三十一条（节选）　鼓励金融机构创新信贷产品，拓宽担保范围，提高服务效率，为节能服务机构提供项目融资等金融服务。
政策表述与事项
-/
def check_2eb23fab9946_31 : Rule := ⟨"", [.encourage], .none, "金融机构创新信贷产品，拓宽担保范围，提高服务效率，为节能服务机构提供项目融资等金融服务"⟩
theorem rule_2eb23fab9946_31 (e : Evidence) (cs : List Claim) :
    review check_2eb23fab9946_31 e cs = .matchesText ↔ applies check_2eb23fab9946_31 e cs :=
  matches_iff check_2eb23fab9946_31 e cs
example : tests check_2eb23fab9946_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海南省预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f882b2f2a2b
原文节选
第十一条（节选）　鼓励和支持有条件的中小学校建设游泳场所，或者通过购买服务、校馆合作等方式开展中小学生游泳技能、救生技能等培训。
政策表述与资格
-/
def check_9eab14b58129_11 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "中小学校建设游泳场所，或者通过购买服务、校馆合作等方式开展中小学生游泳技能、救生技能等培训"⟩
theorem rule_9eab14b58129_11 (e : Evidence) (cs : List Claim) :
    review check_9eab14b58129_11 e cs = .matchesText ↔ applies check_9eab14b58129_11 e cs :=
  matches_iff check_9eab14b58129_11 e cs
example : tests check_9eab14b58129_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《海南省预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f882b2f2a2b
原文节选
第十二条（节选）　鼓励渔民、村（居）民和其他人员及时劝阻中小学生的危险游泳、戏水行为。
政策表述与事项
-/
def check_9eab14b58129_12 : Rule := ⟨"", [.encourage], .none, "渔民、村（居）民和其他人员及时劝阻中小学生的危险游泳、戏水行为"⟩
theorem rule_9eab14b58129_12 (e : Evidence) (cs : List Claim) :
    review check_9eab14b58129_12 e cs = .matchesText ↔ applies check_9eab14b58129_12 e cs :=
  matches_iff check_9eab14b58129_12 e cs
example : tests check_9eab14b58129_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
