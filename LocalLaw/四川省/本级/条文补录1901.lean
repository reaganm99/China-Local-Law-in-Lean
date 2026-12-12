import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第五条（节选）　鼓励自贸试验区先行先试，以制度创新为核心推动全面创新，充分激发市场主体活力。
政策表述与事项
-/
def check_ad3144615eaa_5 : Rule := ⟨"", [.encourage], .none, "自贸试验区先行先试，以制度创新为核心推动全面创新，充分激发市场主体活力"⟩
theorem rule_ad3144615eaa_5 (e : Evidence) (cs : List Claim) :
    review check_ad3144615eaa_5 e cs = .matchesText ↔ applies check_ad3144615eaa_5 e cs :=
  matches_iff check_ad3144615eaa_5 e cs
example : tests check_ad3144615eaa_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第二十三条（节选）　支持自贸试验区内法人和其他组织开展境外投资合作，对一般性境外投资项目和设立企业实行备案制。
政策表述与事项
-/
def check_ad3144615eaa_23 : Rule := ⟨"", [.support], .none, "自贸试验区内法人和其他组织开展境外投资合作，对一般性境外投资项目和设立企业实行备案制"⟩
theorem rule_ad3144615eaa_23 (e : Evidence) (cs : List Claim) :
    review check_ad3144615eaa_23 e cs = .matchesText ↔ applies check_ad3144615eaa_23 e cs :=
  matches_iff check_ad3144615eaa_23 e cs
example : tests check_ad3144615eaa_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第二十六条（节选）　鼓励国有企业依托自贸试验区创新发展路径，推进产权多元化改革，完善现代企业制度，参与国际市场竞争。
政策表述与事项
-/
def check_ad3144615eaa_26 : Rule := ⟨"", [.encourage], .none, "国有企业依托自贸试验区创新发展路径，推进产权多元化改革，完善现代企业制度，参与国际市场竞争"⟩
theorem rule_ad3144615eaa_26 (e : Evidence) (cs : List Claim) :
    review check_ad3144615eaa_26 e cs = .matchesText ↔ applies check_ad3144615eaa_26 e cs :=
  matches_iff check_ad3144615eaa_26 e cs
example : tests check_ad3144615eaa_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第二十九条（节选）　支持天府新区发展离岸贸易、转口贸易、跨境电商、外贸综合服务等业态，推动外贸企业开展产品绿色环保转型，优化服务贸易结构，促进服务贸易创新发展。
政策表述与事项
-/
def check_58ca21d3338a_29 : Rule := ⟨"", [.support], .none, "天府新区发展离岸贸易、转口贸易、跨境电商、外贸综合服务等业态，推动外贸企业开展产品绿色环保转型，优化服务贸易结构，促进服务贸易创新发展"⟩
theorem rule_58ca21d3338a_29 (e : Evidence) (cs : List Claim) :
    review check_58ca21d3338a_29 e cs = .matchesText ↔ applies check_58ca21d3338a_29 e cs :=
  matches_iff check_58ca21d3338a_29 e cs
example : tests check_58ca21d3338a_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第三十四条（节选）　支持天府新区提升保税监管场所能级，增强海关特殊监管区域保税研发、保税检测、保税维修、保税展示交易等功能。
政策表述与事项
-/
def check_58ca21d3338a_34 : Rule := ⟨"", [.support], .none, "天府新区提升保税监管场所能级，增强海关特殊监管区域保税研发、保税检测、保税维修、保税展示交易等功能"⟩
theorem rule_58ca21d3338a_34 (e : Evidence) (cs : List Claim) :
    review check_58ca21d3338a_34 e cs = .matchesText ↔ applies check_58ca21d3338a_34 e cs :=
  matches_iff check_58ca21d3338a_34 e cs
example : tests check_58ca21d3338a_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第三十五条（节选）　支持天府新区依法开展环境影响评价改革试点，可根据环境质量改善情况核定污染物排放总量，开展区域环境影响评价等试点工作，探索环境影响评价审批简化模式。
政策表述与事项
-/
def check_58ca21d3338a_35 : Rule := ⟨"", [.support], .none, "天府新区依法开展环境影响评价改革试点，可根据环境质量改善情况核定污染物排放总量，开展区域环境影响评价等试点工作，探索环境影响评价审批简化模式"⟩
theorem rule_58ca21d3338a_35 (e : Evidence) (cs : List Claim) :
    review check_58ca21d3338a_35 e cs = .matchesText ↔ applies check_58ca21d3338a_35 e cs :=
  matches_iff check_58ca21d3338a_35 e cs
example : tests check_58ca21d3338a_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第四十三条（节选）　支持在天府新区规划协调管控区开展区域合作，推进天府新区外围区域的生态保育、休闲旅游、生态农业的协同发展。
政策表述与事项
-/
def check_58ca21d3338a_43 : Rule := ⟨"", [.support], .none, "在天府新区规划协调管控区开展区域合作，推进天府新区外围区域的生态保育、休闲旅游、生态农业的协同发展"⟩
theorem rule_58ca21d3338a_43 (e : Evidence) (cs : List Claim) :
    review check_58ca21d3338a_43 e cs = .matchesText ↔ applies check_58ca21d3338a_43 e cs :=
  matches_iff check_58ca21d3338a_43 e cs
example : tests check_58ca21d3338a_43 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第十九条（节选）　支持中小企业通过发行债券和资产证券化等方式，拓宽直接融资渠道。
政策表述与事项
-/
def check_34ba5e16deec_19 : Rule := ⟨"", [.support], .none, "中小企业通过发行债券和资产证券化等方式，拓宽直接融资渠道"⟩
theorem rule_34ba5e16deec_19 (e : Evidence) (cs : List Claim) :
    review check_34ba5e16deec_19 e cs = .matchesText ↔ applies check_34ba5e16deec_19 e cs :=
  matches_iff check_34ba5e16deec_19 e cs
example : tests check_34ba5e16deec_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第二十二条（节选）　鼓励保险机构推广信用保险和贷款保证保险等业务，开发适应中小企业特点的保险产品，发挥保险机构风险管理优势，提高保险业服务小型微型企业能力。
政策表述与事项
-/
def check_34ba5e16deec_22 : Rule := ⟨"", [.encourage], .none, "保险机构推广信用保险和贷款保证保险等业务，开发适应中小企业特点的保险产品，发挥保险机构风险管理优势，提高保险业服务小型微型企业能力"⟩
theorem rule_34ba5e16deec_22 (e : Evidence) (cs : List Claim) :
    review check_34ba5e16deec_22 e cs = .matchesText ↔ applies check_34ba5e16deec_22 e cs :=
  matches_iff check_34ba5e16deec_22 e cs
example : tests check_34ba5e16deec_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第六条（节选）　鼓励和支持研发、引进、推广、应用先进的农业技术，普及农业科学技术知识，创新农业技术推广方式方法，促进农业技术推广的国际合作与交流。
政策表述与事项
-/
def check_ad07597c7608_6 : Rule := ⟨"", [.encourage, .support], .none, "研发、引进、推广、应用先进的农业技术，普及农业科学技术知识，创新农业技术推广方式方法，促进农业技术推广的国际合作与交流"⟩
theorem rule_ad07597c7608_6 (e : Evidence) (cs : List Claim) :
    review check_ad07597c7608_6 e cs = .matchesText ↔ applies check_ad07597c7608_6 e cs :=
  matches_iff check_ad07597c7608_6 e cs
example : tests check_ad07597c7608_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文节选
第十条（节选）　鼓励台湾同胞投资企业在本省依法建立或者与科研机构、高等学校、中等职业学校、企业联合设立研究开发机构，开展基础研究和共性关键技术研究，联合培养研发团队和技术人才。
政策表述与事项
-/
def check_831bb188b522_10 : Rule := ⟨"", [.encourage], .none, "台湾同胞投资企业在本省依法建立或者与科研机构、高等学校、中等职业学校、企业联合设立研究开发机构，开展基础研究和共性关键技术研究，联合培养研发团队和技术人才"⟩
theorem rule_831bb188b522_10 (e : Evidence) (cs : List Claim) :
    review check_831bb188b522_10 e cs = .matchesText ↔ applies check_831bb188b522_10 e cs :=
  matches_iff check_831bb188b522_10 e cs
example : tests check_831bb188b522_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第五条（节选）　鼓励、支持母婴保健领域的教育和科学研究，推广先进、实用的母婴保健技术，普及母婴保健科学知识。
政策表述与事项
-/
def check_9d360930a176_5 : Rule := ⟨"", [.encourage, .support], .none, "母婴保健领域的教育和科学研究，推广先进、实用的母婴保健技术，普及母婴保健科学知识"⟩
theorem rule_9d360930a176_5 (e : Evidence) (cs : List Claim) :
    review check_9d360930a176_5 e cs = .matchesText ↔ applies check_9d360930a176_5 e cs :=
  matches_iff check_9d360930a176_5 e cs
example : tests check_9d360930a176_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第七条（节选）　鼓励和支持水土保持科学技术研究，提高水土保持科学技术水平，推广水土保持的先进技术，培养水土保持科学技术人才。
政策表述与事项
-/
def check_6442fbee8fb4_7 : Rule := ⟨"", [.encourage, .support], .none, "水土保持科学技术研究，提高水土保持科学技术水平，推广水土保持的先进技术，培养水土保持科学技术人才"⟩
theorem rule_6442fbee8fb4_7 (e : Evidence) (cs : List Claim) :
    review check_6442fbee8fb4_7 e cs = .matchesText ↔ applies check_6442fbee8fb4_7 e cs :=
  matches_iff check_6442fbee8fb4_7 e cs
example : tests check_6442fbee8fb4_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第十条（节选）　鼓励引进国内外资金、先进技术和人才开发利用渔业水域，大力发展名、特、优水生动物、水生植物的养殖生产和渔业加工业。
政策表述与事项
-/
def check_9fa4ccb2e777_10 : Rule := ⟨"", [.encourage], .none, "引进国内外资金、先进技术和人才开发利用渔业水域，大力发展名、特、优水生动物、水生植物的养殖生产和渔业加工业"⟩
theorem rule_9fa4ccb2e777_10 (e : Evidence) (cs : List Claim) :
    review check_9fa4ccb2e777_10 e cs = .matchesText ↔ applies check_9fa4ccb2e777_10 e cs :=
  matches_iff check_9fa4ccb2e777_10 e cs
example : tests check_9fa4ccb2e777_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第八条（节选）　县级以上地方人民政府鼓励和支持节能咨询、设计、评估、检测、审计、认证等节能服务机构的发展，完善节能服务体系。
政策表述与事项
-/
def check_085d916a94dc_8 : Rule := ⟨"县级以上地方人民政府", [.encourage, .support], .none, "节能咨询、设计、评估、检测、审计、认证等节能服务机构的发展，完善节能服务体系"⟩
theorem rule_085d916a94dc_8 (e : Evidence) (cs : List Claim) :
    review check_085d916a94dc_8 e cs = .matchesText ↔ applies check_085d916a94dc_8 e cs :=
  matches_iff check_085d916a94dc_8 e cs
example : tests check_085d916a94dc_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第三十七条（节选）　鼓励金融机构创新信贷产品，拓宽担保范围，提高服务效率，为节能服务机构提供项目融资等金融服务。
政策表述与事项
-/
def check_085d916a94dc_37 : Rule := ⟨"", [.encourage], .none, "金融机构创新信贷产品，拓宽担保范围，提高服务效率，为节能服务机构提供项目融资等金融服务"⟩
theorem rule_085d916a94dc_37 (e : Evidence) (cs : List Claim) :
    review check_085d916a94dc_37 e cs = .matchesText ↔ applies check_085d916a94dc_37 e cs :=
  matches_iff check_085d916a94dc_37 e cs
example : tests check_085d916a94dc_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省《中华人民共和国防沙治沙法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7b23413ea7
原文节选
第十九条（节选）　鼓励、支持、引导单位和个人从事营利性治沙活动，依法开发利用沙地资源。
政策表述与事项
-/
def check_5b0557a60770_19 : Rule := ⟨"", [.encourage, .support, .guide], .none, "单位和个人从事营利性治沙活动，依法开发利用沙地资源"⟩
theorem rule_5b0557a60770_19 (e : Evidence) (cs : List Claim) :
    review check_5b0557a60770_19 e cs = .matchesText ↔ applies check_5b0557a60770_19 e cs :=
  matches_iff check_5b0557a60770_19 e cs
example : tests check_5b0557a60770_19 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第十一条（节选）　鼓励依法开展文明劝导、义务讲解、文化传播等三星堆遗址保护志愿服务，增强公众文物保护意识。
政策表述与事项
-/
def check_510d09dfe268_11 : Rule := ⟨"", [.encourage], .none, "依法开展文明劝导、义务讲解、文化传播等三星堆遗址保护志愿服务，增强公众文物保护意识"⟩
theorem rule_510d09dfe268_11 (e : Evidence) (cs : List Claim) :
    review check_510d09dfe268_11 e cs = .matchesText ↔ applies check_510d09dfe268_11 e cs :=
  matches_iff check_510d09dfe268_11 e cs
example : tests check_510d09dfe268_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第三十二条（节选）　鼓励开展与三星堆遗址相关文化交流、文艺创作、文化创意产品开发等活动，在确保文物安全的前提下发展遗址特色文化和旅游产业，促进文旅融合发展。
政策表述与事项
-/
def check_510d09dfe268_32 : Rule := ⟨"", [.encourage], .none, "开展与三星堆遗址相关文化交流、文艺创作、文化创意产品开发等活动，在确保文物安全的前提下发展遗址特色文化和旅游产业，促进文旅融合发展"⟩
theorem rule_510d09dfe268_32 (e : Evidence) (cs : List Claim) :
    review check_510d09dfe268_32 e cs = .matchesText ↔ applies check_510d09dfe268_32 e cs :=
  matches_iff check_510d09dfe268_32 e cs
example : tests check_510d09dfe268_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第三十四条（节选）　支持三星堆国家文物保护利用示范区建设，推动区域性文物资源整合和保护利用，促进地方经济社会可持续发展。
政策表述与事项
-/
def check_510d09dfe268_34 : Rule := ⟨"", [.support], .none, "三星堆国家文物保护利用示范区建设，推动区域性文物资源整合和保护利用，促进地方经济社会可持续发展"⟩
theorem rule_510d09dfe268_34 (e : Evidence) (cs : List Claim) :
    review check_510d09dfe268_34 e cs = .matchesText ↔ applies check_510d09dfe268_34 e cs :=
  matches_iff check_510d09dfe268_34 e cs
example : tests check_510d09dfe268_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第七条（节选）　鼓励和支持单位和个人积极申请专利，提高专利的运用水平，做好专利保护工作。
政策表述与事项
-/
def check_f1f6318e690d_7 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人积极申请专利，提高专利的运用水平，做好专利保护工作"⟩
theorem rule_f1f6318e690d_7 (e : Evidence) (cs : List Claim) :
    review check_f1f6318e690d_7 e cs = .matchesText ↔ applies check_f1f6318e690d_7 e cs :=
  matches_iff check_f1f6318e690d_7 e cs
example : tests check_f1f6318e690d_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第十八条（节选）　支持依托现有资源建设中医治未病中心和康复中心，推动各级各类医疗机构开展中医特色治未病和康复服务，提高乡镇卫生院、社区卫生服务中心的中医药治未病和康复服务能力。
政策表述与事项
-/
def check_269e820c5cf3_18 : Rule := ⟨"", [.support], .none, "依托现有资源建设中医治未病中心和康复中心，推动各级各类医疗机构开展中医特色治未病和康复服务，提高乡镇卫生院、社区卫生服务中心的中医药治未病和康复服务能力"⟩
theorem rule_269e820c5cf3_18 (e : Evidence) (cs : List Claim) :
    review check_269e820c5cf3_18 e cs = .matchesText ↔ applies check_269e820c5cf3_18 e cs :=
  matches_iff check_269e820c5cf3_18 e cs
example : tests check_269e820c5cf3_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第二十六条（节选）　支持中药生产企业装备升级、技术集成和工艺创新，建设标准化和现代化的中药生产工艺、流程，运用现代质量控制技术，提高中药饮片、中成药质量。
政策表述与事项
-/
def check_269e820c5cf3_26 : Rule := ⟨"", [.support], .none, "中药生产企业装备升级、技术集成和工艺创新，建设标准化和现代化的中药生产工艺、流程，运用现代质量控制技术，提高中药饮片、中成药质量"⟩
theorem rule_269e820c5cf3_26 (e : Evidence) (cs : List Claim) :
    review check_269e820c5cf3_26 e cs = .matchesText ↔ applies check_269e820c5cf3_26 e cs :=
  matches_iff check_269e820c5cf3_26 e cs
example : tests check_269e820c5cf3_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第二十九条（节选）　鼓励支持中医药理论研究与应用研究，推进中医药人才发展，培养中医药基础、临床、产业、健康服务业等领域的中医药技能人才和紧缺人才。
政策表述与事项
-/
def check_269e820c5cf3_29 : Rule := ⟨"", [.encourage, .support], .none, "中医药理论研究与应用研究，推进中医药人才发展，培养中医药基础、临床、产业、健康服务业等领域的中医药技能人才和紧缺人才"⟩
theorem rule_269e820c5cf3_29 (e : Evidence) (cs : List Claim) :
    review check_269e820c5cf3_29 e cs = .matchesText ↔ applies check_269e820c5cf3_29 e cs :=
  matches_iff check_269e820c5cf3_29 e cs
example : tests check_269e820c5cf3_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第三十九条（节选）　鼓励建立重大疑难疾病中西医临床协作机制，形成具有中医特点的中西医结合诊疗方案，提升中西医结合治疗效果。
政策表述与事项
-/
def check_269e820c5cf3_39 : Rule := ⟨"", [.encourage], .none, "建立重大疑难疾病中西医临床协作机制，形成具有中医特点的中西医结合诊疗方案，提升中西医结合治疗效果"⟩
theorem rule_269e820c5cf3_39 (e : Evidence) (cs : List Claim) :
    review check_269e820c5cf3_39 e cs = .matchesText ↔ applies check_269e820c5cf3_39 e cs :=
  matches_iff check_269e820c5cf3_39 e cs
example : tests check_269e820c5cf3_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第十九条（节选）　鼓励建立各类市场主体参与乡村资源整合机制，发展特色产业和产品。
政策表述与事项
-/
def check_4f55605d201f_19 : Rule := ⟨"", [.encourage], .none, "建立各类市场主体参与乡村资源整合机制，发展特色产业和产品"⟩
theorem rule_4f55605d201f_19 (e : Evidence) (cs : List Claim) :
    review check_4f55605d201f_19 e cs = .matchesText ↔ applies check_4f55605d201f_19 e cs :=
  matches_iff check_4f55605d201f_19 e cs
example : tests check_4f55605d201f_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第四十六条（节选）　鼓励青年公职人员到乡村振兴一线锻炼，建立新进公职人员到农村开展定期服务制度。
政策表述与事项
-/
def check_4f55605d201f_46 : Rule := ⟨"", [.encourage], .none, "青年公职人员到乡村振兴一线锻炼，建立新进公职人员到农村开展定期服务制度"⟩
theorem rule_4f55605d201f_46 (e : Evidence) (cs : List Claim) :
    review check_4f55605d201f_46 e cs = .matchesText ↔ applies check_4f55605d201f_46 e cs :=
  matches_iff check_4f55605d201f_46 e cs
example : tests check_4f55605d201f_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第二十一条（节选）　鼓励境内外各种投资主体在本省设立风险投资机构，参与企业技术创新工作。
政策表述与事项
-/
def check_6672fb9fa0a5_21 : Rule := ⟨"", [.encourage], .none, "境内外各种投资主体在本省设立风险投资机构，参与企业技术创新工作"⟩
theorem rule_6672fb9fa0a5_21 (e : Evidence) (cs : List Claim) :
    review check_6672fb9fa0a5_21 e cs = .matchesText ↔ applies check_6672fb9fa0a5_21 e cs :=
  matches_iff check_6672fb9fa0a5_21 e cs
example : tests check_6672fb9fa0a5_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第八条（节选）　鼓励新闻媒体及时曝光损害营商环境的行为和典型案件，发挥舆论监督作用。
政策表述与事项
-/
def check_09cb5b8524e2_8 : Rule := ⟨"", [.encourage], .none, "新闻媒体及时曝光损害营商环境的行为和典型案件，发挥舆论监督作用"⟩
theorem rule_09cb5b8524e2_8 (e : Evidence) (cs : List Claim) :
    review check_09cb5b8524e2_8 e cs = .matchesText ↔ applies check_09cb5b8524e2_8 e cs :=
  matches_iff check_09cb5b8524e2_8 e cs
example : tests check_09cb5b8524e2_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第二十六条（节选）　鼓励各类市场主体建立健全合规管理制度和风险识别预警机制，对经营行为进行全流程、全方位合规管理，推动合规管理与法律、审计、内控等风险管理工作相衔接。
政策表述与事项
-/
def check_09cb5b8524e2_26 : Rule := ⟨"", [.encourage], .none, "各类市场主体建立健全合规管理制度和风险识别预警机制，对经营行为进行全流程、全方位合规管理，推动合规管理与法律、审计、内控等风险管理工作相衔接"⟩
theorem rule_09cb5b8524e2_26 (e : Evidence) (cs : List Claim) :
    review check_09cb5b8524e2_26 e cs = .matchesText ↔ applies check_09cb5b8524e2_26 e cs :=
  matches_iff check_09cb5b8524e2_26 e cs
example : tests check_09cb5b8524e2_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第六十七条（节选）　鼓励通过专业化的法律服务，帮助民营企业、中小企业防范法律风险，及时高效解决各类纠纷。
政策表述与事项
-/
def check_09cb5b8524e2_67 : Rule := ⟨"", [.encourage], .none, "通过专业化的法律服务，帮助民营企业、中小企业防范法律风险，及时高效解决各类纠纷"⟩
theorem rule_09cb5b8524e2_67 (e : Evidence) (cs : List Claim) :
    review check_09cb5b8524e2_67 e cs = .matchesText ↔ applies check_09cb5b8524e2_67 e cs :=
  matches_iff check_09cb5b8524e2_67 e cs
example : tests check_09cb5b8524e2_67 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第九条（节选）　鼓励开展对外体育交往，积极参与国际体育运动，加强体育文化交流，推动四川传统体育项目参与国际交流。
政策表述与事项
-/
def check_f25451725166_9 : Rule := ⟨"", [.encourage], .none, "开展对外体育交往，积极参与国际体育运动，加强体育文化交流，推动四川传统体育项目参与国际交流"⟩
theorem rule_f25451725166_9 (e : Evidence) (cs : List Claim) :
    review check_f25451725166_9 e cs = .matchesText ↔ applies check_f25451725166_9 e cs :=
  matches_iff check_f25451725166_9 e cs
example : tests check_f25451725166_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第三十二条（节选）　鼓励因地制宜、量力而行，结合本地实际，申（举）办国际性、全国性重大体育赛事；
政策表述与事项
-/
def check_f25451725166_32 : Rule := ⟨"", [.encourage], .none, "因地制宜、量力而行，结合本地实际，申（举）办国际性、全国性重大体育赛事"⟩
theorem rule_f25451725166_32 (e : Evidence) (cs : List Claim) :
    review check_f25451725166_32 e cs = .matchesText ↔ applies check_f25451725166_32 e cs :=
  matches_iff check_f25451725166_32 e cs
example : tests check_f25451725166_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第三十三条（节选）　支持各地结合产业基础、资源禀赋和环境特点，发展冰雪、航空、山地、水上等特色体育产业。
政策表述与事项
-/
def check_f25451725166_33 : Rule := ⟨"", [.support], .none, "各地结合产业基础、资源禀赋和环境特点，发展冰雪、航空、山地、水上等特色体育产业"⟩
theorem rule_f25451725166_33 (e : Evidence) (cs : List Claim) :
    review check_f25451725166_33 e cs = .matchesText ↔ applies check_f25451725166_33 e cs :=
  matches_iff check_f25451725166_33 e cs
example : tests check_f25451725166_33 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第三十四条（节选）　支持有条件的地区建设高质量户外运动目的地，依托国家公园、自然保护区、自然公园等自然保护地，在符合安全要求的前提下，依法依规开展户外运动。
政策表述与资格
-/
def check_f25451725166_34 : Rule := ⟨"", [.support], .qualification "有条件的", "地区建设高质量户外运动目的地，依托国家公园、自然保护区、自然公园等自然保护地，在符合安全要求的前提下，依法依规开展户外运动"⟩
theorem rule_f25451725166_34 (e : Evidence) (cs : List Claim) :
    review check_f25451725166_34 e cs = .matchesText ↔ applies check_f25451725166_34 e cs :=
  matches_iff check_f25451725166_34 e cs
example : tests check_f25451725166_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第三十五条（节选）　鼓励利用公共资源交易平台，推动场馆运营权、体育知识产权等体育要素资源流动。
政策表述与事项
-/
def check_f25451725166_35 : Rule := ⟨"", [.encourage], .none, "利用公共资源交易平台，推动场馆运营权、体育知识产权等体育要素资源流动"⟩
theorem rule_f25451725166_35 (e : Evidence) (cs : List Claim) :
    review check_f25451725166_35 e cs = .matchesText ↔ applies check_f25451725166_35 e cs :=
  matches_iff check_f25451725166_35 e cs
example : tests check_f25451725166_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第三十九条（节选）　支持鼓励社会力量参与建设运营体育场地设施。
政策表述与事项
-/
def check_f25451725166_39 : Rule := ⟨"", [.support, .encourage], .none, "社会力量参与建设运营体育场地设施"⟩
theorem rule_f25451725166_39 (e : Evidence) (cs : List Claim) :
    review check_f25451725166_39 e cs = .matchesText ↔ applies check_f25451725166_39 e cs :=
  matches_iff check_f25451725166_39 e cs
example : tests check_f25451725166_39 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第二十六条（节选）　鼓励村（社区）基层党组织成员、村民（居民）委员会成员和农村能人加入基层供销合作社，通过法定程序担任基层供销合作社负责人。
政策表述与事项
-/
def check_cb02cc99a150_26 : Rule := ⟨"", [.encourage], .none, "村（社区）基层党组织成员、村民（居民）委员会成员和农村能人加入基层供销合作社，通过法定程序担任基层供销合作社负责人"⟩
theorem rule_cb02cc99a150_26 (e : Evidence) (cs : List Claim) :
    review check_cb02cc99a150_26 e cs = .matchesText ↔ applies check_cb02cc99a150_26 e cs :=
  matches_iff check_cb02cc99a150_26 e cs
example : tests check_cb02cc99a150_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第三十八条（节选）　鼓励供销合作社参与公益性农产品市场建设，承担国有控股的农产品批发市场的建设、运营和管护。
政策表述与事项
-/
def check_cb02cc99a150_38 : Rule := ⟨"", [.encourage], .none, "供销合作社参与公益性农产品市场建设，承担国有控股的农产品批发市场的建设、运营和管护"⟩
theorem rule_cb02cc99a150_38 (e : Evidence) (cs : List Claim) :
    review check_cb02cc99a150_38 e cs = .matchesText ↔ applies check_cb02cc99a150_38 e cs :=
  matches_iff check_cb02cc99a150_38 e cs
example : tests check_cb02cc99a150_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第十八条（节选）　鼓励军民两用技术交易、军民两用再研发、军民两用科技成果等平台建设，推动军民融合知识产权服务和成果转化示范基地建设。
政策表述与事项
-/
def check_f0cd6d75015f_18 : Rule := ⟨"", [.encourage], .none, "军民两用技术交易、军民两用再研发、军民两用科技成果等平台建设，推动军民融合知识产权服务和成果转化示范基地建设"⟩
theorem rule_f0cd6d75015f_18 (e : Evidence) (cs : List Claim) :
    review check_f0cd6d75015f_18 e cs = .matchesText ↔ applies check_f0cd6d75015f_18 e cs :=
  matches_iff check_f0cd6d75015f_18 e cs
example : tests check_f0cd6d75015f_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第三十四条（节选）　县级以上地方人民政府鼓励企业利用外资和国际先进的技术、设备、管理经验，实施科技成果转化。
政策表述与事项
-/
def check_f0cd6d75015f_34 : Rule := ⟨"县级以上地方人民政府", [.encourage], .none, "企业利用外资和国际先进的技术、设备、管理经验，实施科技成果转化"⟩
theorem rule_f0cd6d75015f_34 (e : Evidence) (cs : List Claim) :
    review check_f0cd6d75015f_34 e cs = .matchesText ↔ applies check_f0cd6d75015f_34 e cs :=
  matches_iff check_f0cd6d75015f_34 e cs
example : tests check_f0cd6d75015f_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第四十二条（节选）　鼓励社会力量建设符合技术交易规律的科技成果交易网络平台，提供线上与线下相结合的专业化服务。
政策表述与事项
-/
def check_f0cd6d75015f_42 : Rule := ⟨"", [.encourage], .none, "社会力量建设符合技术交易规律的科技成果交易网络平台，提供线上与线下相结合的专业化服务"⟩
theorem rule_f0cd6d75015f_42 (e : Evidence) (cs : List Claim) :
    review check_f0cd6d75015f_42 e cs = .matchesText ↔ applies check_f0cd6d75015f_42 e cs :=
  matches_iff check_f0cd6d75015f_42 e cs
example : tests check_f0cd6d75015f_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第四十三条（节选）　支持科技成果转化服务机构开展跨境、跨区域的科技成果转化服务，在不涉及国家安全、不损害国家利益的前提下开展技术合作、技术贸易，引进、消化和吸收境外先进技术。
政策表述与事项
-/
def check_f0cd6d75015f_43 : Rule := ⟨"", [.support], .none, "科技成果转化服务机构开展跨境、跨区域的科技成果转化服务，在不涉及国家安全、不损害国家利益的前提下开展技术合作、技术贸易，引进、消化和吸收境外先进技术"⟩
theorem rule_f0cd6d75015f_43 (e : Evidence) (cs : List Claim) :
    review check_f0cd6d75015f_43 e cs = .matchesText ↔ applies check_f0cd6d75015f_43 e cs :=
  matches_iff check_f0cd6d75015f_43 e cs
example : tests check_f0cd6d75015f_43 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第五十条（节选）　鼓励企业、科技成果转化服务机构、个人依法开展风险投资和融资担保业务，投资科技成果的转化。
政策表述与事项
-/
def check_f0cd6d75015f_50 : Rule := ⟨"", [.encourage], .none, "企业、科技成果转化服务机构、个人依法开展风险投资和融资担保业务，投资科技成果的转化"⟩
theorem rule_f0cd6d75015f_50 (e : Evidence) (cs : List Claim) :
    review check_f0cd6d75015f_50 e cs = .matchesText ↔ applies check_f0cd6d75015f_50 e cs :=
  matches_iff check_f0cd6d75015f_50 e cs
example : tests check_f0cd6d75015f_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第五十六条（节选）　支持企业与研究开发机构、高等院校联合建立学生实习实训和科研实践等教学科研基地，共同培养科技成果转化人才。
政策表述与事项
-/
def check_f0cd6d75015f_56 : Rule := ⟨"", [.support], .none, "企业与研究开发机构、高等院校联合建立学生实习实训和科研实践等教学科研基地，共同培养科技成果转化人才"⟩
theorem rule_f0cd6d75015f_56 (e : Evidence) (cs : List Claim) :
    review check_f0cd6d75015f_56 e cs = .matchesText ↔ applies check_f0cd6d75015f_56 e cs :=
  matches_iff check_f0cd6d75015f_56 e cs
example : tests check_f0cd6d75015f_56 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第二十三条（节选）　鼓励学校在不影响教学和安全的情况下，向社会开放体育健身设施。
政策表述与事项
-/
def check_b9927828a38e_23 : Rule := ⟨"", [.encourage], .none, "学校在不影响教学和安全的情况下，向社会开放体育健身设施"⟩
theorem rule_b9927828a38e_23 (e : Evidence) (cs : List Claim) :
    review check_b9927828a38e_23 e cs = .matchesText ↔ applies check_b9927828a38e_23 e cs :=
  matches_iff check_b9927828a38e_23 e cs
example : tests check_b9927828a38e_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第三十二条（节选）　鼓励体育民间组织、体育训练和教育机构举办体育健身俱乐部、培训班等，传授、推广、普及科学实用的体育健身技能、知识和方法。
政策表述与事项
-/
def check_b9927828a38e_32 : Rule := ⟨"", [.encourage], .none, "体育民间组织、体育训练和教育机构举办体育健身俱乐部、培训班等，传授、推广、普及科学实用的体育健身技能、知识和方法"⟩
theorem rule_b9927828a38e_32 (e : Evidence) (cs : List Claim) :
    review check_b9927828a38e_32 e cs = .matchesText ↔ applies check_b9927828a38e_32 e cs :=
  matches_iff check_b9927828a38e_32 e cs
example : tests check_b9927828a38e_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第三十三条（节选）　鼓励、支持科研机构、高等院校开展体育健身科学研究，推广体育健身新项目、新器材、新方法。
政策表述与事项
-/
def check_b9927828a38e_33 : Rule := ⟨"", [.encourage, .support], .none, "科研机构、高等院校开展体育健身科学研究，推广体育健身新项目、新器材、新方法"⟩
theorem rule_b9927828a38e_33 (e : Evidence) (cs : List Claim) :
    review check_b9927828a38e_33 e cs = .matchesText ↔ applies check_b9927828a38e_33 e cs :=
  matches_iff check_b9927828a38e_33 e cs
example : tests check_b9927828a38e_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第四十条（节选）　鼓励和支持公共图书馆加强与学校图书馆、科研机构图书馆以及其他类型图书馆的交流与合作，通过馆际互借、文献传递、联合参考咨询、开放数字资源库等方式开展联合服务。
政策表述与事项
-/
def check_34b61cae5968_40 : Rule := ⟨"", [.encourage, .support], .none, "公共图书馆加强与学校图书馆、科研机构图书馆以及其他类型图书馆的交流与合作，通过馆际互借、文献传递、联合参考咨询、开放数字资源库等方式开展联合服务"⟩
theorem rule_34b61cae5968_40 (e : Evidence) (cs : List Claim) :
    review check_34b61cae5968_40 e cs = .matchesText ↔ applies check_34b61cae5968_40 e cs :=
  matches_iff check_34b61cae5968_40 e cs
example : tests check_34b61cae5968_40 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第十一条（节选）　鼓励和支持公共文化服务与教育、科技等融合发展，实现资源共享，发挥公共文化服务的社会教育功能，提高公众思想道德修养和科学文化素质。
政策表述与事项
-/
def check_82476df2b9e5_11 : Rule := ⟨"", [.encourage, .support], .none, "公共文化服务与教育、科技等融合发展，实现资源共享，发挥公共文化服务的社会教育功能，提高公众思想道德修养和科学文化素质"⟩
theorem rule_82476df2b9e5_11 (e : Evidence) (cs : List Claim) :
    review check_82476df2b9e5_11 e cs = .matchesText ↔ applies check_82476df2b9e5_11 e cs :=
  matches_iff check_82476df2b9e5_11 e cs
example : tests check_82476df2b9e5_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第四十二条（节选）　鼓励在电视节目、影视作品中加配手语或者字幕，开办残疾人专题广播栏目；
政策表述与事项
-/
def check_82476df2b9e5_42 : Rule := ⟨"", [.encourage], .none, "在电视节目、影视作品中加配手语或者字幕，开办残疾人专题广播栏目"⟩
theorem rule_82476df2b9e5_42 (e : Evidence) (cs : List Claim) :
    review check_82476df2b9e5_42 e cs = .matchesText ↔ applies check_82476df2b9e5_42 e cs :=
  matches_iff check_82476df2b9e5_42 e cs
example : tests check_82476df2b9e5_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第四十六条（节选）　鼓励符合条件的社会文化体育组织为学校文化体育活动提供指导，普及艺术、体育运动技能等。
政策表述与资格
-/
def check_82476df2b9e5_46 : Rule := ⟨"", [.encourage], .qualification "符合条件的", "社会文化体育组织为学校文化体育活动提供指导，普及艺术、体育运动技能等"⟩
theorem rule_82476df2b9e5_46 (e : Evidence) (cs : List Claim) :
    review check_82476df2b9e5_46 e cs = .matchesText ↔ applies check_82476df2b9e5_46 e cs :=
  matches_iff check_82476df2b9e5_46 e cs
example : tests check_82476df2b9e5_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第十条（节选）　鼓励、支持和引导具有法律专业知识的人员和相应能力的行业协会等组织参与公益法律服务。
政策表述与事项
-/
def check_711c07427cd1_10 : Rule := ⟨"", [.encourage, .support, .guide], .none, "具有法律专业知识的人员和相应能力的行业协会等组织参与公益法律服务"⟩
theorem rule_711c07427cd1_10 (e : Evidence) (cs : List Claim) :
    review check_711c07427cd1_10 e cs = .matchesText ↔ applies check_711c07427cd1_10 e cs :=
  matches_iff check_711c07427cd1_10 e cs
example : tests check_711c07427cd1_10 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第十九条（节选）　鼓励和支持律师参与重大工程、重大项目，出具法律意见，为营造法治化营商环境提供法律服务。
政策表述与事项
-/
def check_711c07427cd1_19 : Rule := ⟨"", [.encourage, .support], .none, "律师参与重大工程、重大项目，出具法律意见，为营造法治化营商环境提供法律服务"⟩
theorem rule_711c07427cd1_19 (e : Evidence) (cs : List Claim) :
    review check_711c07427cd1_19 e cs = .matchesText ↔ applies check_711c07427cd1_19 e cs :=
  matches_iff check_711c07427cd1_19 e cs
example : tests check_711c07427cd1_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第二十二条（节选）　鼓励和支持仲裁机构发展线上仲裁、智慧仲裁，完善仲裁规则，优化仲裁程序和工作流程，运用现代信息技术为当事人提供优质高效的商事争议解决服务。
政策表述与事项
-/
def check_711c07427cd1_22 : Rule := ⟨"", [.encourage, .support], .none, "仲裁机构发展线上仲裁、智慧仲裁，完善仲裁规则，优化仲裁程序和工作流程，运用现代信息技术为当事人提供优质高效的商事争议解决服务"⟩
theorem rule_711c07427cd1_22 (e : Evidence) (cs : List Claim) :
    review check_711c07427cd1_22 e cs = .matchesText ↔ applies check_711c07427cd1_22 e cs :=
  matches_iff check_711c07427cd1_22 e cs
example : tests check_711c07427cd1_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第二十三条（节选）　引导律师事务所、法律援助机构、基层法律服务所和公证机构、司法鉴定机构、仲裁机构等参与纠纷化解工作，为当事人提供调解服务。
政策表述与事项
-/
def check_711c07427cd1_23 : Rule := ⟨"", [.guide], .none, "律师事务所、法律援助机构、基层法律服务所和公证机构、司法鉴定机构、仲裁机构等参与纠纷化解工作，为当事人提供调解服务"⟩
theorem rule_711c07427cd1_23 (e : Evidence) (cs : List Claim) :
    review check_711c07427cd1_23 e cs = .matchesText ↔ applies check_711c07427cd1_23 e cs :=
  matches_iff check_711c07427cd1_23 e cs
example : tests check_711c07427cd1_23 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第二十六条（节选）　鼓励和支持法律服务机构、法律服务人员参与涉外公共法律服务，积极培育各类国际性商事仲裁、调解、认证、鉴定权威机构，推动打造区域国际仲裁中心，为境内外各类主体提供涉外公共法律服务。
政策表述与事项
-/
def check_711c07427cd1_26 : Rule := ⟨"", [.encourage, .support], .none, "法律服务机构、法律服务人员参与涉外公共法律服务，积极培育各类国际性商事仲裁、调解、认证、鉴定权威机构，推动打造区域国际仲裁中心，为境内外各类主体提供涉外公共法律服务"⟩
theorem rule_711c07427cd1_26 (e : Evidence) (cs : List Claim) :
    review check_711c07427cd1_26 e cs = .matchesText ↔ applies check_711c07427cd1_26 e cs :=
  matches_iff check_711c07427cd1_26 e cs
example : tests check_711c07427cd1_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第四十四条（节选）　鼓励和支持社会力量通过捐助设施设备、资助项目、赞助活动，提供智力成果、产品或者服务等方式参与公共法律服务。
政策表述与事项
-/
def check_711c07427cd1_44 : Rule := ⟨"", [.encourage, .support], .none, "社会力量通过捐助设施设备、资助项目、赞助活动，提供智力成果、产品或者服务等方式参与公共法律服务"⟩
theorem rule_711c07427cd1_44 (e : Evidence) (cs : List Claim) :
    review check_711c07427cd1_44 e cs = .matchesText ↔ applies check_711c07427cd1_44 e cs :=
  matches_iff check_711c07427cd1_44 e cs
example : tests check_711c07427cd1_44 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第四十六条（节选）　鼓励和支持学校、图书馆、公园、景区景点、酒店宾馆、商场超市、交通场站等提供场地设施，为基本公共法律服务提供便利。
政策表述与事项
-/
def check_711c07427cd1_46 : Rule := ⟨"", [.encourage, .support], .none, "学校、图书馆、公园、景区景点、酒店宾馆、商场超市、交通场站等提供场地设施，为基本公共法律服务提供便利"⟩
theorem rule_711c07427cd1_46 (e : Evidence) (cs : List Claim) :
    review check_711c07427cd1_46 e cs = .matchesText ↔ applies check_711c07427cd1_46 e cs :=
  matches_iff check_711c07427cd1_46 e cs
example : tests check_711c07427cd1_46 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第四十九条（节选）　鼓励和支持法律服务人员、法学教育和研究人员、高等院校和科研机构法学专业学生、退休法律工作人员、取得法律职业资格等具有相应服务能力的人员，依法参与公共法律服务志愿服务。
政策表述与事项
-/
def check_711c07427cd1_49 : Rule := ⟨"", [.encourage, .support], .none, "法律服务人员、法学教育和研究人员、高等院校和科研机构法学专业学生、退休法律工作人员、取得法律职业资格等具有相应服务能力的人员，依法参与公共法律服务志愿服务"⟩
theorem rule_711c07427cd1_49 (e : Evidence) (cs : List Claim) :
    review check_711c07427cd1_49 e cs = .matchesText ↔ applies check_711c07427cd1_49 e cs :=
  matches_iff check_711c07427cd1_49 e cs
example : tests check_711c07427cd1_49 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文节选
第七条（节选）　鼓励本省行政区域内国家机关工作人员、大专院校在校学生率先献血，为树立社会新风尚作表率。
政策表述与事项
-/
def check_ca6aba71fa52_7 : Rule := ⟨"", [.encourage], .none, "本省行政区域内国家机关工作人员、大专院校在校学生率先献血，为树立社会新风尚作表率"⟩
theorem rule_ca6aba71fa52_7 (e : Evidence) (cs : List Claim) :
    review check_ca6aba71fa52_7 e cs = .matchesText ↔ applies check_ca6aba71fa52_7 e cs :=
  matches_iff check_ca6aba71fa52_7 e cs
example : tests check_ca6aba71fa52_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第二十一条（节选）　支持开展居家适老化改造，县级以上地方人民政府按照有关规定对进行居家适老化改造的老年人家庭给予适当补贴。
政策表述与事项
-/
def check_45cf83735c66_21 : Rule := ⟨"", [.support], .none, "开展居家适老化改造，县级以上地方人民政府按照有关规定对进行居家适老化改造的老年人家庭给予适当补贴"⟩
theorem rule_45cf83735c66_21 (e : Evidence) (cs : List Claim) :
    review check_45cf83735c66_21 e cs = .matchesText ↔ applies check_45cf83735c66_21 e cs :=
  matches_iff check_45cf83735c66_21 e cs
example : tests check_45cf83735c66_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第四十三条（节选）　支持普通本科高校、职业院校（含技工院校）和职业培训机构开设养老服务相关专业或者课程，通过多种方式培养养老服务专业人才。
政策表述与事项
-/
def check_45cf83735c66_43 : Rule := ⟨"", [.support], .none, "普通本科高校、职业院校（含技工院校）和职业培训机构开设养老服务相关专业或者课程，通过多种方式培养养老服务专业人才"⟩
theorem rule_45cf83735c66_43 (e : Evidence) (cs : List Claim) :
    review check_45cf83735c66_43 e cs = .matchesText ↔ applies check_45cf83735c66_43 e cs :=
  matches_iff check_45cf83735c66_43 e cs
example : tests check_45cf83735c66_43 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第五十五条（节选）　支持依托气候、山水、森林、温泉、中医药等资源，开发阳光康养、森林康养、生态疗养、旅居养老等特色康养项目，满足老年人多样化的养老服务需求。
政策表述与事项
-/
def check_45cf83735c66_55 : Rule := ⟨"", [.support], .none, "依托气候、山水、森林、温泉、中医药等资源，开发阳光康养、森林康养、生态疗养、旅居养老等特色康养项目，满足老年人多样化的养老服务需求"⟩
theorem rule_45cf83735c66_55 (e : Evidence) (cs : List Claim) :
    review check_45cf83735c66_55 e cs = .matchesText ↔ applies check_45cf83735c66_55 e cs :=
  matches_iff check_45cf83735c66_55 e cs
example : tests check_45cf83735c66_55 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第五十七条（节选）　支持老年产品用品开发创新，重点推动人形机器人、脑机接口、人工智能等技术产品研发应用，促进机器人技术、医疗康复、智能家居等跨产业协同与技术融合。
政策表述与事项
-/
def check_45cf83735c66_57 : Rule := ⟨"", [.support], .none, "老年产品用品开发创新，重点推动人形机器人、脑机接口、人工智能等技术产品研发应用，促进机器人技术、医疗康复、智能家居等跨产业协同与技术融合"⟩
theorem rule_45cf83735c66_57 (e : Evidence) (cs : List Claim) :
    review check_45cf83735c66_57 e cs = .matchesText ↔ applies check_45cf83735c66_57 e cs :=
  matches_iff check_45cf83735c66_57 e cs
example : tests check_45cf83735c66_57 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第十二条（节选）　鼓励农业机械生产者进行技术升级、设备改造和自主创新，推进企业智能化改造、数字化转型，开发节能、绿色、高效、安全和适应现代农业发展的农业机械新技术、新材料、新工艺、新产品。
政策表述与事项
-/
def check_bd4995be051a_12 : Rule := ⟨"", [.encourage], .none, "农业机械生产者进行技术升级、设备改造和自主创新，推进企业智能化改造、数字化转型，开发节能、绿色、高效、安全和适应现代农业发展的农业机械新技术、新材料、新工艺、新产品"⟩
theorem rule_bd4995be051a_12 (e : Evidence) (cs : List Claim) :
    review check_bd4995be051a_12 e cs = .matchesText ↔ applies check_bd4995be051a_12 e cs :=
  matches_iff check_bd4995be051a_12 e cs
example : tests check_bd4995be051a_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第六条（节选）　鼓励将村道的保护纳入村规民约，增强村民爱路、养路、护路意识，构建共享共治的群众参与体系。
政策表述与事项
-/
def check_a98e25c936a4_6 : Rule := ⟨"", [.encourage], .none, "将村道的保护纳入村规民约，增强村民爱路、养路、护路意识，构建共享共治的群众参与体系"⟩
theorem rule_a98e25c936a4_6 (e : Evidence) (cs : List Claim) :
    review check_a98e25c936a4_6 e cs = .matchesText ↔ applies check_a98e25c936a4_6 e cs :=
  matches_iff check_a98e25c936a4_6 e cs
example : tests check_a98e25c936a4_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第三十九条（节选）　鼓励县（市、区）人民政府开展农村公路确权工作，明确农村公路资产权属，推进农村公路资产化管理，盘活利用农村公路资产。
政策表述与事项
-/
def check_a98e25c936a4_39 : Rule := ⟨"", [.encourage], .none, "县（市、区）人民政府开展农村公路确权工作，明确农村公路资产权属，推进农村公路资产化管理，盘活利用农村公路资产"⟩
theorem rule_a98e25c936a4_39 (e : Evidence) (cs : List Claim) :
    review check_a98e25c936a4_39 e cs = .matchesText ↔ applies check_a98e25c936a4_39 e cs :=
  matches_iff check_a98e25c936a4_39 e cs
example : tests check_a98e25c936a4_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第五十九条（节选）　鼓励将农村公路与沿线产业、园区、乡村旅游等经营性项目一体化开发，运营收益按照一定比例用于农村公路。
政策表述与事项
-/
def check_a98e25c936a4_59 : Rule := ⟨"", [.encourage], .none, "将农村公路与沿线产业、园区、乡村旅游等经营性项目一体化开发，运营收益按照一定比例用于农村公路"⟩
theorem rule_a98e25c936a4_59 (e : Evidence) (cs : List Claim) :
    review check_a98e25c936a4_59 e cs = .matchesText ↔ applies check_a98e25c936a4_59 e cs :=
  matches_iff check_a98e25c936a4_59 e cs
example : tests check_a98e25c936a4_59 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第十三条（节选）　鼓励和引导社会力量依法举办医疗机构。
政策表述与事项
-/
def check_c250768a7f1e_13 : Rule := ⟨"", [.encourage, .guide], .none, "社会力量依法举办医疗机构"⟩
theorem rule_c250768a7f1e_13 (e : Evidence) (cs : List Claim) :
    review check_c250768a7f1e_13 e cs = .matchesText ↔ applies check_c250768a7f1e_13 e cs :=
  matches_iff check_c250768a7f1e_13 e cs
example : tests check_c250768a7f1e_13 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第四十七条（节选）　鼓励医疗机构应用互联网等信息技术拓展医疗服务空间和内容，构建线上线下一体化医疗服务模式。
政策表述与事项
-/
def check_c250768a7f1e_47 : Rule := ⟨"", [.encourage], .none, "医疗机构应用互联网等信息技术拓展医疗服务空间和内容，构建线上线下一体化医疗服务模式"⟩
theorem rule_c250768a7f1e_47 (e : Evidence) (cs : List Claim) :
    review check_c250768a7f1e_47 e cs = .matchesText ↔ applies check_c250768a7f1e_47 e cs :=
  matches_iff check_c250768a7f1e_47 e cs
example : tests check_c250768a7f1e_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第四十八条（节选）　鼓励医疗机构之间通过签订协议等方式，充分运用通讯、计算机及网络技术等信息化技术，开展远程多学科联合诊疗、会诊、诊断等医疗活动，按照规范为患者提供远程医疗服务。
政策表述与事项
-/
def check_c250768a7f1e_48 : Rule := ⟨"", [.encourage], .none, "医疗机构之间通过签订协议等方式，充分运用通讯、计算机及网络技术等信息化技术，开展远程多学科联合诊疗、会诊、诊断等医疗活动，按照规范为患者提供远程医疗服务"⟩
theorem rule_c250768a7f1e_48 (e : Evidence) (cs : List Claim) :
    review check_c250768a7f1e_48 e cs = .matchesText ↔ applies check_c250768a7f1e_48 e cs :=
  matches_iff check_c250768a7f1e_48 e cs
example : tests check_c250768a7f1e_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第五条（节选）　鼓励华侨发挥融通中外、联系广泛的优势，参与和服务本省经济社会建设，在对外开放、合作交流和民间友好往来中发挥桥梁和纽带作用。
政策表述与事项
-/
def check_3b792411e3e0_5 : Rule := ⟨"", [.encourage], .none, "华侨发挥融通中外、联系广泛的优势，参与和服务本省经济社会建设，在对外开放、合作交流和民间友好往来中发挥桥梁和纽带作用"⟩
theorem rule_3b792411e3e0_5 (e : Evidence) (cs : List Claim) :
    review check_3b792411e3e0_5 e cs = .matchesText ↔ applies check_3b792411e3e0_5 e cs :=
  matches_iff check_3b792411e3e0_5 e cs
example : tests check_3b792411e3e0_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第三十五条（节选）　鼓励结合古镇古村落、古民居保护，挖掘提炼古树名木自然生态和历史人文价值，建设古树名木公园和保护小区，开展自然、历史教育体验活动。
政策表述与事项
-/
def check_b4d576b45b1a_35 : Rule := ⟨"", [.encourage], .none, "结合古镇古村落、古民居保护，挖掘提炼古树名木自然生态和历史人文价值，建设古树名木公园和保护小区，开展自然、历史教育体验活动"⟩
theorem rule_b4d576b45b1a_35 (e : Evidence) (cs : List Claim) :
    review check_b4d576b45b1a_35 e cs = .matchesText ↔ applies check_b4d576b45b1a_35 e cs :=
  matches_iff check_b4d576b45b1a_35 e cs
example : tests check_b4d576b45b1a_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文节选
第二十三条（节选）　支持古籍收藏单位、高等学校、科研院所、出版机构等专业力量，开展古籍整理、翻译、研究、出版。
政策表述与事项
-/
def check_6e8a1f28d88d_23 : Rule := ⟨"", [.support], .none, "古籍收藏单位、高等学校、科研院所、出版机构等专业力量，开展古籍整理、翻译、研究、出版"⟩
theorem rule_6e8a1f28d88d_23 (e : Evidence) (cs : List Claim) :
    review check_6e8a1f28d88d_23 e cs = .matchesText ↔ applies check_6e8a1f28d88d_23 e cs :=
  matches_iff check_6e8a1f28d88d_23 e cs
example : tests check_6e8a1f28d88d_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文节选
第二十四条（节选）　鼓励古籍收藏单位挖掘古籍内涵，通过合作、授权、独立开发等方式开发文化创意产品，打造特色文创品牌。
政策表述与事项
-/
def check_6e8a1f28d88d_24 : Rule := ⟨"", [.encourage], .none, "古籍收藏单位挖掘古籍内涵，通过合作、授权、独立开发等方式开发文化创意产品，打造特色文创品牌"⟩
theorem rule_6e8a1f28d88d_24 (e : Evidence) (cs : List Claim) :
    review check_6e8a1f28d88d_24 e cs = .matchesText ↔ applies check_6e8a1f28d88d_24 e cs :=
  matches_iff check_6e8a1f28d88d_24 e cs
example : tests check_6e8a1f28d88d_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文节选
第二十五条（节选）　鼓励有条件的高等学校、中等职业学校等建立健全古籍相关学科专业体系，推动古籍相关学科专业与材料科学、信息技术、人工智能等领域学科专业融合发展。
政策表述与资格
-/
def check_6e8a1f28d88d_25 : Rule := ⟨"", [.encourage], .qualification "有条件的", "高等学校、中等职业学校等建立健全古籍相关学科专业体系，推动古籍相关学科专业与材料科学、信息技术、人工智能等领域学科专业融合发展"⟩
theorem rule_6e8a1f28d88d_25 (e : Evidence) (cs : List Claim) :
    review check_6e8a1f28d88d_25 e cs = .matchesText ↔ applies check_6e8a1f28d88d_25 e cs :=
  matches_iff check_6e8a1f28d88d_25 e cs
example : tests check_6e8a1f28d88d_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第八十四条（节选）　鼓励在保护文化遗产和红色资源的前提下，利用嘉陵江流域特有文化和旅游资源，发展文化和旅游产业。
政策表述与事项
-/
def check_2776517efd7d_84 : Rule := ⟨"", [.encourage], .none, "在保护文化遗产和红色资源的前提下，利用嘉陵江流域特有文化和旅游资源，发展文化和旅游产业"⟩
theorem rule_2776517efd7d_84 (e : Evidence) (cs : List Claim) :
    review check_2776517efd7d_84 e cs = .matchesText ↔ applies check_2776517efd7d_84 e cs :=
  matches_iff check_2776517efd7d_84 e cs
example : tests check_2776517efd7d_84 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第十条（节选）　支持企业事业单位和其他生产经营者执行严于国家和省规定的技术标准，根据国家发布的固体废物综合利用标准，主动实施清洁生产、技术改造、设备更新、能源替代等固体废物污染防治措施。
政策表述与事项
-/
def check_4c3f3d7c25e8_10 : Rule := ⟨"", [.support], .none, "企业事业单位和其他生产经营者执行严于国家和省规定的技术标准，根据国家发布的固体废物综合利用标准，主动实施清洁生产、技术改造、设备更新、能源替代等固体废物污染防治措施"⟩
theorem rule_4c3f3d7c25e8_10 (e : Evidence) (cs : List Claim) :
    review check_4c3f3d7c25e8_10 e cs = .matchesText ↔ applies check_4c3f3d7c25e8_10 e cs :=
  matches_iff check_4c3f3d7c25e8_10 e cs
example : tests check_4c3f3d7c25e8_10 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第十四条（节选）　鼓励设区的市、自治州之间跨行政区域统筹固体废物处置设施建设，促进处置设施共建共享。
政策表述与事项
-/
def check_4c3f3d7c25e8_14 : Rule := ⟨"", [.encourage], .none, "设区的市、自治州之间跨行政区域统筹固体废物处置设施建设，促进处置设施共建共享"⟩
theorem rule_4c3f3d7c25e8_14 (e : Evidence) (cs : List Claim) :
    review check_4c3f3d7c25e8_14 e cs = .matchesText ↔ applies check_4c3f3d7c25e8_14 e cs :=
  matches_iff check_4c3f3d7c25e8_14 e cs
example : tests check_4c3f3d7c25e8_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第三十九条（节选）　鼓励在地质灾害治理过程中采用先进技术、设备、材料和管理措施等方式，实施绿色设计、绿色施工，减少对生态环境的影响。
政策表述与事项
-/
def check_8e7ec063d542_39 : Rule := ⟨"", [.encourage], .none, "在地质灾害治理过程中采用先进技术、设备、材料和管理措施等方式，实施绿色设计、绿色施工，减少对生态环境的影响"⟩
theorem rule_8e7ec063d542_39 (e : Evidence) (cs : List Claim) :
    review check_8e7ec063d542_39 e cs = .matchesText ↔ applies check_8e7ec063d542_39 e cs :=
  matches_iff check_8e7ec063d542_39 e cs
example : tests check_8e7ec063d542_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第十三条（节选）　鼓励开展城乡环境综合治理科学技术研究，推广、应用先进技术，提高城乡环境综合治理水平。
政策表述与事项
-/
def check_3b3cf57934b0_13 : Rule := ⟨"", [.encourage], .none, "开展城乡环境综合治理科学技术研究，推广、应用先进技术，提高城乡环境综合治理水平"⟩
theorem rule_3b3cf57934b0_13 (e : Evidence) (cs : List Claim) :
    review check_3b3cf57934b0_13 e cs = .matchesText ↔ applies check_3b3cf57934b0_13 e cs :=
  matches_iff check_3b3cf57934b0_13 e cs
example : tests check_3b3cf57934b0_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第九条（节选）　鼓励基层法律服务所和基层法律服务工作者参与村（社区）法律顾问、法治宣传、公益性法律服务、基层法治建设和平安建设等工作，推进基层社会治理现代化和乡村振兴战略实施。
政策表述与事项
-/
def check_fa60f12b1b44_9 : Rule := ⟨"", [.encourage], .none, "基层法律服务所和基层法律服务工作者参与村（社区）法律顾问、法治宣传、公益性法律服务、基层法治建设和平安建设等工作，推进基层社会治理现代化和乡村振兴战略实施"⟩
theorem rule_fa60f12b1b44_9 (e : Evidence) (cs : List Claim) :
    review check_fa60f12b1b44_9 e cs = .matchesText ↔ applies check_fa60f12b1b44_9 e cs :=
  matches_iff check_fa60f12b1b44_9 e cs
example : tests check_fa60f12b1b44_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第三十七条（节选）　鼓励农村集体经济组织和个人通过流转经营权等方式，对移民远迁后，在建设征地红线外且在原农村集体经济组织范围内，属于移民个人承包的耕地、园地、林地、草地等土地资源进行妥善处置。
政策表述与事项
-/
def check_eec87d4dc73c_37 : Rule := ⟨"", [.encourage], .none, "农村集体经济组织和个人通过流转经营权等方式，对移民远迁后，在建设征地红线外且在原农村集体经济组织范围内，属于移民个人承包的耕地、园地、林地、草地等土地资源进行妥善处置"⟩
theorem rule_eec87d4dc73c_37 (e : Evidence) (cs : List Claim) :
    review check_eec87d4dc73c_37 e cs = .matchesText ↔ applies check_eec87d4dc73c_37 e cs :=
  matches_iff check_eec87d4dc73c_37 e cs
example : tests check_eec87d4dc73c_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b4f02412e48
原文节选
第十一条（节选）　鼓励和支持高等院校、科研院所、农业技术推广机构、产业化龙头企业、社会组织等开展科技指导与服务，帮助家庭农场经营者提高生产经营能力。
政策表述与事项
-/
def check_bbe9936eb733_11 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、科研院所、农业技术推广机构、产业化龙头企业、社会组织等开展科技指导与服务，帮助家庭农场经营者提高生产经营能力"⟩
theorem rule_bbe9936eb733_11 (e : Evidence) (cs : List Claim) :
    review check_bbe9936eb733_11 e cs = .matchesText ↔ applies check_bbe9936eb733_11 e cs :=
  matches_iff check_bbe9936eb733_11 e cs
example : tests check_bbe9936eb733_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b4f02412e48
原文节选
第二十四条（节选）　鼓励家庭农场经营者领办或者创办农民专业合作社，带动其他农户共同发展。
政策表述与事项
-/
def check_bbe9936eb733_24 : Rule := ⟨"", [.encourage], .none, "家庭农场经营者领办或者创办农民专业合作社，带动其他农户共同发展"⟩
theorem rule_bbe9936eb733_24 (e : Evidence) (cs : List Claim) :
    review check_bbe9936eb733_24 e cs = .matchesText ↔ applies check_bbe9936eb733_24 e cs :=
  matches_iff check_bbe9936eb733_24 e cs
example : tests check_bbe9936eb733_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第四条（节选）　鼓励和支持社会组织、企业、公益机构等多元主体参与家庭教育服务，形成全社会共同关注、共同促进家庭教育发展的良好格局。
政策表述与事项
-/
def check_d190300b76ac_4 : Rule := ⟨"", [.encourage, .support], .none, "社会组织、企业、公益机构等多元主体参与家庭教育服务，形成全社会共同关注、共同促进家庭教育发展的良好格局"⟩
theorem rule_d190300b76ac_4 (e : Evidence) (cs : List Claim) :
    review check_d190300b76ac_4 e cs = .matchesText ↔ applies check_d190300b76ac_4 e cs :=
  matches_iff check_d190300b76ac_4 e cs
example : tests check_d190300b76ac_4 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第二十五条（节选）　鼓励国家机关、社会组织、企事业单位人员、社会爱心人士结对帮扶留守未成年人和困境未成年人，有针对性地开展家庭教育帮扶关爱服务。
政策表述与事项
-/
def check_d190300b76ac_25 : Rule := ⟨"", [.encourage], .none, "国家机关、社会组织、企事业单位人员、社会爱心人士结对帮扶留守未成年人和困境未成年人，有针对性地开展家庭教育帮扶关爱服务"⟩
theorem rule_d190300b76ac_25 (e : Evidence) (cs : List Claim) :
    review check_d190300b76ac_25 e cs = .matchesText ↔ applies check_d190300b76ac_25 e cs :=
  matches_iff check_d190300b76ac_25 e cs
example : tests check_d190300b76ac_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第四条（节选）　倡导劳动者树立正确的就业创业观念，提高就业创业能力。
政策表述与事项
-/
def check_d6911ad3f3a7_4 : Rule := ⟨"", [.advocate], .none, "劳动者树立正确的就业创业观念，提高就业创业能力"⟩
theorem rule_d6911ad3f3a7_4 (e : Evidence) (cs : List Claim) :
    review check_d6911ad3f3a7_4 e cs = .matchesText ↔ applies check_d6911ad3f3a7_4 e cs :=
  matches_iff check_d6911ad3f3a7_4 e cs
example : tests check_d6911ad3f3a7_4 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第七条（节选）　鼓励、引导社会资本参与川剧保护传承工作。
政策表述与事项
-/
def check_4f733ee067d6_7 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本参与川剧保护传承工作"⟩
theorem rule_4f733ee067d6_7 (e : Evidence) (cs : List Claim) :
    review check_4f733ee067d6_7 e cs = .matchesText ↔ applies check_4f733ee067d6_7 e cs :=
  matches_iff check_4f733ee067d6_7 e cs
example : tests check_4f733ee067d6_7 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第十三条（节选）　鼓励和支持公民、法人和其他组织依法设立川剧艺术表演团体，成立川剧社会组织，建设川剧演出、展示、传习场所，开展川剧演出展示、研究交流、传承普及等活动。
政策表述与事项
-/
def check_4f733ee067d6_13 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织依法设立川剧艺术表演团体，成立川剧社会组织，建设川剧演出、展示、传习场所，开展川剧演出展示、研究交流、传承普及等活动"⟩
theorem rule_4f733ee067d6_13 (e : Evidence) (cs : List Claim) :
    review check_4f733ee067d6_13 e cs = .matchesText ↔ applies check_4f733ee067d6_13 e cs :=
  matches_iff check_4f733ee067d6_13 e cs
example : tests check_4f733ee067d6_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第三十一条（节选）　支持川渝两地在剧目传承、创作、演出等方面开展深度合作，共建常备剧目、曲目、演出资源库，建立川渝川剧艺术表演团体联盟，联合创作川剧艺术精品，共同推出体现巴蜀文化内涵的川剧演出。
政策表述与事项
-/
def check_4f733ee067d6_31 : Rule := ⟨"", [.support], .none, "川渝两地在剧目传承、创作、演出等方面开展深度合作，共建常备剧目、曲目、演出资源库，建立川渝川剧艺术表演团体联盟，联合创作川剧艺术精品，共同推出体现巴蜀文化内涵的川剧演出"⟩
theorem rule_4f733ee067d6_31 (e : Evidence) (cs : List Claim) :
    review check_4f733ee067d6_31 e cs = .matchesText ↔ applies check_4f733ee067d6_31 e cs :=
  matches_iff check_4f733ee067d6_31 e cs
example : tests check_4f733ee067d6_31 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第八条（节选）　支持建设工程勘察、设计单位创新发展工程建设新模式，推动科技创新与产业创新深度融合，实现特色化、集成化发展。
政策表述与事项
-/
def check_0173abf23bc5_8 : Rule := ⟨"", [.support], .none, "建设工程勘察、设计单位创新发展工程建设新模式，推动科技创新与产业创新深度融合，实现特色化、集成化发展"⟩
theorem rule_0173abf23bc5_8 (e : Evidence) (cs : List Claim) :
    review check_0173abf23bc5_8 e cs = .matchesText ↔ applies check_0173abf23bc5_8 e cs :=
  matches_iff check_0173abf23bc5_8 e cs
example : tests check_0173abf23bc5_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9b90b3c502b
原文节选
第九条（节选）　鼓励以国家级开发区和发展水平高的省级开发区为主体，对区位相邻、产业相近的开发区进行优化整合。
政策表述与事项
-/
def check_5a1f24bec953_9 : Rule := ⟨"", [.encourage], .none, "以国家级开发区和发展水平高的省级开发区为主体，对区位相邻、产业相近的开发区进行优化整合"⟩
theorem rule_5a1f24bec953_9 (e : Evidence) (cs : List Claim) :
    review check_5a1f24bec953_9 e cs = .matchesText ↔ applies check_5a1f24bec953_9 e cs :=
  matches_iff check_5a1f24bec953_9 e cs
example : tests check_5a1f24bec953_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9b90b3c502b
原文节选
第十九条（节选）　支持开发区构建多元化、专业化的创业服务体系，孵化和培育科技型创业团队与初创企业，为科技人员创新创业营造良好环境。
政策表述与事项
-/
def check_5a1f24bec953_19 : Rule := ⟨"", [.support], .none, "开发区构建多元化、专业化的创业服务体系，孵化和培育科技型创业团队与初创企业，为科技人员创新创业营造良好环境"⟩
theorem rule_5a1f24bec953_19 (e : Evidence) (cs : List Claim) :
    review check_5a1f24bec953_19 e cs = .matchesText ↔ applies check_5a1f24bec953_19 e cs :=
  matches_iff check_5a1f24bec953_19 e cs
example : tests check_5a1f24bec953_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9b90b3c502b
原文节选
第三十条（节选）　鼓励社会资本在现有的开发区中投资建设、运营特色产业园，依法探索合作办园区的发展模式。
政策表述与事项
-/
def check_5a1f24bec953_30 : Rule := ⟨"", [.encourage], .none, "社会资本在现有的开发区中投资建设、运营特色产业园，依法探索合作办园区的发展模式"⟩
theorem rule_5a1f24bec953_30 (e : Evidence) (cs : List Claim) :
    review check_5a1f24bec953_30 e cs = .matchesText ↔ applies check_5a1f24bec953_30 e cs :=
  matches_iff check_5a1f24bec953_30 e cs
example : tests check_5a1f24bec953_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第十六条（节选）　鼓励志愿者在志愿者组织登记注册，从事有组织的志愿服务活动。
政策表述与事项
-/
def check_1daca8618902_16 : Rule := ⟨"", [.encourage], .none, "志愿者在志愿者组织登记注册，从事有组织的志愿服务活动"⟩
theorem rule_1daca8618902_16 (e : Evidence) (cs : List Claim) :
    review check_1daca8618902_16 e cs = .matchesText ↔ applies check_1daca8618902_16 e cs :=
  matches_iff check_1daca8618902_16 e cs
example : tests check_1daca8618902_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281665c95722
原文节选
第四条（节选）　鼓励兴办技术交易中介服务机构和行业自律组织，扶持技术交易，促进技术市场健康发展。
政策表述与事项
-/
def check_fa9f1e9728de_4 : Rule := ⟨"", [.encourage], .none, "兴办技术交易中介服务机构和行业自律组织，扶持技术交易，促进技术市场健康发展"⟩
theorem rule_fa9f1e9728de_4 (e : Evidence) (cs : List Claim) :
    review check_fa9f1e9728de_4 e cs = .matchesText ↔ applies check_fa9f1e9728de_4 e cs :=
  matches_iff check_fa9f1e9728de_4 e cs
example : tests check_fa9f1e9728de_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第二十二条（节选）　鼓励有条件的机关、企业事业单位在法定节假日等旅游高峰期，开放停车场所、厕所，为旅游者提供服务。
政策表述与资格
-/
def check_c49cfdfca5ba_22 : Rule := ⟨"", [.encourage], .qualification "有条件的", "机关、企业事业单位在法定节假日等旅游高峰期，开放停车场所、厕所，为旅游者提供服务"⟩
theorem rule_c49cfdfca5ba_22 (e : Evidence) (cs : List Claim) :
    review check_c49cfdfca5ba_22 e cs = .matchesText ↔ applies check_c49cfdfca5ba_22 e cs :=
  matches_iff check_c49cfdfca5ba_22 e cs
example : tests check_c49cfdfca5ba_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第三十二条（节选）　鼓励建立当地居民合理分享旅游经营收益机制，促进当地居民依法有序参与旅游的资源开发、商品产销、经营活动等。
政策表述与事项
-/
def check_c49cfdfca5ba_32 : Rule := ⟨"", [.encourage], .none, "建立当地居民合理分享旅游经营收益机制，促进当地居民依法有序参与旅游的资源开发、商品产销、经营活动等"⟩
theorem rule_c49cfdfca5ba_32 (e : Evidence) (cs : List Claim) :
    review check_c49cfdfca5ba_32 e cs = .matchesText ↔ applies check_c49cfdfca5ba_32 e cs :=
  matches_iff check_c49cfdfca5ba_32 e cs
example : tests check_c49cfdfca5ba_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第三十六条（节选）　鼓励旅游经营者开展跨区域合作协作，丰富旅游产品，建设风景廊道，推出旅游精品线路。
政策表述与事项
-/
def check_c49cfdfca5ba_36 : Rule := ⟨"", [.encourage], .none, "旅游经营者开展跨区域合作协作，丰富旅游产品，建设风景廊道，推出旅游精品线路"⟩
theorem rule_c49cfdfca5ba_36 (e : Evidence) (cs : List Claim) :
    review check_c49cfdfca5ba_36 e cs = .matchesText ↔ applies check_c49cfdfca5ba_36 e cs :=
  matches_iff check_c49cfdfca5ba_36 e cs
example : tests check_c49cfdfca5ba_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第四十五条（节选）　鼓励旅游经营者通过在线旅游平台，为旅游者提供交通、住宿、餐饮、游览、娱乐等旅游服务。
政策表述与事项
-/
def check_c49cfdfca5ba_45 : Rule := ⟨"", [.encourage], .none, "旅游经营者通过在线旅游平台，为旅游者提供交通、住宿、餐饮、游览、娱乐等旅游服务"⟩
theorem rule_c49cfdfca5ba_45 (e : Evidence) (cs : List Claim) :
    review check_c49cfdfca5ba_45 e cs = .matchesText ↔ applies check_c49cfdfca5ba_45 e cs :=
  matches_iff check_c49cfdfca5ba_45 e cs
example : tests check_c49cfdfca5ba_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第五十五条（节选）　鼓励旅游经营者依托本地特色文化、旅游资源，发展创意设计、影视制作、演艺娱乐、动漫游戏、网络视听、数字艺术和文化会展等文化创意产业。
政策表述与事项
-/
def check_c49cfdfca5ba_55 : Rule := ⟨"", [.encourage], .none, "旅游经营者依托本地特色文化、旅游资源，发展创意设计、影视制作、演艺娱乐、动漫游戏、网络视听、数字艺术和文化会展等文化创意产业"⟩
theorem rule_c49cfdfca5ba_55 (e : Evidence) (cs : List Claim) :
    review check_c49cfdfca5ba_55 e cs = .matchesText ↔ applies check_c49cfdfca5ba_55 e cs :=
  matches_iff check_c49cfdfca5ba_55 e cs
example : tests check_c49cfdfca5ba_55 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第四十四条（节选）　本省鼓励、支持和引导人民团体、企业事业单位、社会组织以及其他组织和个人，开展有利于未成年人健康成长的社会活动和服务。
政策表述与事项
-/
def check_fc14fff78fca_44 : Rule := ⟨"本省", [.encourage, .support, .guide], .none, "人民团体、企业事业单位、社会组织以及其他组织和个人，开展有利于未成年人健康成长的社会活动和服务"⟩
theorem rule_fc14fff78fca_44 (e : Evidence) (cs : List Claim) :
    review check_fc14fff78fca_44 e cs = .matchesText ↔ applies check_fc14fff78fca_44 e cs :=
  matches_iff check_fc14fff78fca_44 e cs
example : tests check_fc14fff78fca_44 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第四十七条（节选）　鼓励公共文化服务场所根据自身实际，开设未成年人专场，为未成年人主题教育、社会实践、体育锻炼等提供有针对性的服务。
政策表述与事项
-/
def check_fc14fff78fca_47 : Rule := ⟨"", [.encourage], .none, "公共文化服务场所根据自身实际，开设未成年人专场，为未成年人主题教育、社会实践、体育锻炼等提供有针对性的服务"⟩
theorem rule_fc14fff78fca_47 (e : Evidence) (cs : List Claim) :
    review check_fc14fff78fca_47 e cs = .matchesText ↔ applies check_fc14fff78fca_47 e cs :=
  matches_iff check_fc14fff78fca_47 e cs
example : tests check_fc14fff78fca_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第四十八条（节选）　本省鼓励创作、出版、发行、展出、演出、播放适合未成年人特点，有利于未成年人身心健康的图书、报刊、影视节目、文艺节目、音像制品、电子出版物和其他精神文化产品。
政策表述与事项
-/
def check_fc14fff78fca_48 : Rule := ⟨"本省", [.encourage], .none, "创作、出版、发行、展出、演出、播放适合未成年人特点，有利于未成年人身心健康的图书、报刊、影视节目、文艺节目、音像制品、电子出版物和其他精神文化产品"⟩
theorem rule_fc14fff78fca_48 (e : Evidence) (cs : List Claim) :
    review check_fc14fff78fca_48 e cs = .matchesText ↔ applies check_fc14fff78fca_48 e cs :=
  matches_iff check_fc14fff78fca_48 e cs
example : tests check_fc14fff78fca_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第七十七条（节选）　鼓励食品生产企业制定严于食品安全国家标准或者地方标准的未成年人食品安全企业标准，在本企业适用，并报省人民政府卫生健康部门备案。
政策表述与事项
-/
def check_fc14fff78fca_77 : Rule := ⟨"", [.encourage], .none, "食品生产企业制定严于食品安全国家标准或者地方标准的未成年人食品安全企业标准，在本企业适用，并报省人民政府卫生健康部门备案"⟩
theorem rule_fc14fff78fca_77 (e : Evidence) (cs : List Claim) :
    review check_fc14fff78fca_77 e cs = .matchesText ↔ applies check_fc14fff78fca_77 e cs :=
  matches_iff check_fc14fff78fca_77 e cs
example : tests check_fc14fff78fca_77 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第九十九条（节选）　鼓励有条件的未成年人救助保护机构、儿童福利机构、残疾儿童康复机构拓展社会服务功能，开展留守未成年人、困境未成年人、散居孤儿、残疾未成年人、孤独症未成年人等的临时照料、康复训练、特殊教育等服务。
政策表述与资格
-/
def check_fc14fff78fca_99 : Rule := ⟨"", [.encourage], .qualification "有条件的", "未成年人救助保护机构、儿童福利机构、残疾儿童康复机构拓展社会服务功能，开展留守未成年人、困境未成年人、散居孤儿、残疾未成年人、孤独症未成年人等的临时照料、康复训练、特殊教育等服务"⟩
theorem rule_fc14fff78fca_99 (e : Evidence) (cs : List Claim) :
    review check_fc14fff78fca_99 e cs = .matchesText ↔ applies check_fc14fff78fca_99 e cs :=
  matches_iff check_fc14fff78fca_99 e cs
example : tests check_fc14fff78fca_99 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第二十四条（节选）　鼓励档案形成单位或者保管单位为社会利用档案创造条件，提供服务。
政策表述与事项
-/
def check_0228fd29d47e_24 : Rule := ⟨"", [.encourage], .none, "档案形成单位或者保管单位为社会利用档案创造条件，提供服务"⟩
theorem rule_0228fd29d47e_24 (e : Evidence) (cs : List Claim) :
    review check_0228fd29d47e_24 e cs = .matchesText ↔ applies check_0228fd29d47e_24 e cs :=
  matches_iff check_0228fd29d47e_24 e cs
example : tests check_0228fd29d47e_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第二十六条（节选）　鼓励和支持档案馆整合民生档案资源，建立民生档案跨馆共享服务机制，为民生档案利用提供便利。
政策表述与事项
-/
def check_0228fd29d47e_26 : Rule := ⟨"", [.encourage, .support], .none, "档案馆整合民生档案资源，建立民生档案跨馆共享服务机制，为民生档案利用提供便利"⟩
theorem rule_0228fd29d47e_26 (e : Evidence) (cs : List Claim) :
    review check_0228fd29d47e_26 e cs = .matchesText ↔ applies check_0228fd29d47e_26 e cs :=
  matches_iff check_0228fd29d47e_26 e cs
example : tests check_0228fd29d47e_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第二十八条（节选）　鼓励和支持档案馆与博物馆、图书馆、纪念馆等挖掘川剧、川菜、川药、川茶、川酒等地方特色档案资源，申报档案文献遗产。
政策表述与事项
-/
def check_0228fd29d47e_28 : Rule := ⟨"", [.encourage, .support], .none, "档案馆与博物馆、图书馆、纪念馆等挖掘川剧、川菜、川药、川茶、川酒等地方特色档案资源，申报档案文献遗产"⟩
theorem rule_0228fd29d47e_28 (e : Evidence) (cs : List Claim) :
    review check_0228fd29d47e_28 e cs = .matchesText ↔ applies check_0228fd29d47e_28 e cs :=
  matches_iff check_0228fd29d47e_28 e cs
example : tests check_0228fd29d47e_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第三十一条（节选）　鼓励和支持珍贵特色档案申报档案文献遗产名录，加强档案文献遗产的保护和利用，促进档案文化的传承与发展。
政策表述与事项
-/
def check_0228fd29d47e_31 : Rule := ⟨"", [.encourage, .support], .none, "珍贵特色档案申报档案文献遗产名录，加强档案文献遗产的保护和利用，促进档案文化的传承与发展"⟩
theorem rule_0228fd29d47e_31 (e : Evidence) (cs : List Claim) :
    review check_0228fd29d47e_31 e cs = .matchesText ↔ applies check_0228fd29d47e_31 e cs :=
  matches_iff check_0228fd29d47e_31 e cs
example : tests check_0228fd29d47e_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第三十六条（节选）　鼓励和支持档案馆和机关、团体、企业事业单位以及其他组织推进纸质档案、照片档案、录音录像档案、实物档案等传统载体档案数字化工作，逐步提高传统载体档案数字化率。
政策表述与事项
-/
def check_0228fd29d47e_36 : Rule := ⟨"", [.encourage, .support], .none, "档案馆和机关、团体、企业事业单位以及其他组织推进纸质档案、照片档案、录音录像档案、实物档案等传统载体档案数字化工作，逐步提高传统载体档案数字化率"⟩
theorem rule_0228fd29d47e_36 (e : Evidence) (cs : List Claim) :
    review check_0228fd29d47e_36 e cs = .matchesText ↔ applies check_0228fd29d47e_36 e cs :=
  matches_iff check_0228fd29d47e_36 e cs
example : tests check_0228fd29d47e_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第四十三条（节选）　支持档案行业组织开展学术交流和档案相关科普教育，参与政策咨询和标准制定等活动。
政策表述与事项
-/
def check_0228fd29d47e_43 : Rule := ⟨"", [.support], .none, "档案行业组织开展学术交流和档案相关科普教育，参与政策咨询和标准制定等活动"⟩
theorem rule_0228fd29d47e_43 (e : Evidence) (cs : List Claim) :
    review check_0228fd29d47e_43 e cs = .matchesText ↔ applies check_0228fd29d47e_43 e cs :=
  matches_iff check_0228fd29d47e_43 e cs
example : tests check_0228fd29d47e_43 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第四十三条（节选）　支持民族自治地方做好巩固拓展脱贫攻坚成果同乡村振兴有效衔接，增强自我发展能力，推动脱贫地区走向全面振兴、共同富裕。
政策表述与事项
-/
def check_3442ad3a94db_43 : Rule := ⟨"", [.support], .none, "民族自治地方做好巩固拓展脱贫攻坚成果同乡村振兴有效衔接，增强自我发展能力，推动脱贫地区走向全面振兴、共同富裕"⟩
theorem rule_3442ad3a94db_43 (e : Evidence) (cs : List Claim) :
    review check_3442ad3a94db_43 e cs = .matchesText ↔ applies check_3442ad3a94db_43 e cs :=
  matches_iff check_3442ad3a94db_43 e cs
example : tests check_3442ad3a94db_43 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第八条（节选）　鼓励依法开展气象信息服务活动，促进气象信息产业发展，为农业、生态、旅游、交通、能源、邮政快递等重点行业领域提供精细化、数字化、智能化气象信息服务保障。
政策表述与事项
-/
def check_4be96bf117c6_8 : Rule := ⟨"", [.encourage], .none, "依法开展气象信息服务活动，促进气象信息产业发展，为农业、生态、旅游、交通、能源、邮政快递等重点行业领域提供精细化、数字化、智能化气象信息服务保障"⟩
theorem rule_4be96bf117c6_8 (e : Evidence) (cs : List Claim) :
    review check_4be96bf117c6_8 e cs = .matchesText ↔ applies check_4be96bf117c6_8 e cs :=
  matches_iff check_4be96bf117c6_8 e cs
example : tests check_4be96bf117c6_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第七条（节选）　鼓励多渠道投资兴办水利工程，采用政府和社会资本合作模式开展水利工程建设、管理、节约用水以及水生态保护。
政策表述与事项
-/
def check_1ef748246169_7 : Rule := ⟨"", [.encourage], .none, "多渠道投资兴办水利工程，采用政府和社会资本合作模式开展水利工程建设、管理、节约用水以及水生态保护"⟩
theorem rule_1ef748246169_7 (e : Evidence) (cs : List Claim) :
    review check_1ef748246169_7 e cs = .matchesText ↔ applies check_1ef748246169_7 e cs :=
  matches_iff check_1ef748246169_7 e cs
example : tests check_1ef748246169_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第四十一条（节选）　鼓励和支持各类贸易试验区、经济开发区、工业园区、城镇新区开展水资源论证区域评估，明确区域内各行业的用水总量、用水效率控制指标等要求，由区域审批机关的同级水行政主管部门审查，并报省人民政府水行政主管部门备案。
政策表述与事项
-/
def check_f870708159c4_41 : Rule := ⟨"", [.encourage, .support], .none, "各类贸易试验区、经济开发区、工业园区、城镇新区开展水资源论证区域评估，明确区域内各行业的用水总量、用水效率控制指标等要求，由区域审批机关的同级水行政主管部门审查，并报省人民政府水行政主管部门备案"⟩
theorem rule_f870708159c4_41 (e : Evidence) (cs : List Claim) :
    review check_f870708159c4_41 e cs = .matchesText ↔ applies check_f870708159c4_41 e cs :=
  matches_iff check_f870708159c4_41 e cs
example : tests check_f870708159c4_41 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第二十七条（节选）　省人民政府鼓励、支持沱江流域总磷等重点水污染物防治科学技术研究和先进技术的推广应用，推动节能环保产业发展。
政策表述与事项
-/
def check_faf4e3e98b56_27 : Rule := ⟨"省人民政府", [.encourage, .support], .none, "沱江流域总磷等重点水污染物防治科学技术研究和先进技术的推广应用，推动节能环保产业发展"⟩
theorem rule_faf4e3e98b56_27 (e : Evidence) (cs : List Claim) :
    review check_faf4e3e98b56_27 e cs = .matchesText ↔ applies check_faf4e3e98b56_27 e cs :=
  matches_iff check_faf4e3e98b56_27 e cs
example : tests check_faf4e3e98b56_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第九条（节选）　支持参与全球健康治理，加强与有关国家、地区、国际组织在卫生与健康促进领域的技术、人员、信息等交流合作。
政策表述与事项
-/
def check_8e0aa98900ac_9 : Rule := ⟨"", [.support], .none, "参与全球健康治理，加强与有关国家、地区、国际组织在卫生与健康促进领域的技术、人员、信息等交流合作"⟩
theorem rule_8e0aa98900ac_9 (e : Evidence) (cs : List Claim) :
    review check_8e0aa98900ac_9 e cs = .matchesText ↔ applies check_8e0aa98900ac_9 e cs :=
  matches_iff check_8e0aa98900ac_9 e cs
example : tests check_8e0aa98900ac_9 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第二十一条（节选）　倡导家庭成员相互关爱、相互帮助，形成符合自身和家庭特点的健康生活方式。
政策表述与事项
-/
def check_8e0aa98900ac_21 : Rule := ⟨"", [.advocate], .none, "家庭成员相互关爱、相互帮助，形成符合自身和家庭特点的健康生活方式"⟩
theorem rule_8e0aa98900ac_21 (e : Evidence) (cs : List Claim) :
    review check_8e0aa98900ac_21 e cs = .matchesText ↔ applies check_8e0aa98900ac_21 e cs :=
  matches_iff check_8e0aa98900ac_21 e cs
example : tests check_8e0aa98900ac_21 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第二十八条（节选）　倡导个人科学合理使用电子产品，避免过度依赖和长时间连续使用电子产品。
政策表述与事项
-/
def check_8e0aa98900ac_28 : Rule := ⟨"", [.advocate], .none, "个人科学合理使用电子产品，避免过度依赖和长时间连续使用电子产品"⟩
theorem rule_8e0aa98900ac_28 (e : Evidence) (cs : List Claim) :
    review check_8e0aa98900ac_28 e cs = .matchesText ↔ applies check_8e0aa98900ac_28 e cs :=
  matches_iff check_8e0aa98900ac_28 e cs
example : tests check_8e0aa98900ac_28 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第二十九条（节选）　倡导个人重视睡眠健康，养成良好的睡眠习惯，建立规律的睡眠节律，保证睡眠时间，提高睡眠质量。
政策表述与事项
-/
def check_8e0aa98900ac_29 : Rule := ⟨"", [.advocate], .none, "个人重视睡眠健康，养成良好的睡眠习惯，建立规律的睡眠节律，保证睡眠时间，提高睡眠质量"⟩
theorem rule_8e0aa98900ac_29 (e : Evidence) (cs : List Claim) :
    review check_8e0aa98900ac_29 e cs = .matchesText ↔ applies check_8e0aa98900ac_29 e cs :=
  matches_iff check_8e0aa98900ac_29 e cs
example : tests check_8e0aa98900ac_29 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第四十五条（节选）　鼓励医疗卫生机构为老年人设立家庭病床，开展巡回医疗、护理、康复、免费体检等服务。
政策表述与事项
-/
def check_8e0aa98900ac_45 : Rule := ⟨"", [.encourage], .none, "医疗卫生机构为老年人设立家庭病床，开展巡回医疗、护理、康复、免费体检等服务"⟩
theorem rule_8e0aa98900ac_45 (e : Evidence) (cs : List Claim) :
    review check_8e0aa98900ac_45 e cs = .matchesText ↔ applies check_8e0aa98900ac_45 e cs :=
  matches_iff check_8e0aa98900ac_45 e cs
example : tests check_8e0aa98900ac_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第七十七条（节选）　鼓励符合条件的社会组织对污染环境、破坏生态、损害公共利益的环境违法行为，依法提起诉讼。
政策表述与资格
-/
def check_e344322d1fe5_77 : Rule := ⟨"", [.encourage], .qualification "符合条件的", "社会组织对污染环境、破坏生态、损害公共利益的环境违法行为，依法提起诉讼"⟩
theorem rule_e344322d1fe5_77 (e : Evidence) (cs : List Claim) :
    review check_e344322d1fe5_77 e cs = .matchesText ↔ applies check_e344322d1fe5_77 e cs :=
  matches_iff check_e344322d1fe5_77 e cs
example : tests check_e344322d1fe5_77 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第十九条（节选）　支持住宅小区电梯轿厢内配置无障碍设施，为残疾人、老年人提供便利。
政策表述与事项
-/
def check_435a94e3f23a_19 : Rule := ⟨"", [.support], .none, "住宅小区电梯轿厢内配置无障碍设施，为残疾人、老年人提供便利"⟩
theorem rule_435a94e3f23a_19 (e : Evidence) (cs : List Claim) :
    review check_435a94e3f23a_19 e cs = .matchesText ↔ applies check_435a94e3f23a_19 e cs :=
  matches_iff check_435a94e3f23a_19 e cs
example : tests check_435a94e3f23a_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第二十九条（节选）　鼓励对故障频率较高、使用年限长、配置水平低、安全隐患突出的电梯和业主更新意愿强烈的住宅电梯进行更新、改造或者修理，保障电梯的安全运行。
政策表述与事项
-/
def check_435a94e3f23a_29 : Rule := ⟨"", [.encourage], .none, "对故障频率较高、使用年限长、配置水平低、安全隐患突出的电梯和业主更新意愿强烈的住宅电梯进行更新、改造或者修理，保障电梯的安全运行"⟩
theorem rule_435a94e3f23a_29 (e : Evidence) (cs : List Claim) :
    review check_435a94e3f23a_29 e cs = .matchesText ↔ applies check_435a94e3f23a_29 e cs :=
  matches_iff check_435a94e3f23a_29 e cs
example : tests check_435a94e3f23a_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b0db3a83e40
原文节选
第五条（节选）　支持盐业企业、技术中心、检测中心和行业标准化组织等开展协同创新，促进行业技术升级、标准研制和产学研用融合发展。
政策表述与事项
-/
def check_1e9cd5f54d14_5 : Rule := ⟨"", [.support], .none, "盐业企业、技术中心、检测中心和行业标准化组织等开展协同创新，促进行业技术升级、标准研制和产学研用融合发展"⟩
theorem rule_1e9cd5f54d14_5 (e : Evidence) (cs : List Claim) :
    review check_1e9cd5f54d14_5 e cs = .matchesText ↔ applies check_1e9cd5f54d14_5 e cs :=
  matches_iff check_1e9cd5f54d14_5 e cs
example : tests check_1e9cd5f54d14_5 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第六条（节选）　支持新区、开发区、自贸区、产业园区等经济区依照国家和省授权，在知识产权保护的体制机制、政策措施、公共服务、信用评价等方面进行探索创新。
政策表述与事项
-/
def check_679f42f8e08b_6 : Rule := ⟨"", [.support], .none, "新区、开发区、自贸区、产业园区等经济区依照国家和省授权，在知识产权保护的体制机制、政策措施、公共服务、信用评价等方面进行探索创新"⟩
theorem rule_679f42f8e08b_6 (e : Evidence) (cs : List Claim) :
    review check_679f42f8e08b_6 e cs = .matchesText ↔ applies check_679f42f8e08b_6 e cs :=
  matches_iff check_679f42f8e08b_6 e cs
example : tests check_679f42f8e08b_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第十八条（节选）　鼓励企业加强商标品牌海外布局，运用商标品牌参与国际竞争，提升商标品牌国际影响力。
政策表述与事项
-/
def check_679f42f8e08b_18 : Rule := ⟨"", [.encourage], .none, "企业加强商标品牌海外布局，运用商标品牌参与国际竞争，提升商标品牌国际影响力"⟩
theorem rule_679f42f8e08b_18 (e : Evidence) (cs : List Claim) :
    review check_679f42f8e08b_18 e cs = .matchesText ↔ applies check_679f42f8e08b_18 e cs :=
  matches_iff check_679f42f8e08b_18 e cs
example : tests check_679f42f8e08b_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第十九条（节选）　支持地理标志商标注册、地理标志产品核准，建立优质地理标志培育机制，推动地理标志与特色优势产业、历史文化传承等有机融合，提升地理标志品牌影响力和产品附加值。
政策表述与事项
-/
def check_679f42f8e08b_19 : Rule := ⟨"", [.support], .none, "地理标志商标注册、地理标志产品核准，建立优质地理标志培育机制，推动地理标志与特色优势产业、历史文化传承等有机融合，提升地理标志品牌影响力和产品附加值"⟩
theorem rule_679f42f8e08b_19 (e : Evidence) (cs : List Claim) :
    review check_679f42f8e08b_19 e cs = .matchesText ↔ applies check_679f42f8e08b_19 e cs :=
  matches_iff check_679f42f8e08b_19 e cs
example : tests check_679f42f8e08b_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第二十六条（节选）　鼓励金融机构创新金融服务模式和金融产品，提供知识产权质押融资、保险、风险投资、证券化、信托等金融服务。
政策表述与事项
-/
def check_679f42f8e08b_26 : Rule := ⟨"", [.encourage], .none, "金融机构创新金融服务模式和金融产品，提供知识产权质押融资、保险、风险投资、证券化、信托等金融服务"⟩
theorem rule_679f42f8e08b_26 (e : Evidence) (cs : List Claim) :
    review check_679f42f8e08b_26 e cs = .matchesText ↔ applies check_679f42f8e08b_26 e cs :=
  matches_iff check_679f42f8e08b_26 e cs
example : tests check_679f42f8e08b_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第六十四条（节选）　鼓励仲裁机构开展知识产权仲裁业务，加强知识产权仲裁专业化建设。
政策表述与事项
-/
def check_679f42f8e08b_64 : Rule := ⟨"", [.encourage], .none, "仲裁机构开展知识产权仲裁业务，加强知识产权仲裁专业化建设"⟩
theorem rule_679f42f8e08b_64 (e : Evidence) (cs : List Claim) :
    review check_679f42f8e08b_64 e cs = .matchesText ↔ applies check_679f42f8e08b_64 e cs :=
  matches_iff check_679f42f8e08b_64 e cs
example : tests check_679f42f8e08b_64 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第十四条（节选）　鼓励市场主体建立健全内部信用管理制度，提升信用管理能力，防范信用风险。
政策表述与事项
-/
def check_cce8bf4aba01_14 : Rule := ⟨"", [.encourage], .none, "市场主体建立健全内部信用管理制度，提升信用管理能力，防范信用风险"⟩
theorem rule_cce8bf4aba01_14 (e : Evidence) (cs : List Claim) :
    review check_cce8bf4aba01_14 e cs = .matchesText ↔ applies check_cce8bf4aba01_14 e cs :=
  matches_iff check_cce8bf4aba01_14 e cs
example : tests check_cce8bf4aba01_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第五十六条（节选）　鼓励信用服务机构主动向发展改革部门提供其登记、业务开展等信息，依法接受监督管理。
政策表述与事项
-/
def check_cce8bf4aba01_56 : Rule := ⟨"", [.encourage], .none, "信用服务机构主动向发展改革部门提供其登记、业务开展等信息，依法接受监督管理"⟩
theorem rule_cce8bf4aba01_56 (e : Evidence) (cs : List Claim) :
    review check_cce8bf4aba01_56 e cs = .matchesText ↔ applies check_cce8bf4aba01_56 e cs :=
  matches_iff check_cce8bf4aba01_56 e cs
example : tests check_cce8bf4aba01_56 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第五十八条（节选）　鼓励信用服务机构利用大数据、区块链等技术开发具有自主知识产权的信用产品，拓展信用应用服务领域。
政策表述与事项
-/
def check_cce8bf4aba01_58 : Rule := ⟨"", [.encourage], .none, "信用服务机构利用大数据、区块链等技术开发具有自主知识产权的信用产品，拓展信用应用服务领域"⟩
theorem rule_cce8bf4aba01_58 (e : Evidence) (cs : List Claim) :
    review check_cce8bf4aba01_58 e cs = .matchesText ↔ applies check_cce8bf4aba01_58 e cs :=
  matches_iff check_cce8bf4aba01_58 e cs
example : tests check_cce8bf4aba01_58 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第九条（节选）　鼓励开展禁毒科学技术研究、开发和应用，引进和推广先进的缉毒技术、装备和戒毒方法。
政策表述与事项
-/
def check_7458e3c7f8a3_9 : Rule := ⟨"", [.encourage], .none, "开展禁毒科学技术研究、开发和应用，引进和推广先进的缉毒技术、装备和戒毒方法"⟩
theorem rule_7458e3c7f8a3_9 (e : Evidence) (cs : List Claim) :
    review check_7458e3c7f8a3_9 e cs = .matchesText ↔ applies check_7458e3c7f8a3_9 e cs :=
  matches_iff check_7458e3c7f8a3_9 e cs
example : tests check_7458e3c7f8a3_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第三条（节选）　鼓励群众性的发明创造和方法创新，坚持普及与提高相结合。
政策表述与事项
-/
def check_25cf2ed37aa3_3 : Rule := ⟨"", [.encourage], .none, "群众性的发明创造和方法创新，坚持普及与提高相结合"⟩
theorem rule_25cf2ed37aa3_3 (e : Evidence) (cs : List Claim) :
    review check_25cf2ed37aa3_3 e cs = .matchesText ↔ applies check_25cf2ed37aa3_3 e cs :=
  matches_iff check_25cf2ed37aa3_3 e cs
example : tests check_25cf2ed37aa3_3 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第十一条（节选）　鼓励和支持各级各类科学技术研究开发机构、高等学校、企业等围绕国家和省重大战略、重点产业、科学技术前沿、经济社会发展需求，开展基础研究、应用研究与科技成果转化。
政策表述与事项
-/
def check_f741a7a60715_11 : Rule := ⟨"", [.encourage, .support], .none, "各级各类科学技术研究开发机构、高等学校、企业等围绕国家和省重大战略、重点产业、科学技术前沿、经济社会发展需求，开展基础研究、应用研究与科技成果转化"⟩
theorem rule_f741a7a60715_11 (e : Evidence) (cs : List Claim) :
    review check_f741a7a60715_11 e cs = .matchesText ↔ applies check_f741a7a60715_11 e cs :=
  matches_iff check_f741a7a60715_11 e cs
example : tests check_f741a7a60715_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第二十九条（节选）　鼓励和支持科学技术研究开发机构、高等学校等单位采取先使用后付费等方式，将职务科技成果许可给中小微企业使用。
政策表述与事项
-/
def check_f741a7a60715_29 : Rule := ⟨"", [.encourage, .support], .none, "科学技术研究开发机构、高等学校等单位采取先使用后付费等方式，将职务科技成果许可给中小微企业使用"⟩
theorem rule_f741a7a60715_29 (e : Evidence) (cs : List Claim) :
    review check_f741a7a60715_29 e cs = .matchesText ↔ applies check_f741a7a60715_29 e cs :=
  matches_iff check_f741a7a60715_29 e cs
example : tests check_f741a7a60715_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
