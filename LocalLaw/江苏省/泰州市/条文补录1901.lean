import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第二十条（节选）　引导和支持市场主体在符合国土空间规划的前提下，参与低效用地再开发。
政策表述与事项
-/
def check_b18b82cdcd80_20 : Rule := ⟨"", [.guide, .support], .none, "市场主体在符合国土空间规划的前提下，参与低效用地再开发"⟩
theorem rule_b18b82cdcd80_20 (e : Evidence) (cs : List Claim) :
    review check_b18b82cdcd80_20 e cs = .matchesText ↔ applies check_b18b82cdcd80_20 e cs :=
  matches_iff check_b18b82cdcd80_20 e cs
example : tests check_b18b82cdcd80_20 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第三十二条（节选）　鼓励通过市物业管理公众服务平台进行招投标，选聘物业服务企业提供物业服务。
政策表述与事项
-/
def check_c919c7221288_32 : Rule := ⟨"", [.encourage], .none, "通过市物业管理公众服务平台进行招投标，选聘物业服务企业提供物业服务"⟩
theorem rule_c919c7221288_32 (e : Evidence) (cs : List Claim) :
    review check_c919c7221288_32 e cs = .matchesText ↔ applies check_c919c7221288_32 e cs :=
  matches_iff check_c919c7221288_32 e cs
example : tests check_c919c7221288_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第六条（节选）　鼓励、支持公民依法组建体育社会组织和健身团队，开展全民健身活动。
政策表述与事项
-/
def check_213cdfb1590b_6 : Rule := ⟨"", [.encourage, .support], .none, "公民依法组建体育社会组织和健身团队，开展全民健身活动"⟩
theorem rule_213cdfb1590b_6 (e : Evidence) (cs : List Claim) :
    review check_213cdfb1590b_6 e cs = .matchesText ↔ applies check_213cdfb1590b_6 e cs :=
  matches_iff check_213cdfb1590b_6 e cs
example : tests check_213cdfb1590b_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第九条（节选）　鼓励公民、法人和其他组织参与建设和管理全民健身场地设施，为全民健身活动提供产品和服务，对全民健身事业进行捐赠和赞助。
政策表述与事项
-/
def check_213cdfb1590b_9 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织参与建设和管理全民健身场地设施，为全民健身活动提供产品和服务，对全民健身事业进行捐赠和赞助"⟩
theorem rule_213cdfb1590b_9 (e : Evidence) (cs : List Claim) :
    review check_213cdfb1590b_9 e cs = .matchesText ↔ applies check_213cdfb1590b_9 e cs :=
  matches_iff check_213cdfb1590b_9 e cs
example : tests check_213cdfb1590b_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第十九条（节选）　鼓励公共体育场地设施免费向学校开放使用，为学校举办体育运动会提供服务保障。
政策表述与事项
-/
def check_213cdfb1590b_19 : Rule := ⟨"", [.encourage], .none, "公共体育场地设施免费向学校开放使用，为学校举办体育运动会提供服务保障"⟩
theorem rule_213cdfb1590b_19 (e : Evidence) (cs : List Claim) :
    review check_213cdfb1590b_19 e cs = .matchesText ↔ applies check_213cdfb1590b_19 e cs :=
  matches_iff check_213cdfb1590b_19 e cs
example : tests check_213cdfb1590b_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第十八条（节选）　支持养老机构参与社区养老服务设施的运营管理，将专业服务延伸到社区和家庭，为居家老年人提供上门照护、日间照料、短期托养等服务。
政策表述与事项
-/
def check_7ba8c41acfe3_18 : Rule := ⟨"", [.support], .none, "养老机构参与社区养老服务设施的运营管理，将专业服务延伸到社区和家庭，为居家老年人提供上门照护、日间照料、短期托养等服务"⟩
theorem rule_7ba8c41acfe3_18 (e : Evidence) (cs : List Claim) :
    review check_7ba8c41acfe3_18 e cs = .matchesText ↔ applies check_7ba8c41acfe3_18 e cs :=
  matches_iff check_7ba8c41acfe3_18 e cs
example : tests check_7ba8c41acfe3_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第二十条（节选）　鼓励社会组织、企业和个人以独资、合作等方式兴办养老机构，为老年人提供多样化、市场化的养老服务。
政策表述与事项
-/
def check_7ba8c41acfe3_20 : Rule := ⟨"", [.encourage], .none, "社会组织、企业和个人以独资、合作等方式兴办养老机构，为老年人提供多样化、市场化的养老服务"⟩
theorem rule_7ba8c41acfe3_20 (e : Evidence) (cs : List Claim) :
    review check_7ba8c41acfe3_20 e cs = .matchesText ↔ applies check_7ba8c41acfe3_20 e cs :=
  matches_iff check_7ba8c41acfe3_20 e cs
example : tests check_7ba8c41acfe3_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第二十七条（节选）　鼓励医疗卫生机构与养老机构建设医养康养联合体，为老年人提供治疗期住院、康复期护理、稳定期生活照料、安宁疗护一体化的医疗、康复和护理服务。
政策表述与事项
-/
def check_7ba8c41acfe3_27 : Rule := ⟨"", [.encourage], .none, "医疗卫生机构与养老机构建设医养康养联合体，为老年人提供治疗期住院、康复期护理、稳定期生活照料、安宁疗护一体化的医疗、康复和护理服务"⟩
theorem rule_7ba8c41acfe3_27 (e : Evidence) (cs : List Claim) :
    review check_7ba8c41acfe3_27 e cs = .matchesText ↔ applies check_7ba8c41acfe3_27 e cs :=
  matches_iff check_7ba8c41acfe3_27 e cs
example : tests check_7ba8c41acfe3_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第三十条（节选）　鼓励和支持设立专门服务机构或者在养老机构内设置专区，为认知障碍老年人提供专业照护服务。
政策表述与事项
-/
def check_7ba8c41acfe3_30 : Rule := ⟨"", [.encourage, .support], .none, "设立专门服务机构或者在养老机构内设置专区，为认知障碍老年人提供专业照护服务"⟩
theorem rule_7ba8c41acfe3_30 (e : Evidence) (cs : List Claim) :
    review check_7ba8c41acfe3_30 e cs = .matchesText ↔ applies check_7ba8c41acfe3_30 e cs :=
  matches_iff check_7ba8c41acfe3_30 e cs
example : tests check_7ba8c41acfe3_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第二十八条（节选）　鼓励、支持采取粪肥还田、制取沼气、制造有机肥等方法，对畜禽养殖粪污进行综合利用。
政策表述与事项
-/
def check_ffefa8f52340_28 : Rule := ⟨"", [.encourage, .support], .none, "采取粪肥还田、制取沼气、制造有机肥等方法，对畜禽养殖粪污进行综合利用"⟩
theorem rule_ffefa8f52340_28 (e : Evidence) (cs : List Claim) :
    review check_ffefa8f52340_28 e cs = .matchesText ↔ applies check_ffefa8f52340_28 e cs :=
  matches_iff check_ffefa8f52340_28 e cs
example : tests check_ffefa8f52340_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第三十条（节选）　鼓励将果蔬废弃物作为饲料或者采取田间堆肥、深坑沤肥、深翻还田等方式作为肥料，进行综合利用。
政策表述与事项
-/
def check_ffefa8f52340_30 : Rule := ⟨"", [.encourage], .none, "将果蔬废弃物作为饲料或者采取田间堆肥、深坑沤肥、深翻还田等方式作为肥料，进行综合利用"⟩
theorem rule_ffefa8f52340_30 (e : Evidence) (cs : List Claim) :
    review check_ffefa8f52340_30 e cs = .matchesText ↔ applies check_ffefa8f52340_30 e cs :=
  matches_iff check_ffefa8f52340_30 e cs
example : tests check_ffefa8f52340_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第四十二条（节选）　鼓励历史文化名城名镇保护范围内原住居民在原地居住，利用自有资产依法从事与历史文化名城名镇保护相适应的经营活动。
政策表述与事项
-/
def check_906544868dc1_42 : Rule := ⟨"", [.encourage], .none, "历史文化名城名镇保护范围内原住居民在原地居住，利用自有资产依法从事与历史文化名城名镇保护相适应的经营活动"⟩
theorem rule_906544868dc1_42 (e : Evidence) (cs : List Claim) :
    review check_906544868dc1_42 e cs = .matchesText ↔ applies check_906544868dc1_42 e cs :=
  matches_iff check_906544868dc1_42 e cs
example : tests check_906544868dc1_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文节选
第十六条（节选）　鼓励采用罱泥、扒苲、布水草等传统方式，进行垛田耕种和日常养护。
政策表述与事项
-/
def check_3da8cfe813da_16 : Rule := ⟨"", [.encourage], .none, "采用罱泥、扒苲、布水草等传统方式，进行垛田耕种和日常养护"⟩
theorem rule_3da8cfe813da_16 (e : Evidence) (cs : List Claim) :
    review check_3da8cfe813da_16 e cs = .matchesText ↔ applies check_3da8cfe813da_16 e cs :=
  matches_iff check_3da8cfe813da_16 e cs
example : tests check_3da8cfe813da_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文节选
第二十二条（节选）　支持利用垛田文化、景观、科普资源从事旅游或者农产品销售、餐饮、民宿、民俗展示等活动，增加农民收入。
政策表述与事项
-/
def check_3da8cfe813da_22 : Rule := ⟨"", [.support], .none, "利用垛田文化、景观、科普资源从事旅游或者农产品销售、餐饮、民宿、民俗展示等活动，增加农民收入"⟩
theorem rule_3da8cfe813da_22 (e : Evidence) (cs : List Claim) :
    review check_3da8cfe813da_22 e cs = .matchesText ↔ applies check_3da8cfe813da_22 e cs :=
  matches_iff check_3da8cfe813da_22 e cs
example : tests check_3da8cfe813da_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第二十六条（节选）　鼓励公民采取合法、适当的方式实施见义勇为行为，依法保护见义勇为人员合法权益。
政策表述与事项
-/
def check_d81e3b84bb66_26 : Rule := ⟨"", [.encourage], .none, "公民采取合法、适当的方式实施见义勇为行为，依法保护见义勇为人员合法权益"⟩
theorem rule_d81e3b84bb66_26 (e : Evidence) (cs : List Claim) :
    review check_d81e3b84bb66_26 e cs = .matchesText ↔ applies check_d81e3b84bb66_26 e cs :=
  matches_iff check_d81e3b84bb66_26 e cs
example : tests check_d81e3b84bb66_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第二十八条（节选）　鼓励和支持扶贫、济困、扶老、救孤、恤病、助残、优抚、赈灾、助学和环保等慈善公益活动，依法保护慈善公益活动当事人的合法权益。
政策表述与事项
-/
def check_d81e3b84bb66_28 : Rule := ⟨"", [.encourage, .support], .none, "扶贫、济困、扶老、救孤、恤病、助残、优抚、赈灾、助学和环保等慈善公益活动，依法保护慈善公益活动当事人的合法权益"⟩
theorem rule_d81e3b84bb66_28 (e : Evidence) (cs : List Claim) :
    review check_d81e3b84bb66_28 e cs = .matchesText ↔ applies check_d81e3b84bb66_28 e cs :=
  matches_iff check_d81e3b84bb66_28 e cs
example : tests check_d81e3b84bb66_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第三十四条（节选）　鼓励和支持国家机关、人民团体、企业事业单位、社会组织利用本单位场所、设施，设立学雷锋志愿服务站、爱心服务点，为环卫工人和其他需要帮助的人员提供临时休息、饮水、加热饭菜、遮风避雨等便利。
政策表述与事项
-/
def check_d81e3b84bb66_34 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、人民团体、企业事业单位、社会组织利用本单位场所、设施，设立学雷锋志愿服务站、爱心服务点，为环卫工人和其他需要帮助的人员提供临时休息、饮水、加热饭菜、遮风避雨等便利"⟩
theorem rule_d81e3b84bb66_34 (e : Evidence) (cs : List Claim) :
    review check_d81e3b84bb66_34 e cs = .matchesText ↔ applies check_d81e3b84bb66_34 e cs :=
  matches_iff check_d81e3b84bb66_34 e cs
example : tests check_d81e3b84bb66_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第十五条（节选）　支持、引导企业将专利等科技创新成果转化为标准。
政策表述与事项
-/
def check_8b345bf64c37_15 : Rule := ⟨"", [.support, .guide], .none, "企业将专利等科技创新成果转化为标准"⟩
theorem rule_8b345bf64c37_15 (e : Evidence) (cs : List Claim) :
    review check_8b345bf64c37_15 e cs = .matchesText ↔ applies check_8b345bf64c37_15 e cs :=
  matches_iff check_8b345bf64c37_15 e cs
example : tests check_8b345bf64c37_15 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第十八条（节选）　鼓励企业向社会公开其企业标准的实施情况以及相关检测报告、认证证书等验证信息，接受社会监督。
政策表述与事项
-/
def check_8b345bf64c37_18 : Rule := ⟨"", [.encourage], .none, "企业向社会公开其企业标准的实施情况以及相关检测报告、认证证书等验证信息，接受社会监督"⟩
theorem rule_8b345bf64c37_18 (e : Evidence) (cs : List Claim) :
    review check_8b345bf64c37_18 e cs = .matchesText ↔ applies check_8b345bf64c37_18 e cs :=
  matches_iff check_8b345bf64c37_18 e cs
example : tests check_8b345bf64c37_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第二十二条（节选）　鼓励企业、社会团体和教育、科研机构等参与制定国际标准、国外先进标准，并结合实际采用国际标准。
政策表述与事项
-/
def check_8b345bf64c37_22 : Rule := ⟨"", [.encourage], .none, "企业、社会团体和教育、科研机构等参与制定国际标准、国外先进标准，并结合实际采用国际标准"⟩
theorem rule_8b345bf64c37_22 (e : Evidence) (cs : List Claim) :
    review check_8b345bf64c37_22 e cs = .matchesText ↔ applies check_8b345bf64c37_22 e cs :=
  matches_iff check_8b345bf64c37_22 e cs
example : tests check_8b345bf64c37_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第二十四条（节选）　鼓励制定、实施金融、商贸、物流等服务标准，提升服务质量。
政策表述与事项
-/
def check_8b345bf64c37_24 : Rule := ⟨"", [.encourage], .none, "制定、实施金融、商贸、物流等服务标准，提升服务质量"⟩
theorem rule_8b345bf64c37_24 (e : Evidence) (cs : List Claim) :
    review check_8b345bf64c37_24 e cs = .matchesText ↔ applies check_8b345bf64c37_24 e cs :=
  matches_iff check_8b345bf64c37_24 e cs
example : tests check_8b345bf64c37_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第二十五条（节选）　鼓励制定、实施社区建设、社会组织管理等标准，促进社会治理标准化；
政策表述与事项
-/
def check_8b345bf64c37_25 : Rule := ⟨"", [.encourage], .none, "制定、实施社区建设、社会组织管理等标准，促进社会治理标准化"⟩
theorem rule_8b345bf64c37_25 (e : Evidence) (cs : List Claim) :
    review check_8b345bf64c37_25 e cs = .matchesText ↔ applies check_8b345bf64c37_25 e cs :=
  matches_iff check_8b345bf64c37_25 e cs
example : tests check_8b345bf64c37_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第二十七条（节选）　鼓励制定、实施行政审批等政务服务标准，优化营商环境；
政策表述与事项
-/
def check_8b345bf64c37_27 : Rule := ⟨"", [.encourage], .none, "制定、实施行政审批等政务服务标准，优化营商环境"⟩
theorem rule_8b345bf64c37_27 (e : Evidence) (cs : List Claim) :
    review check_8b345bf64c37_27 e cs = .matchesText ↔ applies check_8b345bf64c37_27 e cs :=
  matches_iff check_8b345bf64c37_27 e cs
example : tests check_8b345bf64c37_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第二十八条（节选）　鼓励制定、实施家政服务标准，促进家政服务业标准化。
政策表述与事项
-/
def check_8b345bf64c37_28 : Rule := ⟨"", [.encourage], .none, "制定、实施家政服务标准，促进家政服务业标准化"⟩
theorem rule_8b345bf64c37_28 (e : Evidence) (cs : List Claim) :
    review check_8b345bf64c37_28 e cs = .matchesText ↔ applies check_8b345bf64c37_28 e cs :=
  matches_iff check_8b345bf64c37_28 e cs
example : tests check_8b345bf64c37_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第六条（节选）　鼓励通过政府购买服务等方式，推进水环境治理和保护的市场化运作。
政策表述与方式
-/
def check_91529792f64c_6 : Rule := ⟨"", [.encourage], .method "通过政府购买服务等方式", "推进水环境治理和保护的市场化运作"⟩
theorem rule_91529792f64c_6 (e : Evidence) (cs : List Claim) :
    review check_91529792f64c_6 e cs = .matchesText ↔ applies check_91529792f64c_6 e cs :=
  matches_iff check_91529792f64c_6 e cs
example : tests check_91529792f64c_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第七条（节选）　鼓励、引导公民、法人和其他组织以捐资、担任义务巡查员等方式，参与河湖治理管护。
政策表述与事项
-/
def check_4aee7ae41467_7 : Rule := ⟨"", [.encourage, .guide], .none, "公民、法人和其他组织以捐资、担任义务巡查员等方式，参与河湖治理管护"⟩
theorem rule_4aee7ae41467_7 (e : Evidence) (cs : List Claim) :
    review check_4aee7ae41467_7 e cs = .matchesText ↔ applies check_4aee7ae41467_7 e cs :=
  matches_iff check_4aee7ae41467_7 e cs
example : tests check_4aee7ae41467_7 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文节选
第六条（节选）　鼓励保险机构提供电梯安全综合保险产品，开展风险管理服务。
政策表述与事项
-/
def check_1fbe2c8d7213_6 : Rule := ⟨"", [.encourage], .none, "保险机构提供电梯安全综合保险产品，开展风险管理服务"⟩
theorem rule_1fbe2c8d7213_6 (e : Evidence) (cs : List Claim) :
    review check_1fbe2c8d7213_6 e cs = .matchesText ↔ applies check_1fbe2c8d7213_6 e cs :=
  matches_iff check_1fbe2c8d7213_6 e cs
example : tests check_1fbe2c8d7213_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
原文节选
第九条（节选）　鼓励和支持具有本地特色的优秀作品的创作、传播及其衍生产品开发，展示泰州学派、里下河文学、施耐庵、郑板桥、梅兰芳等文化标识。
政策表述与事项
-/
def check_d96ca45a26fa_9 : Rule := ⟨"", [.encourage, .support], .none, "具有本地特色的优秀作品的创作、传播及其衍生产品开发，展示泰州学派、里下河文学、施耐庵、郑板桥、梅兰芳等文化标识"⟩
theorem rule_d96ca45a26fa_9 (e : Evidence) (cs : List Claim) :
    review check_d96ca45a26fa_9 e cs = .matchesText ↔ applies check_d96ca45a26fa_9 e cs :=
  matches_iff check_d96ca45a26fa_9 e cs
example : tests check_d96ca45a26fa_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
原文节选
第十条（节选）　鼓励企业与高等学校、科研机构等联合开展技术研发和产品创新，形成符合市场需求的高价值专利，开发专利密集型产品。
政策表述与事项
-/
def check_d96ca45a26fa_10 : Rule := ⟨"", [.encourage], .none, "企业与高等学校、科研机构等联合开展技术研发和产品创新，形成符合市场需求的高价值专利，开发专利密集型产品"⟩
theorem rule_d96ca45a26fa_10 (e : Evidence) (cs : List Claim) :
    review check_d96ca45a26fa_10 e cs = .matchesText ↔ applies check_d96ca45a26fa_10 e cs :=
  matches_iff check_d96ca45a26fa_10 e cs
example : tests check_d96ca45a26fa_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
原文节选
第二十九条（节选）　鼓励和支持行业协会、商会以及专业市场举办者、产业开发区等依法成立知识产权调解组织，及时就地化解知识产权纠纷。
政策表述与事项
-/
def check_d96ca45a26fa_29 : Rule := ⟨"", [.encourage, .support], .none, "行业协会、商会以及专业市场举办者、产业开发区等依法成立知识产权调解组织，及时就地化解知识产权纠纷"⟩
theorem rule_d96ca45a26fa_29 (e : Evidence) (cs : List Claim) :
    review check_d96ca45a26fa_29 e cs = .matchesText ↔ applies check_d96ca45a26fa_29 e cs :=
  matches_iff check_d96ca45a26fa_29 e cs
example : tests check_d96ca45a26fa_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰州市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
原文节选
第三十四条（节选）　鼓励和支持知识产权代理、运营、评估、法律、信息、咨询等服务机构发展，推进知识产权服务机构品牌建设，提升与产业发展方向、企业创新需求相匹配的服务能力。
政策表述与事项
-/
def check_d96ca45a26fa_34 : Rule := ⟨"", [.encourage, .support], .none, "知识产权代理、运营、评估、法律、信息、咨询等服务机构发展，推进知识产权服务机构品牌建设，提升与产业发展方向、企业创新需求相匹配的服务能力"⟩
theorem rule_d96ca45a26fa_34 (e : Evidence) (cs : List Claim) :
    review check_d96ca45a26fa_34 e cs = .matchesText ↔ applies check_d96ca45a26fa_34 e cs :=
  matches_iff check_d96ca45a26fa_34 e cs
example : tests check_d96ca45a26fa_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
