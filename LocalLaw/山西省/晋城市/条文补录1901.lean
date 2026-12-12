import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第十七条（节选）　鼓励、引导和支持发展观光农业、休闲农业、创意农业、家庭农场等乡村旅游业态，开发乡村旅游精品线路。
政策表述与事项
-/
def check_97b272618250_17 : Rule := ⟨"", [.encourage, .guide, .support], .none, "发展观光农业、休闲农业、创意农业、家庭农场等乡村旅游业态，开发乡村旅游精品线路"⟩
theorem rule_97b272618250_17 (e : Evidence) (cs : List Claim) :
    review check_97b272618250_17 e cs = .matchesText ↔ applies check_97b272618250_17 e cs :=
  matches_iff check_97b272618250_17 e cs
example : tests check_97b272618250_17 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第十八条（节选）　鼓励和支持有条件的景区、旅游度假区、公共场馆、传统商圈等开展夜间旅游，利用夜间景观、商业综合体、剧院剧场、特色餐饮等优势要素，丰富夜间旅游业态和产品供给，培育夜间文化和旅游消费集聚区。
政策表述与资格
-/
def check_97b272618250_18 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "景区、旅游度假区、公共场馆、传统商圈等开展夜间旅游，利用夜间景观、商业综合体、剧院剧场、特色餐饮等优势要素，丰富夜间旅游业态和产品供给，培育夜间文化和旅游消费集聚区"⟩
theorem rule_97b272618250_18 (e : Evidence) (cs : List Claim) :
    review check_97b272618250_18 e cs = .matchesText ↔ applies check_97b272618250_18 e cs :=
  matches_iff check_97b272618250_18 e cs
example : tests check_97b272618250_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第十九条（节选）　鼓励和支持依法利用馆藏文物、古堡古村、石窟寺等文物资源开发文物旅游产品，创建文物保护利用示范区。
政策表述与事项
-/
def check_97b272618250_19 : Rule := ⟨"", [.encourage, .support], .none, "依法利用馆藏文物、古堡古村、石窟寺等文物资源开发文物旅游产品，创建文物保护利用示范区"⟩
theorem rule_97b272618250_19 (e : Evidence) (cs : List Claim) :
    review check_97b272618250_19 e cs = .matchesText ↔ applies check_97b272618250_19 e cs :=
  matches_iff check_97b272618250_19 e cs
example : tests check_97b272618250_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第二十条（节选）　鼓励和支持非物质文化遗产与景区、度假区、休闲街区、文化产业园区等融合发展，开发具有地方特色的非遗旅游业态和旅游商品。
政策表述与事项
-/
def check_97b272618250_20 : Rule := ⟨"", [.encourage, .support], .none, "非物质文化遗产与景区、度假区、休闲街区、文化产业园区等融合发展，开发具有地方特色的非遗旅游业态和旅游商品"⟩
theorem rule_97b272618250_20 (e : Evidence) (cs : List Claim) :
    review check_97b272618250_20 e cs = .matchesText ↔ applies check_97b272618250_20 e cs :=
  matches_iff check_97b272618250_20 e cs
example : tests check_97b272618250_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第二十三条（节选）　鼓励和支持利用水域资源、山地资源、地热资源、中医药资源等，开发科普研学、低空飞行、温泉疗养、冰雪娱乐、徒步穿越等旅游产品。
政策表述与事项
-/
def check_97b272618250_23 : Rule := ⟨"", [.encourage, .support], .none, "利用水域资源、山地资源、地热资源、中医药资源等，开发科普研学、低空飞行、温泉疗养、冰雪娱乐、徒步穿越等旅游产品"⟩
theorem rule_97b272618250_23 (e : Evidence) (cs : List Claim) :
    review check_97b272618250_23 e cs = .matchesText ↔ applies check_97b272618250_23 e cs :=
  matches_iff check_97b272618250_23 e cs
example : tests check_97b272618250_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第二十四条（节选）　鼓励和支持依托全国康养产业大会永久会址、海峡两岸神农炎帝文化等资源优势，举办博览交易、体育赛事、科技交流、文化节庆等活动，促进会展旅游发展。
政策表述与事项
-/
def check_97b272618250_24 : Rule := ⟨"", [.encourage, .support], .none, "依托全国康养产业大会永久会址、海峡两岸神农炎帝文化等资源优势，举办博览交易、体育赛事、科技交流、文化节庆等活动，促进会展旅游发展"⟩
theorem rule_97b272618250_24 (e : Evidence) (cs : List Claim) :
    review check_97b272618250_24 e cs = .matchesText ↔ applies check_97b272618250_24 e cs :=
  matches_iff check_97b272618250_24 e cs
example : tests check_97b272618250_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第二十五条（节选）　鼓励和支持依托地方文化元素，挖掘具有地方特色的优秀民间故事，开发文化旅游演艺产品。
政策表述与事项
-/
def check_97b272618250_25 : Rule := ⟨"", [.encourage, .support], .none, "依托地方文化元素，挖掘具有地方特色的优秀民间故事，开发文化旅游演艺产品"⟩
theorem rule_97b272618250_25 (e : Evidence) (cs : List Claim) :
    review check_97b272618250_25 e cs = .matchesText ↔ applies check_97b272618250_25 e cs :=
  matches_iff check_97b272618250_25 e cs
example : tests check_97b272618250_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第二十九条（节选）　鼓励和支持城乡居民从事民宿经营，提升民宿创意设计和服务水平，打造特色旅游民宿品牌。
政策表述与事项
-/
def check_97b272618250_29 : Rule := ⟨"", [.encourage, .support], .none, "城乡居民从事民宿经营，提升民宿创意设计和服务水平，打造特色旅游民宿品牌"⟩
theorem rule_97b272618250_29 (e : Evidence) (cs : List Claim) :
    review check_97b272618250_29 e cs = .matchesText ↔ applies check_97b272618250_29 e cs :=
  matches_iff check_97b272618250_29 e cs
example : tests check_97b272618250_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第七条（节选）　鼓励和支持公共交通运营采用新技术、新设备，推广使用高效能、低排放、新能源和配置无障碍设施的车辆。
政策表述与事项
-/
def check_efc1c5e5ae5d_7 : Rule := ⟨"", [.encourage, .support], .none, "公共交通运营采用新技术、新设备，推广使用高效能、低排放、新能源和配置无障碍设施的车辆"⟩
theorem rule_efc1c5e5ae5d_7 (e : Evidence) (cs : List Claim) :
    review check_efc1c5e5ae5d_7 e cs = .matchesText ↔ applies check_efc1c5e5ae5d_7 e cs :=
  matches_iff check_efc1c5e5ae5d_7 e cs
example : tests check_efc1c5e5ae5d_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第八条（节选）　鼓励、支持和引导社会资本参与公共交通设施的建设和运营，实现公共交通经营主体的多元化和市场运营的有序竞争。
政策表述与事项
-/
def check_efc1c5e5ae5d_8 : Rule := ⟨"", [.encourage, .support, .guide], .none, "社会资本参与公共交通设施的建设和运营，实现公共交通经营主体的多元化和市场运营的有序竞争"⟩
theorem rule_efc1c5e5ae5d_8 (e : Evidence) (cs : List Claim) :
    review check_efc1c5e5ae5d_8 e cs = .matchesText ↔ applies check_efc1c5e5ae5d_8 e cs :=
  matches_iff check_efc1c5e5ae5d_8 e cs
example : tests check_efc1c5e5ae5d_8 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第四十二条（节选）　鼓励和支持房地产企业开发建设康养项目，在新建房地产项目中试点配建一定比例的养老公寓。
政策表述与事项
-/
def check_63739f6a5d7f_42 : Rule := ⟨"", [.encourage, .support], .none, "房地产企业开发建设康养项目，在新建房地产项目中试点配建一定比例的养老公寓"⟩
theorem rule_63739f6a5d7f_42 (e : Evidence) (cs : List Claim) :
    review check_63739f6a5d7f_42 e cs = .matchesText ↔ applies check_63739f6a5d7f_42 e cs :=
  matches_iff check_63739f6a5d7f_42 e cs
example : tests check_63739f6a5d7f_42 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第五十二条（节选）　鼓励开办各类老年学校，发展社区老年教育。
政策表述与事项
-/
def check_63739f6a5d7f_52 : Rule := ⟨"", [.encourage], .none, "开办各类老年学校，发展社区老年教育"⟩
theorem rule_63739f6a5d7f_52 (e : Evidence) (cs : List Claim) :
    review check_63739f6a5d7f_52 e cs = .matchesText ↔ applies check_63739f6a5d7f_52 e cs :=
  matches_iff check_63739f6a5d7f_52 e cs
example : tests check_63739f6a5d7f_52 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第十五条（节选）　鼓励和引导执业医师首选基层医疗卫生机构从事多点执业。
政策表述与事项
-/
def check_e566fd6e885a_15 : Rule := ⟨"", [.encourage, .guide], .none, "执业医师首选基层医疗卫生机构从事多点执业"⟩
theorem rule_e566fd6e885a_15 (e : Evidence) (cs : List Claim) :
    review check_e566fd6e885a_15 e cs = .matchesText ↔ applies check_e566fd6e885a_15 e cs :=
  matches_iff check_e566fd6e885a_15 e cs
example : tests check_e566fd6e885a_15 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第十六条（节选）　鼓励和引导二级以上公立医院专家在基层医疗卫生机构任职、定期开设专家门诊、开展业务指导、培训。
政策表述与事项
-/
def check_e566fd6e885a_16 : Rule := ⟨"", [.encourage, .guide], .none, "二级以上公立医院专家在基层医疗卫生机构任职、定期开设专家门诊、开展业务指导、培训"⟩
theorem rule_e566fd6e885a_16 (e : Evidence) (cs : List Claim) :
    review check_e566fd6e885a_16 e cs = .matchesText ↔ applies check_e566fd6e885a_16 e cs :=
  matches_iff check_e566fd6e885a_16 e cs
example : tests check_e566fd6e885a_16 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文节选
第十五条（节选）　鼓励开展慈善公益事业、志愿服务活动，实施见义勇为、献血捐献、紧急救护等行为。
政策表述与事项
-/
def check_e810d1c5a589_15 : Rule := ⟨"", [.encourage], .none, "开展慈善公益事业、志愿服务活动，实施见义勇为、献血捐献、紧急救护等行为"⟩
theorem rule_e810d1c5a589_15 (e : Evidence) (cs : List Claim) :
    review check_e810d1c5a589_15 e cs = .matchesText ↔ applies check_e810d1c5a589_15 e cs :=
  matches_iff check_e810d1c5a589_15 e cs
example : tests check_e810d1c5a589_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文节选
第十六条（节选）　鼓励国家机关、企业事业单位、基层自治组织和社会团体利用本单位场所、设施设立爱心服务点，为环卫工人和其他从事户外工作等需要帮助的人员提供便利服务。
政策表述与事项
-/
def check_e810d1c5a589_16 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位、基层自治组织和社会团体利用本单位场所、设施设立爱心服务点，为环卫工人和其他从事户外工作等需要帮助的人员提供便利服务"⟩
theorem rule_e810d1c5a589_16 (e : Evidence) (cs : List Claim) :
    review check_e810d1c5a589_16 e cs = .matchesText ↔ applies check_e810d1c5a589_16 e cs :=
  matches_iff check_e810d1c5a589_16 e cs
example : tests check_e810d1c5a589_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第二十二条（节选）　鼓励多村共建、共享基础设施和公共服务设施，节约集约利用土地、资金等资源。
政策表述与事项
-/
def check_f1fafba5e8d3_22 : Rule := ⟨"", [.encourage], .none, "多村共建、共享基础设施和公共服务设施，节约集约利用土地、资金等资源"⟩
theorem rule_f1fafba5e8d3_22 (e : Evidence) (cs : List Claim) :
    review check_f1fafba5e8d3_22 e cs = .matchesText ↔ applies check_f1fafba5e8d3_22 e cs :=
  matches_iff check_f1fafba5e8d3_22 e cs
example : tests check_f1fafba5e8d3_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第三十二条（节选）　鼓励农村集体经济组织结合当地资源禀赋，探索资源开发、土地经营、实体带动、服务创收、资产收益等发展模式。
政策表述与事项
-/
def check_f1fafba5e8d3_32 : Rule := ⟨"", [.encourage], .none, "农村集体经济组织结合当地资源禀赋，探索资源开发、土地经营、实体带动、服务创收、资产收益等发展模式"⟩
theorem rule_f1fafba5e8d3_32 (e : Evidence) (cs : List Claim) :
    review check_f1fafba5e8d3_32 e cs = .matchesText ↔ applies check_f1fafba5e8d3_32 e cs :=
  matches_iff check_f1fafba5e8d3_32 e cs
example : tests check_f1fafba5e8d3_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第三十三条（节选）　鼓励挖掘当地传统文化价值、推动优秀传统文化遗产的保护、开发与合理利用，保护特色文化村落，发展特色文化产业。
政策表述与事项
-/
def check_f1fafba5e8d3_33 : Rule := ⟨"", [.encourage], .none, "挖掘当地传统文化价值、推动优秀传统文化遗产的保护、开发与合理利用，保护特色文化村落，发展特色文化产业"⟩
theorem rule_f1fafba5e8d3_33 (e : Evidence) (cs : List Claim) :
    review check_f1fafba5e8d3_33 e cs = .matchesText ↔ applies check_f1fafba5e8d3_33 e cs :=
  matches_iff check_f1fafba5e8d3_33 e cs
example : tests check_f1fafba5e8d3_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
原文节选
第七条（节选）　支持民宿行业协会发挥行业自律和专业服务功能，为会员提供信息咨询、产品推广、培训交流、争议协调等服务，维护会员合法权益；
政策表述与事项
-/
def check_2f93ba61a67d_7 : Rule := ⟨"", [.support], .none, "民宿行业协会发挥行业自律和专业服务功能，为会员提供信息咨询、产品推广、培训交流、争议协调等服务，维护会员合法权益"⟩
theorem rule_2f93ba61a67d_7 (e : Evidence) (cs : List Claim) :
    review check_2f93ba61a67d_7 e cs = .matchesText ↔ applies check_2f93ba61a67d_7 e cs :=
  matches_iff check_2f93ba61a67d_7 e cs
example : tests check_2f93ba61a67d_7 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
原文节选
第十二条（节选）　鼓励和支持在太行一号旅游公路沿线、景区周边、旅游度假区等生态环境良好、人文特色鲜明的地区，建设民宿集群，促进民宿业与相关产业融合发展。
政策表述与事项
-/
def check_2f93ba61a67d_12 : Rule := ⟨"", [.encourage, .support], .none, "在太行一号旅游公路沿线、景区周边、旅游度假区等生态环境良好、人文特色鲜明的地区，建设民宿集群，促进民宿业与相关产业融合发展"⟩
theorem rule_2f93ba61a67d_12 (e : Evidence) (cs : List Claim) :
    review check_2f93ba61a67d_12 e cs = .matchesText ↔ applies check_2f93ba61a67d_12 e cs :=
  matches_iff check_2f93ba61a67d_12 e cs
example : tests check_2f93ba61a67d_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
原文节选
第十三条（节选）　鼓励农村集体经济组织、农户、具有专业化经营能力的经济组织等，采用自营、租赁、联营、入股等方式，参与民宿建设和经营。
政策表述与事项
-/
def check_2f93ba61a67d_13 : Rule := ⟨"", [.encourage], .none, "农村集体经济组织、农户、具有专业化经营能力的经济组织等，采用自营、租赁、联营、入股等方式，参与民宿建设和经营"⟩
theorem rule_2f93ba61a67d_13 (e : Evidence) (cs : List Claim) :
    review check_2f93ba61a67d_13 e cs = .matchesText ↔ applies check_2f93ba61a67d_13 e cs :=
  matches_iff check_2f93ba61a67d_13 e cs
example : tests check_2f93ba61a67d_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第二十条（节选）　鼓励依托沁河流域特有资源，发展古堡文化等具有地方特色的旅游业。
政策表述与事项
-/
def check_597826c4111f_20 : Rule := ⟨"", [.encourage], .none, "依托沁河流域特有资源，发展古堡文化等具有地方特色的旅游业"⟩
theorem rule_597826c4111f_20 (e : Evidence) (cs : List Claim) :
    review check_597826c4111f_20 e cs = .matchesText ↔ applies check_597826c4111f_20 e cs :=
  matches_iff check_597826c4111f_20 e cs
example : tests check_597826c4111f_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第三条（节选）　鼓励和支持在业主委员会、物业管理委员会、物业服务人中建立党的基层组织，开展党的活动，发挥党建引领作用。
政策表述与事项
-/
def check_c1de956f4ed7_3 : Rule := ⟨"", [.encourage, .support], .none, "在业主委员会、物业管理委员会、物业服务人中建立党的基层组织，开展党的活动，发挥党建引领作用"⟩
theorem rule_c1de956f4ed7_3 (e : Evidence) (cs : List Claim) :
    review check_c1de956f4ed7_3 e cs = .matchesText ↔ applies check_c1de956f4ed7_3 e cs :=
  matches_iff check_c1de956f4ed7_3 e cs
example : tests check_c1de956f4ed7_3 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第九条（节选）　鼓励物业服务人运用物联网、云计算、大数据和人工智能等技术，建设物业服务平台，依法依规与相关部门实现数据共享应用，提升物业服务水平。
政策表述与事项
-/
def check_c1de956f4ed7_9 : Rule := ⟨"", [.encourage], .none, "物业服务人运用物联网、云计算、大数据和人工智能等技术，建设物业服务平台，依法依规与相关部门实现数据共享应用，提升物业服务水平"⟩
theorem rule_c1de956f4ed7_9 (e : Evidence) (cs : List Claim) :
    review check_c1de956f4ed7_9 e cs = .matchesText ↔ applies check_c1de956f4ed7_9 e cs :=
  matches_iff check_c1de956f4ed7_9 e cs
example : tests check_c1de956f4ed7_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第四十条（节选）　鼓励有条件的物业服务人向养老、托幼、家政、文化、健康、房屋经纪、快递收发等领域延伸，满足居民多样化多层次居住生活需求。
政策表述与资格
-/
def check_c1de956f4ed7_40 : Rule := ⟨"", [.encourage], .qualification "有条件的", "物业服务人向养老、托幼、家政、文化、健康、房屋经纪、快递收发等领域延伸，满足居民多样化多层次居住生活需求"⟩
theorem rule_c1de956f4ed7_40 (e : Evidence) (cs : List Claim) :
    review check_c1de956f4ed7_40 e cs = .matchesText ↔ applies check_c1de956f4ed7_40 e cs :=
  matches_iff check_c1de956f4ed7_40 e cs
example : tests check_c1de956f4ed7_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第二十五条（节选）　鼓励引导减少使用、积极回收塑料袋等一次性塑料制品，推广应用可循环、易回收、可降解的替代产品。
政策表述与事项
-/
def check_f9da8cd4ec11_25 : Rule := ⟨"", [.encourage, .guide], .none, "减少使用、积极回收塑料袋等一次性塑料制品，推广应用可循环、易回收、可降解的替代产品"⟩
theorem rule_f9da8cd4ec11_25 (e : Evidence) (cs : List Claim) :
    review check_f9da8cd4ec11_25 e cs = .matchesText ↔ applies check_f9da8cd4ec11_25 e cs :=
  matches_iff check_f9da8cd4ec11_25 e cs
example : tests check_f9da8cd4ec11_25 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第四十一条（节选）　鼓励再生资源回收经营者在居住小区、商场、超市、便利店设置便民回收网点或者回收设施，建立预约回收平台，公开交易目录以及价格，通过定点回收和上门回收等方式，提高可回收物的回收率。
政策表述与事项
-/
def check_f9da8cd4ec11_41 : Rule := ⟨"", [.encourage], .none, "再生资源回收经营者在居住小区、商场、超市、便利店设置便民回收网点或者回收设施，建立预约回收平台，公开交易目录以及价格，通过定点回收和上门回收等方式，提高可回收物的回收率"⟩
theorem rule_f9da8cd4ec11_41 (e : Evidence) (cs : List Claim) :
    review check_f9da8cd4ec11_41 e cs = .matchesText ↔ applies check_f9da8cd4ec11_41 e cs :=
  matches_iff check_f9da8cd4ec11_41 e cs
example : tests check_f9da8cd4ec11_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文节选
第九条（节选）　鼓励特种设备行业协会等社会组织参与电梯使用安全监督管理工作，建立行业自律机制，推进行业诚信体系建设，提供电梯安全培训、宣传教育、咨询等服务，提高电梯安全管理水平。
政策表述与事项
-/
def check_902c95b2f951_9 : Rule := ⟨"", [.encourage], .none, "特种设备行业协会等社会组织参与电梯使用安全监督管理工作，建立行业自律机制，推进行业诚信体系建设，提供电梯安全培训、宣传教育、咨询等服务，提高电梯安全管理水平"⟩
theorem rule_902c95b2f951_9 (e : Evidence) (cs : List Claim) :
    review check_902c95b2f951_9 e cs = .matchesText ↔ applies check_902c95b2f951_9 e cs :=
  matches_iff check_902c95b2f951_9 e cs
example : tests check_902c95b2f951_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
