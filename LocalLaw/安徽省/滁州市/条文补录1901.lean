import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第十一条（节选）　鼓励和支持利用乡村各类生产生活生态资源，开发农业观光、农事体验、康养度假、运动健身、科普研学等乡村旅游项目。
政策表述与事项
-/
def check_6aea984817b4_11 : Rule := ⟨"", [.encourage, .support], .none, "利用乡村各类生产生活生态资源，开发农业观光、农事体验、康养度假、运动健身、科普研学等乡村旅游项目"⟩
theorem rule_6aea984817b4_11 (e : Evidence) (cs : List Claim) :
    review check_6aea984817b4_11 e cs = .matchesText ↔ applies check_6aea984817b4_11 e cs :=
  matches_iff check_6aea984817b4_11 e cs
example : tests check_6aea984817b4_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第十二条（节选）　鼓励和支持依托乡村革命遗址遗迹、革命纪念设施、红色景区景点等，传承红色文化，发展红色旅游。
政策表述与事项
-/
def check_6aea984817b4_12 : Rule := ⟨"", [.encourage, .support], .none, "依托乡村革命遗址遗迹、革命纪念设施、红色景区景点等，传承红色文化，发展红色旅游"⟩
theorem rule_6aea984817b4_12 (e : Evidence) (cs : List Claim) :
    review check_6aea984817b4_12 e cs = .matchesText ↔ applies check_6aea984817b4_12 e cs :=
  matches_iff check_6aea984817b4_12 e cs
example : tests check_6aea984817b4_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第十三条（节选）　鼓励和支持弘扬地方饮食文化，传承滁州地方传统美食制作技艺，培育特色乡村旅游美食品牌。
政策表述与事项
-/
def check_6aea984817b4_13 : Rule := ⟨"", [.encourage, .support], .none, "弘扬地方饮食文化，传承滁州地方传统美食制作技艺，培育特色乡村旅游美食品牌"⟩
theorem rule_6aea984817b4_13 (e : Evidence) (cs : List Claim) :
    review check_6aea984817b4_13 e cs = .matchesText ↔ applies check_6aea984817b4_13 e cs :=
  matches_iff check_6aea984817b4_13 e cs
example : tests check_6aea984817b4_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第二十一条（节选）　鼓励为各类开发园区等市场主体相对集中的区域规划建设公共交通、学校医院、保障住房等公共服务设施，合理布局工业邻里中心。
政策表述与事项
-/
def check_3a4a2cfe2c46_21 : Rule := ⟨"", [.encourage], .none, "为各类开发园区等市场主体相对集中的区域规划建设公共交通、学校医院、保障住房等公共服务设施，合理布局工业邻里中心"⟩
theorem rule_3a4a2cfe2c46_21 (e : Evidence) (cs : List Claim) :
    review check_3a4a2cfe2c46_21 e cs = .matchesText ↔ applies check_3a4a2cfe2c46_21 e cs :=
  matches_iff check_3a4a2cfe2c46_21 e cs
example : tests check_3a4a2cfe2c46_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第二十二条（节选）　支持行业协会、商会依法制定行业规范，加强行业自律，及时反映行业诉求，为市场主体提供信息咨询、宣传培训、市场拓展、权益保护、纠纷处理等服务。
政策表述与事项
-/
def check_3a4a2cfe2c46_22 : Rule := ⟨"", [.support], .none, "行业协会、商会依法制定行业规范，加强行业自律，及时反映行业诉求，为市场主体提供信息咨询、宣传培训、市场拓展、权益保护、纠纷处理等服务"⟩
theorem rule_3a4a2cfe2c46_22 (e : Evidence) (cs : List Claim) :
    review check_3a4a2cfe2c46_22 e cs = .matchesText ↔ applies check_3a4a2cfe2c46_22 e cs :=
  matches_iff check_3a4a2cfe2c46_22 e cs
example : tests check_3a4a2cfe2c46_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第四十四条（节选）　支持各级人民法院加强诉讼服务规范化、标准化建设，全面梳理诉讼服务项目清单，逐项制定并公开标准化工作规程和服务指南，推动实现同一诉讼服务事项无差别受理、同标准办理。
政策表述与事项
-/
def check_3a4a2cfe2c46_44 : Rule := ⟨"", [.support], .none, "各级人民法院加强诉讼服务规范化、标准化建设，全面梳理诉讼服务项目清单，逐项制定并公开标准化工作规程和服务指南，推动实现同一诉讼服务事项无差别受理、同标准办理"⟩
theorem rule_3a4a2cfe2c46_44 (e : Evidence) (cs : List Claim) :
    review check_3a4a2cfe2c46_44 e cs = .matchesText ↔ applies check_3a4a2cfe2c46_44 e cs :=
  matches_iff check_3a4a2cfe2c46_44 e cs
example : tests check_3a4a2cfe2c46_44 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第三十二条（节选）　引导物业服务人运用新技术、新方法，促进互联网、物联网和人工智能等技术与物业服务的融合，提供定制化产品和个性化服务。
政策表述与事项
-/
def check_a25b383dc692_32 : Rule := ⟨"", [.guide], .none, "物业服务人运用新技术、新方法，促进互联网、物联网和人工智能等技术与物业服务的融合，提供定制化产品和个性化服务"⟩
theorem rule_a25b383dc692_32 (e : Evidence) (cs : List Claim) :
    review check_a25b383dc692_32 e cs = .matchesText ↔ applies check_a25b383dc692_32 e cs :=
  matches_iff check_a25b383dc692_32 e cs
example : tests check_a25b383dc692_32 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第十条（节选）　引导和支持光伏企业市场化、差异化、特色化发展，提高产品质量，开展良性竞争。
政策表述与事项
-/
def check_b70f48f99b83_10 : Rule := ⟨"", [.guide, .support], .none, "光伏企业市场化、差异化、特色化发展，提高产品质量，开展良性竞争"⟩
theorem rule_b70f48f99b83_10 (e : Evidence) (cs : List Claim) :
    review check_b70f48f99b83_10 e cs = .matchesText ↔ applies check_b70f48f99b83_10 e cs :=
  matches_iff check_b70f48f99b83_10 e cs
example : tests check_b70f48f99b83_10 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第二十三条（节选）　鼓励滁州经济技术开发区等开发园区结合产业特色，打造光伏应用示范区。
政策表述与事项
-/
def check_b70f48f99b83_23 : Rule := ⟨"", [.encourage], .none, "滁州经济技术开发区等开发园区结合产业特色，打造光伏应用示范区"⟩
theorem rule_b70f48f99b83_23 (e : Evidence) (cs : List Claim) :
    review check_b70f48f99b83_23 e cs = .matchesText ↔ applies check_b70f48f99b83_23 e cs :=
  matches_iff check_b70f48f99b83_23 e cs
example : tests check_b70f48f99b83_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第二十四条（节选）　支持新建建筑按照相关标准和规范建设光伏设施，推动光伏设施与建筑工程同步规划、同步设计、同步施工、同步验收使用。
政策表述与事项
-/
def check_b70f48f99b83_24 : Rule := ⟨"", [.support], .none, "新建建筑按照相关标准和规范建设光伏设施，推动光伏设施与建筑工程同步规划、同步设计、同步施工、同步验收使用"⟩
theorem rule_b70f48f99b83_24 (e : Evidence) (cs : List Claim) :
    review check_b70f48f99b83_24 e cs = .matchesText ↔ applies check_b70f48f99b83_24 e cs :=
  matches_iff check_b70f48f99b83_24 e cs
example : tests check_b70f48f99b83_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第二十九条（节选）　支持组建光伏产业知识产权联盟，指导光伏企业解决海内外知识产权纠纷。
政策表述与事项
-/
def check_b70f48f99b83_29 : Rule := ⟨"", [.support], .none, "组建光伏产业知识产权联盟，指导光伏企业解决海内外知识产权纠纷"⟩
theorem rule_b70f48f99b83_29 (e : Evidence) (cs : List Claim) :
    review check_b70f48f99b83_29 e cs = .matchesText ↔ applies check_b70f48f99b83_29 e cs :=
  matches_iff check_b70f48f99b83_29 e cs
example : tests check_b70f48f99b83_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第三十条（节选）　支持成立、引进第三方光伏产品检验检测认证服务机构，为企业提供产品检验检测认证等服务。
政策表述与事项
-/
def check_b70f48f99b83_30 : Rule := ⟨"", [.support], .none, "成立、引进第三方光伏产品检验检测认证服务机构，为企业提供产品检验检测认证等服务"⟩
theorem rule_b70f48f99b83_30 (e : Evidence) (cs : List Claim) :
    review check_b70f48f99b83_30 e cs = .matchesText ↔ applies check_b70f48f99b83_30 e cs :=
  matches_iff check_b70f48f99b83_30 e cs
example : tests check_b70f48f99b83_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
原文节选
第二十八条（节选）　支持公立医疗机构设立和运营养老机构，在养老服务机构建设关口前移科室，关口前移科室可申请开通医保延伸端口。
政策表述与事项
-/
def check_0b0baaf00115_28 : Rule := ⟨"", [.support], .none, "公立医疗机构设立和运营养老机构，在养老服务机构建设关口前移科室，关口前移科室可申请开通医保延伸端口"⟩
theorem rule_0b0baaf00115_28 (e : Evidence) (cs : List Claim) :
    review check_0b0baaf00115_28 e cs = .matchesText ↔ applies check_0b0baaf00115_28 e cs :=
  matches_iff check_0b0baaf00115_28 e cs
example : tests check_0b0baaf00115_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滁州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
原文节选
第二十二条（节选）　鼓励和支持对历史文化名城进行保护传承、合理利用，充分挖掘历史文化名城内涵，实现保护利用相协调。
政策表述与事项
-/
def check_1ee4ce11d046_22 : Rule := ⟨"", [.encourage, .support], .none, "对历史文化名城进行保护传承、合理利用，充分挖掘历史文化名城内涵，实现保护利用相协调"⟩
theorem rule_1ee4ce11d046_22 (e : Evidence) (cs : List Claim) :
    review check_1ee4ce11d046_22 e cs = .matchesText ↔ applies check_1ee4ce11d046_22 e cs :=
  matches_iff check_1ee4ce11d046_22 e cs
example : tests check_1ee4ce11d046_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第十九条（节选）　鼓励本市行政区域内高等院校、中等职业学校、研究机构开设非物质文化遗产课程，设立传承班，开展联合办学，培养传承人。
政策表述与事项
-/
def check_a13211c19c37_19 : Rule := ⟨"", [.encourage], .none, "本市行政区域内高等院校、中等职业学校、研究机构开设非物质文化遗产课程，设立传承班，开展联合办学，培养传承人"⟩
theorem rule_a13211c19c37_19 (e : Evidence) (cs : List Claim) :
    review check_a13211c19c37_19 e cs = .matchesText ↔ applies check_a13211c19c37_19 e cs :=
  matches_iff check_a13211c19c37_19 e cs
example : tests check_a13211c19c37_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第二十六条（节选）　鼓励和支持公民、法人和其他组织通过收藏、展示、捐赠、资助、志愿服务、依法设立保护基金等方式，参与非物质文化遗产保护。
政策表述与事项
-/
def check_a13211c19c37_26 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过收藏、展示、捐赠、资助、志愿服务、依法设立保护基金等方式，参与非物质文化遗产保护"⟩
theorem rule_a13211c19c37_26 (e : Evidence) (cs : List Claim) :
    review check_a13211c19c37_26 e cs = .matchesText ↔ applies check_a13211c19c37_26 e cs :=
  matches_iff check_a13211c19c37_26 e cs
example : tests check_a13211c19c37_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《滁州市高标准农田建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4552fa917ddc
原文节选
第八条（节选）　鼓励具备条件的新型农业经营主体、农村集体经济组织，自主申报承担高标准农田项目建设，按照有关规定给予财政补贴。
政策表述与资格
-/
def check_3e5cfa2a25a7_8 : Rule := ⟨"", [.encourage], .qualification "具备条件的", "新型农业经营主体、农村集体经济组织，自主申报承担高标准农田项目建设，按照有关规定给予财政补贴"⟩
theorem rule_3e5cfa2a25a7_8 (e : Evidence) (cs : List Claim) :
    review check_3e5cfa2a25a7_8 e cs = .matchesText ↔ applies check_3e5cfa2a25a7_8 e cs :=
  matches_iff check_3e5cfa2a25a7_8 e cs
example : tests check_3e5cfa2a25a7_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
