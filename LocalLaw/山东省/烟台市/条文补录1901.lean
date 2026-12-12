import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《烟台市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a5f6acd25d0
原文节选
第十一条（节选）　鼓励金融机构优化信贷审批流程，提高贷款审批效率。
政策表述与事项
-/
def check_8fb5e13079f6_11 : Rule := ⟨"", [.encourage], .none, "金融机构优化信贷审批流程，提高贷款审批效率"⟩
theorem rule_8fb5e13079f6_11 (e : Evidence) (cs : List Claim) :
    review check_8fb5e13079f6_11 e cs = .matchesText ↔ applies check_8fb5e13079f6_11 e cs :=
  matches_iff check_8fb5e13079f6_11 e cs
example : tests check_8fb5e13079f6_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第十七条（节选）　鼓励既有停车场通过技术改造，安装电动汽车公用充电基础设施。
政策表述与事项
-/
def check_1bd7a1e7e2e0_17 : Rule := ⟨"", [.encourage], .none, "既有停车场通过技术改造，安装电动汽车公用充电基础设施"⟩
theorem rule_1bd7a1e7e2e0_17 (e : Evidence) (cs : List Claim) :
    review check_1bd7a1e7e2e0_17 e cs = .matchesText ↔ applies check_1bd7a1e7e2e0_17 e cs :=
  matches_iff check_1bd7a1e7e2e0_17 e cs
example : tests check_1bd7a1e7e2e0_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第三十条（节选）　鼓励公共停车场的经营者或者管理者通过ETC无感支付、手机终端自助缴费等方式，方便停车人缴费，提高出场效率。
政策表述与事项
-/
def check_1bd7a1e7e2e0_30 : Rule := ⟨"", [.encourage], .none, "公共停车场的经营者或者管理者通过ETC无感支付、手机终端自助缴费等方式，方便停车人缴费，提高出场效率"⟩
theorem rule_1bd7a1e7e2e0_30 (e : Evidence) (cs : List Claim) :
    review check_1bd7a1e7e2e0_30 e cs = .matchesText ↔ applies check_1bd7a1e7e2e0_30 e cs :=
  matches_iff check_1bd7a1e7e2e0_30 e cs
example : tests check_1bd7a1e7e2e0_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第十八条（节选）　鼓励和支持国家机关、企事业单位、人民团体和社会组织结合自身条件和实际需要，通过设置图书馆、阅览室、报刊架、电子阅报栏（屏）等，开展多种形式的全民阅读活动。
政策表述与事项
-/
def check_0c6c2b6f14c4_18 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企事业单位、人民团体和社会组织结合自身条件和实际需要，通过设置图书馆、阅览室、报刊架、电子阅报栏（屏）等，开展多种形式的全民阅读活动"⟩
theorem rule_0c6c2b6f14c4_18 (e : Evidence) (cs : List Claim) :
    review check_0c6c2b6f14c4_18 e cs = .matchesText ↔ applies check_0c6c2b6f14c4_18 e cs :=
  matches_iff check_0c6c2b6f14c4_18 e cs
example : tests check_0c6c2b6f14c4_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第十九条（节选）　鼓励和支持车站、机场、城市广场、公园、商场、宾馆、酒店等场所的经营单位设置报刊栏、报刊架、自助阅读设施等，免费向社会公众提供阅读服务。
政策表述与事项
-/
def check_0c6c2b6f14c4_19 : Rule := ⟨"", [.encourage, .support], .none, "车站、机场、城市广场、公园、商场、宾馆、酒店等场所的经营单位设置报刊栏、报刊架、自助阅读设施等，免费向社会公众提供阅读服务"⟩
theorem rule_0c6c2b6f14c4_19 (e : Evidence) (cs : List Claim) :
    review check_0c6c2b6f14c4_19 e cs = .matchesText ↔ applies check_0c6c2b6f14c4_19 e cs :=
  matches_iff check_0c6c2b6f14c4_19 e cs
example : tests check_0c6c2b6f14c4_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第二十八条（节选）　鼓励和支持对烟台地域文化的发掘整理，创作反映烟台地域特色的作品，讲好烟台故事，为全民阅读提供优质阅读内容。
政策表述与事项
-/
def check_0c6c2b6f14c4_28 : Rule := ⟨"", [.encourage, .support], .none, "对烟台地域文化的发掘整理，创作反映烟台地域特色的作品，讲好烟台故事，为全民阅读提供优质阅读内容"⟩
theorem rule_0c6c2b6f14c4_28 (e : Evidence) (cs : List Claim) :
    review check_0c6c2b6f14c4_28 e cs = .matchesText ↔ applies check_0c6c2b6f14c4_28 e cs :=
  matches_iff check_0c6c2b6f14c4_28 e cs
example : tests check_0c6c2b6f14c4_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第三十一条（节选）　鼓励学校、全民阅读设施管理单位和全民阅读推广人对其进行阅读指导和服务，解决其阅读方面的特殊困难。
政策表述与事项
-/
def check_0c6c2b6f14c4_31 : Rule := ⟨"", [.encourage], .none, "学校、全民阅读设施管理单位和全民阅读推广人对其进行阅读指导和服务，解决其阅读方面的特殊困难"⟩
theorem rule_0c6c2b6f14c4_31 (e : Evidence) (cs : List Claim) :
    review check_0c6c2b6f14c4_31 e cs = .matchesText ↔ applies check_0c6c2b6f14c4_31 e cs :=
  matches_iff check_0c6c2b6f14c4_31 e cs
example : tests check_0c6c2b6f14c4_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第三十五条（节选）　鼓励社会资本投入全民阅读服务，拓宽全民阅读服务资金来源渠道。
政策表述与事项
-/
def check_0c6c2b6f14c4_35 : Rule := ⟨"", [.encourage], .none, "社会资本投入全民阅读服务，拓宽全民阅读服务资金来源渠道"⟩
theorem rule_0c6c2b6f14c4_35 (e : Evidence) (cs : List Claim) :
    review check_0c6c2b6f14c4_35 e cs = .matchesText ↔ applies check_0c6c2b6f14c4_35 e cs :=
  matches_iff check_0c6c2b6f14c4_35 e cs
example : tests check_0c6c2b6f14c4_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第二十一条（节选）　鼓励医疗机构、养老服务组织、物业服务人、家政服务企业以及其他社会组织和个人，提供居家社区养老服务。
政策表述与事项
-/
def check_bd1639866ec0_21 : Rule := ⟨"", [.encourage], .none, "医疗机构、养老服务组织、物业服务人、家政服务企业以及其他社会组织和个人，提供居家社区养老服务"⟩
theorem rule_bd1639866ec0_21 (e : Evidence) (cs : List Claim) :
    review check_bd1639866ec0_21 e cs = .matchesText ↔ applies check_bd1639866ec0_21 e cs :=
  matches_iff check_bd1639866ec0_21 e cs
example : tests check_bd1639866ec0_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第二十二条（节选）　鼓励、支持发展邻里互助、亲友相助、志愿服务等互助养老服务模式，提倡健康老年人帮助高龄、失能、独居、空巢、留守、重病、计划生育特殊家庭等老年人。
政策表述与事项
-/
def check_bd1639866ec0_22 : Rule := ⟨"", [.encourage, .support], .none, "发展邻里互助、亲友相助、志愿服务等互助养老服务模式，提倡健康老年人帮助高龄、失能、独居、空巢、留守、重病、计划生育特殊家庭等老年人"⟩
theorem rule_bd1639866ec0_22 (e : Evidence) (cs : List Claim) :
    review check_bd1639866ec0_22 e cs = .matchesText ↔ applies check_bd1639866ec0_22 e cs :=
  matches_iff check_bd1639866ec0_22 e cs
example : tests check_bd1639866ec0_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第二十三条（节选）　鼓励社会力量举办多层次、多类型养老机构，为老年人提供多样化服务。
政策表述与事项
-/
def check_bd1639866ec0_23 : Rule := ⟨"", [.encourage], .none, "社会力量举办多层次、多类型养老机构，为老年人提供多样化服务"⟩
theorem rule_bd1639866ec0_23 (e : Evidence) (cs : List Claim) :
    review check_bd1639866ec0_23 e cs = .matchesText ↔ applies check_bd1639866ec0_23 e cs :=
  matches_iff check_bd1639866ec0_23 e cs
example : tests check_bd1639866ec0_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第四十六条（节选）　鼓励、支持普通高等学校、职业院校和专业培训机构开设老年医学、康复护理、社会工作等养老服务相关专业或者培训项目，在养老机构、医疗机构设立实习实训基地，培养养老服务专业人才。
政策表述与事项
-/
def check_bd1639866ec0_46 : Rule := ⟨"", [.encourage, .support], .none, "普通高等学校、职业院校和专业培训机构开设老年医学、康复护理、社会工作等养老服务相关专业或者培训项目，在养老机构、医疗机构设立实习实训基地，培养养老服务专业人才"⟩
theorem rule_bd1639866ec0_46 (e : Evidence) (cs : List Claim) :
    review check_bd1639866ec0_46 e cs = .matchesText ↔ applies check_bd1639866ec0_46 e cs :=
  matches_iff check_bd1639866ec0_46 e cs
example : tests check_bd1639866ec0_46 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第四十九条（节选）　鼓励商业保险机构开发适合老年人实际需求的健康保险、意外伤害保险和护理保险等产品，满足个人和家庭个性化、差异化养老保障需求。
政策表述与事项
-/
def check_bd1639866ec0_49 : Rule := ⟨"", [.encourage], .none, "商业保险机构开发适合老年人实际需求的健康保险、意外伤害保险和护理保险等产品，满足个人和家庭个性化、差异化养老保障需求"⟩
theorem rule_bd1639866ec0_49 (e : Evidence) (cs : List Claim) :
    review check_bd1639866ec0_49 e cs = .matchesText ↔ applies check_bd1639866ec0_49 e cs :=
  matches_iff check_bd1639866ec0_49 e cs
example : tests check_bd1639866ec0_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第五十条（节选）　鼓励、支持社会力量创新养老服务模式，开发和推广智慧养老服务平台，充分运用互联网、物联网、云计算、大数据等技术，集成市场和社会资源、促进供需对接，为老年人提供紧急援助、健康医疗、服务预约、安全监测等服务。
政策表述与事项
-/
def check_bd1639866ec0_50 : Rule := ⟨"", [.encourage, .support], .none, "社会力量创新养老服务模式，开发和推广智慧养老服务平台，充分运用互联网、物联网、云计算、大数据等技术，集成市场和社会资源、促进供需对接，为老年人提供紧急援助、健康医疗、服务预约、安全监测等服务"⟩
theorem rule_bd1639866ec0_50 (e : Evidence) (cs : List Claim) :
    review check_bd1639866ec0_50 e cs = .matchesText ↔ applies check_bd1639866ec0_50 e cs :=
  matches_iff check_bd1639866ec0_50 e cs
example : tests check_bd1639866ec0_50 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第五十八条（节选）　支持养老服务组织及其从业人员建立养老服务行业协会，开展服务行为监督，健全行业自律规范，推动行业诚信体系建设，提升养老服务质量。
政策表述与事项
-/
def check_bd1639866ec0_58 : Rule := ⟨"", [.support], .none, "养老服务组织及其从业人员建立养老服务行业协会，开展服务行为监督，健全行业自律规范，推动行业诚信体系建设，提升养老服务质量"⟩
theorem rule_bd1639866ec0_58 (e : Evidence) (cs : List Claim) :
    review check_bd1639866ec0_58 e cs = .matchesText ↔ applies check_bd1639866ec0_58 e cs :=
  matches_iff check_bd1639866ec0_58 e cs
example : tests check_bd1639866ec0_58 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第五十八条（节选）　支持高等院校、职业院校加强数字经济研究，开设数字经济相关专业和课程，加强数字专业人才的自主培养。
政策表述与事项
-/
def check_2e22afbcfe0a_58 : Rule := ⟨"", [.support], .none, "高等院校、职业院校加强数字经济研究，开设数字经济相关专业和课程，加强数字专业人才的自主培养"⟩
theorem rule_2e22afbcfe0a_58 (e : Evidence) (cs : List Claim) :
    review check_2e22afbcfe0a_58 e cs = .matchesText ↔ applies check_2e22afbcfe0a_58 e cs :=
  matches_iff check_2e22afbcfe0a_58 e cs
example : tests check_2e22afbcfe0a_58 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第六十条（节选）　鼓励拓展数字经济领域区域协作和国际交流，搭建会展、论坛、商贸、赛事、培训等合作平台，在数据流动、数字服务市场开放、数字产品安全认证等领域实现互惠互利、合作共赢。
政策表述与事项
-/
def check_2e22afbcfe0a_60 : Rule := ⟨"", [.encourage], .none, "拓展数字经济领域区域协作和国际交流，搭建会展、论坛、商贸、赛事、培训等合作平台，在数据流动、数字服务市场开放、数字产品安全认证等领域实现互惠互利、合作共赢"⟩
theorem rule_2e22afbcfe0a_60 (e : Evidence) (cs : List Claim) :
    review check_2e22afbcfe0a_60 e cs = .matchesText ↔ applies check_2e22afbcfe0a_60 e cs :=
  matches_iff check_2e22afbcfe0a_60 e cs
example : tests check_2e22afbcfe0a_60 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第二十八条（节选）　鼓励和支持扶贫、济困、扶老、救孤、恤病、助残、优抚、赈灾、助学和环保等慈善公益活动，依法保护慈善公益活动当事人的合法权益。
政策表述与事项
-/
def check_b4325cb4e769_28 : Rule := ⟨"", [.encourage, .support], .none, "扶贫、济困、扶老、救孤、恤病、助残、优抚、赈灾、助学和环保等慈善公益活动，依法保护慈善公益活动当事人的合法权益"⟩
theorem rule_b4325cb4e769_28 (e : Evidence) (cs : List Claim) :
    review check_b4325cb4e769_28 e cs = .matchesText ↔ applies check_b4325cb4e769_28 e cs :=
  matches_iff check_b4325cb4e769_28 e cs
example : tests check_b4325cb4e769_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第三十一条（节选）　鼓励全社会关爱空巢老人、失独家庭，留守儿童、残疾人等社会群体。
政策表述与事项
-/
def check_b4325cb4e769_31 : Rule := ⟨"", [.encourage], .none, "全社会关爱空巢老人、失独家庭，留守儿童、残疾人等社会群体"⟩
theorem rule_b4325cb4e769_31 (e : Evidence) (cs : List Claim) :
    review check_b4325cb4e769_31 e cs = .matchesText ↔ applies check_b4325cb4e769_31 e cs :=
  matches_iff check_b4325cb4e769_31 e cs
example : tests check_b4325cb4e769_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第三十六条（节选）　鼓励机场、车站、商场、医疗卫生机构等公共场所配备独立的母婴室，为老年人、残疾人、儿童等群体配建更为安全便利的通行、卫生设施。
政策表述与事项
-/
def check_b4325cb4e769_36 : Rule := ⟨"", [.encourage], .none, "机场、车站、商场、医疗卫生机构等公共场所配备独立的母婴室，为老年人、残疾人、儿童等群体配建更为安全便利的通行、卫生设施"⟩
theorem rule_b4325cb4e769_36 (e : Evidence) (cs : List Claim) :
    review check_b4325cb4e769_36 e cs = .matchesText ↔ applies check_b4325cb4e769_36 e cs :=
  matches_iff check_b4325cb4e769_36 e cs
example : tests check_b4325cb4e769_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第十六条（节选）　鼓励科学技术研究开发机构、高等学校、企业和其他组织建立概念验证中心、中试熟化平台、技术转移机构等载体，为科技成果转化提供技术概念验证、商业化开发、投产前试验、试生产等服务。
政策表述与事项
-/
def check_fe5095ff7cc8_16 : Rule := ⟨"", [.encourage], .none, "科学技术研究开发机构、高等学校、企业和其他组织建立概念验证中心、中试熟化平台、技术转移机构等载体，为科技成果转化提供技术概念验证、商业化开发、投产前试验、试生产等服务"⟩
theorem rule_fe5095ff7cc8_16 (e : Evidence) (cs : List Claim) :
    review check_fe5095ff7cc8_16 e cs = .matchesText ↔ applies check_fe5095ff7cc8_16 e cs :=
  matches_iff check_fe5095ff7cc8_16 e cs
example : tests check_fe5095ff7cc8_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第四十二条（节选）　鼓励企业与科学技术研究开发机构、高等学校建立科技人才双向流动机制，畅通科技人才双向流动渠道。
政策表述与事项
-/
def check_fe5095ff7cc8_42 : Rule := ⟨"", [.encourage], .none, "企业与科学技术研究开发机构、高等学校建立科技人才双向流动机制，畅通科技人才双向流动渠道"⟩
theorem rule_fe5095ff7cc8_42 (e : Evidence) (cs : List Claim) :
    review check_fe5095ff7cc8_42 e cs = .matchesText ↔ applies check_fe5095ff7cc8_42 e cs :=
  matches_iff check_fe5095ff7cc8_42 e cs
example : tests check_fe5095ff7cc8_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第五十五条（节选）　鼓励保险机构开发保险品种，为科技型企业在产品研发、自主创新、成果转化、数据安全以及首台（套）装备、首批次材料、首版次软件创新产品的推广应用和知识产权保护等方面提供保险服务。
政策表述与事项
-/
def check_fe5095ff7cc8_55 : Rule := ⟨"", [.encourage], .none, "保险机构开发保险品种，为科技型企业在产品研发、自主创新、成果转化、数据安全以及首台（套）装备、首批次材料、首版次软件创新产品的推广应用和知识产权保护等方面提供保险服务"⟩
theorem rule_fe5095ff7cc8_55 (e : Evidence) (cs : List Claim) :
    review check_fe5095ff7cc8_55 e cs = .matchesText ↔ applies check_fe5095ff7cc8_55 e cs :=
  matches_iff check_fe5095ff7cc8_55 e cs
example : tests check_fe5095ff7cc8_55 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台市芝罘岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e
原文节选
第十三条（节选）　支持岛上企事业单位和其他生产经营者，依照有关规定转产、搬迁、关闭。
政策表述与事项
-/
def check_80597f13aeed_13 : Rule := ⟨"", [.support], .none, "岛上企事业单位和其他生产经营者，依照有关规定转产、搬迁、关闭"⟩
theorem rule_80597f13aeed_13 (e : Evidence) (cs : List Claim) :
    review check_80597f13aeed_13 e cs = .matchesText ↔ applies check_80597f13aeed_13 e cs :=
  matches_iff check_80597f13aeed_13 e cs
example : tests check_80597f13aeed_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b
原文节选
第十一条（节选）　鼓励和支持烟台葡萄酒生产者加大科技投入和产品研发，不断提升烟台葡萄酒品质。
政策表述与事项
-/
def check_20a4169b798d_11 : Rule := ⟨"", [.encourage, .support], .none, "烟台葡萄酒生产者加大科技投入和产品研发，不断提升烟台葡萄酒品质"⟩
theorem rule_20a4169b798d_11 (e : Evidence) (cs : List Claim) :
    review check_20a4169b798d_11 e cs = .matchesText ↔ applies check_20a4169b798d_11 e cs :=
  matches_iff check_20a4169b798d_11 e cs
example : tests check_20a4169b798d_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《烟台葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b
原文节选
第十八条（节选）　鼓励和支持开展烟台葡萄酒休闲旅游，提高烟台葡萄酒的知名度和影响力。
政策表述与事项
-/
def check_20a4169b798d_18 : Rule := ⟨"", [.encourage, .support], .none, "开展烟台葡萄酒休闲旅游，提高烟台葡萄酒的知名度和影响力"⟩
theorem rule_20a4169b798d_18 (e : Evidence) (cs : List Claim) :
    review check_20a4169b798d_18 e cs = .matchesText ↔ applies check_20a4169b798d_18 e cs :=
  matches_iff check_20a4169b798d_18 e cs
example : tests check_20a4169b798d_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
