import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《淮安国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
原文节选
第八条（节选）　鼓励、引导单位和个人通过捐赠、资助、投资、成立公益性组织、提供技术或者志愿服务等方式，依法参与淮安国家历史文化名城保护工作。
政策表述与事项
-/
def check_97295f9ae7d5_8 : Rule := ⟨"", [.encourage, .guide], .none, "单位和个人通过捐赠、资助、投资、成立公益性组织、提供技术或者志愿服务等方式，依法参与淮安国家历史文化名城保护工作"⟩
theorem rule_97295f9ae7d5_8 (e : Evidence) (cs : List Claim) :
    review check_97295f9ae7d5_8 e cs = .matchesText ↔ applies check_97295f9ae7d5_8 e cs :=
  matches_iff check_97295f9ae7d5_8 e cs
example : tests check_97295f9ae7d5_8 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮安国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
原文节选
第二十条（节选）　鼓励社会力量合理利用历史资源发展符合保护要求的产业，从事符合产业布局的经营活动。
政策表述与事项
-/
def check_97295f9ae7d5_20 : Rule := ⟨"", [.encourage], .none, "社会力量合理利用历史资源发展符合保护要求的产业，从事符合产业布局的经营活动"⟩
theorem rule_97295f9ae7d5_20 (e : Evidence) (cs : List Claim) :
    review check_97295f9ae7d5_20 e cs = .matchesText ↔ applies check_97295f9ae7d5_20 e cs :=
  matches_iff check_97295f9ae7d5_20 e cs
example : tests check_97295f9ae7d5_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文节选
第七条（节选）　鼓励开展乡村人居环境改善科学技术研究，推广、应用先进技术，提高乡村人居环境质量。
政策表述与事项
-/
def check_cea68238e033_7 : Rule := ⟨"", [.encourage], .none, "开展乡村人居环境改善科学技术研究，推广、应用先进技术，提高乡村人居环境质量"⟩
theorem rule_cea68238e033_7 (e : Evidence) (cs : List Claim) :
    review check_cea68238e033_7 e cs = .matchesText ↔ applies check_cea68238e033_7 e cs :=
  matches_iff check_cea68238e033_7 e cs
example : tests check_cea68238e033_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第九条（节选）　鼓励政府性融资担保机构在可持续经营的前提下，进一步降低担保费率。
政策表述与事项
-/
def check_86e46b5115c1_9 : Rule := ⟨"", [.encourage], .none, "政府性融资担保机构在可持续经营的前提下，进一步降低担保费率"⟩
theorem rule_86e46b5115c1_9 (e : Evidence) (cs : List Claim) :
    review check_86e46b5115c1_9 e cs = .matchesText ↔ applies check_86e46b5115c1_9 e cs :=
  matches_iff check_86e46b5115c1_9 e cs
example : tests check_86e46b5115c1_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第十六条（节选）　鼓励、支持、引导各类行业协会商会健康发展，依法规范和监督行业协会商会的收费、评比、认证等行为。
政策表述与事项
-/
def check_86e46b5115c1_16 : Rule := ⟨"", [.encourage, .support, .guide], .none, "各类行业协会商会健康发展，依法规范和监督行业协会商会的收费、评比、认证等行为"⟩
theorem rule_86e46b5115c1_16 (e : Evidence) (cs : List Claim) :
    review check_86e46b5115c1_16 e cs = .matchesText ↔ applies check_86e46b5115c1_16 e cs :=
  matches_iff check_86e46b5115c1_16 e cs
example : tests check_86e46b5115c1_16 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文节选
第二十六条（节选）　鼓励有条件的县（区）规划建设辐射周边的区域性优质犬只交易中心，满足群众购买优质犬只实际需求。
政策表述与资格
-/
def check_325438a1a8eb_26 : Rule := ⟨"", [.encourage], .qualification "有条件的", "县（区）规划建设辐射周边的区域性优质犬只交易中心，满足群众购买优质犬只实际需求"⟩
theorem rule_325438a1a8eb_26 (e : Evidence) (cs : List Claim) :
    review check_325438a1a8eb_26 e cs = .matchesText ↔ applies check_325438a1a8eb_26 e cs :=
  matches_iff check_325438a1a8eb_26 e cs
example : tests check_325438a1a8eb_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第三十四条（节选）　鼓励和支持公民、法人和其他组织开展古淮河历史、文化研究和宣传推介，保护和开发利用古淮河沿线乡风民俗、民间艺术、传统技艺等文化资源，传承古淮河特色文化。
政策表述与事项
-/
def check_886a0c835495_34 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织开展古淮河历史、文化研究和宣传推介，保护和开发利用古淮河沿线乡风民俗、民间艺术、传统技艺等文化资源，传承古淮河特色文化"⟩
theorem rule_886a0c835495_34 (e : Evidence) (cs : List Claim) :
    review check_886a0c835495_34 e cs = .matchesText ↔ applies check_886a0c835495_34 e cs :=
  matches_iff check_886a0c835495_34 e cs
example : tests check_886a0c835495_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第三十五条（节选）　鼓励和支持旅游经营者依托古淮河文化资源，开发旅游产品，发展文化旅游。
政策表述与事项
-/
def check_886a0c835495_35 : Rule := ⟨"", [.encourage, .support], .none, "旅游经营者依托古淮河文化资源，开发旅游产品，发展文化旅游"⟩
theorem rule_886a0c835495_35 (e : Evidence) (cs : List Claim) :
    review check_886a0c835495_35 e cs = .matchesText ↔ applies check_886a0c835495_35 e cs :=
  matches_iff check_886a0c835495_35 e cs
example : tests check_886a0c835495_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第六条（节选）　鼓励、支持开展地下管线科学技术研究和创新，推广使用新技术、新材料和新工艺，提高地下管线的规划、建设和管理水平。
政策表述与事项
-/
def check_519bd1f33e7f_6 : Rule := ⟨"", [.encourage, .support], .none, "开展地下管线科学技术研究和创新，推广使用新技术、新材料和新工艺，提高地下管线的规划、建设和管理水平"⟩
theorem rule_519bd1f33e7f_6 (e : Evidence) (cs : List Claim) :
    review check_519bd1f33e7f_6 e cs = .matchesText ↔ applies check_519bd1f33e7f_6 e cs :=
  matches_iff check_519bd1f33e7f_6 e cs
example : tests check_519bd1f33e7f_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮安市地理标志促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019072b53e9b2ff3
原文节选
第六条（节选）　支持企业与高等院校、科研院所围绕地理标志产品品种培育、种植养殖、生产加工、流通储藏等方面技术难题开展合作攻关，推进科技成果转化。
政策表述与事项
-/
def check_c37894ddbe51_6 : Rule := ⟨"", [.support], .none, "企业与高等院校、科研院所围绕地理标志产品品种培育、种植养殖、生产加工、流通储藏等方面技术难题开展合作攻关，推进科技成果转化"⟩
theorem rule_c37894ddbe51_6 (e : Evidence) (cs : List Claim) :
    review check_c37894ddbe51_6 e cs = .matchesText ↔ applies check_c37894ddbe51_6 e cs :=
  matches_iff check_c37894ddbe51_6 e cs
example : tests check_c37894ddbe51_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮安市地理标志促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019072b53e9b2ff3
原文节选
第九条（节选）　支持地理标志产品生产经营者推介展示本地地理标志产品，通过各类展会、电子商务平台等拓展地理标志产品推介渠道，增强地理标志品牌社会认知度和影响力。
政策表述与事项
-/
def check_c37894ddbe51_9 : Rule := ⟨"", [.support], .none, "地理标志产品生产经营者推介展示本地地理标志产品，通过各类展会、电子商务平台等拓展地理标志产品推介渠道，增强地理标志品牌社会认知度和影响力"⟩
theorem rule_c37894ddbe51_9 (e : Evidence) (cs : List Claim) :
    review check_c37894ddbe51_9 e cs = .matchesText ↔ applies check_c37894ddbe51_9 e cs :=
  matches_iff check_c37894ddbe51_9 e cs
example : tests check_c37894ddbe51_9 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮安市地理标志促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019072b53e9b2ff3
原文节选
第十条（节选）　鼓励金融机构根据国家有关规定，研发适合地理标志产业发展特点的金融产品和融资模式。
政策表述与事项
-/
def check_c37894ddbe51_10 : Rule := ⟨"", [.encourage], .none, "金融机构根据国家有关规定，研发适合地理标志产业发展特点的金融产品和融资模式"⟩
theorem rule_c37894ddbe51_10 (e : Evidence) (cs : List Claim) :
    review check_c37894ddbe51_10 e cs = .matchesText ↔ applies check_c37894ddbe51_10 e cs :=
  matches_iff check_c37894ddbe51_10 e cs
example : tests check_c37894ddbe51_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮安市地理标志促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019072b53e9b2ff3
原文节选
第十二条（节选）　鼓励开展地理标志产品国际贸易，拓展地理标志产品国际市场，提升地理标志品牌国际影响力。
政策表述与事项
-/
def check_c37894ddbe51_12 : Rule := ⟨"", [.encourage], .none, "开展地理标志产品国际贸易，拓展地理标志产品国际市场，提升地理标志品牌国际影响力"⟩
theorem rule_c37894ddbe51_12 (e : Evidence) (cs : List Claim) :
    review check_c37894ddbe51_12 e cs = .matchesText ↔ applies check_c37894ddbe51_12 e cs :=
  matches_iff check_c37894ddbe51_12 e cs
example : tests check_c37894ddbe51_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
原文节选
第二十二条（节选）　鼓励、引导单位和个人使用建筑垃圾再生产品。
政策表述与事项
-/
def check_34dc7f8cd778_22 : Rule := ⟨"", [.encourage, .guide], .none, "单位和个人使用建筑垃圾再生产品"⟩
theorem rule_34dc7f8cd778_22 (e : Evidence) (cs : List Claim) :
    review check_34dc7f8cd778_22 e cs = .matchesText ↔ applies check_34dc7f8cd778_22 e cs :=
  matches_iff check_34dc7f8cd778_22 e cs
example : tests check_34dc7f8cd778_22 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第九条（节选）　鼓励成年公民面对不法行为和重大险情时，勇于保护国家、集体利益和人民群众的生命财产安全。
政策表述与事项
-/
def check_da58e444018b_9 : Rule := ⟨"", [.encourage], .none, "成年公民面对不法行为和重大险情时，勇于保护国家、集体利益和人民群众的生命财产安全"⟩
theorem rule_da58e444018b_9 (e : Evidence) (cs : List Claim) :
    review check_da58e444018b_9 e cs = .matchesText ↔ applies check_da58e444018b_9 e cs :=
  matches_iff check_da58e444018b_9 e cs
example : tests check_da58e444018b_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第二十七条（节选）　鼓励国家机关、基层自治组织、企事业单位、社会团体和其他组织，对本单位在文明行为促进工作中作出贡献的人员和文明行为先进人物进行表扬和奖励。
政策表述与事项
-/
def check_da58e444018b_27 : Rule := ⟨"", [.encourage], .none, "国家机关、基层自治组织、企事业单位、社会团体和其他组织，对本单位在文明行为促进工作中作出贡献的人员和文明行为先进人物进行表扬和奖励"⟩
theorem rule_da58e444018b_27 (e : Evidence) (cs : List Claim) :
    review check_da58e444018b_27 e cs = .matchesText ↔ applies check_da58e444018b_27 e cs :=
  matches_iff check_da58e444018b_27 e cs
example : tests check_da58e444018b_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
