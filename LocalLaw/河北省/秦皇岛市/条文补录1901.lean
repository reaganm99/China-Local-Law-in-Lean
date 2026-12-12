import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文节选
第二十一条（节选）　鼓励专用停车场向社会开放，提供停车服务。
政策表述与事项
-/
def check_3a606ca755fe_21 : Rule := ⟨"", [.encourage], .none, "专用停车场向社会开放，提供停车服务"⟩
theorem rule_3a606ca755fe_21 (e : Evidence) (cs : List Claim) :
    review check_3a606ca755fe_21 e cs = .matchesText ↔ applies check_3a606ca755fe_21 e cs :=
  matches_iff check_3a606ca755fe_21 e cs
example : tests check_3a606ca755fe_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第十四条（节选）　鼓励、支持污水处理厂进行尾水深度处理，促进循环利用，提高再生水回用率。
政策表述与事项
-/
def check_81b68c1c9d14_14 : Rule := ⟨"", [.encourage, .support], .none, "污水处理厂进行尾水深度处理，促进循环利用，提高再生水回用率"⟩
theorem rule_81b68c1c9d14_14 (e : Evidence) (cs : List Claim) :
    review check_81b68c1c9d14_14 e cs = .matchesText ↔ applies check_81b68c1c9d14_14 e cs :=
  matches_iff check_81b68c1c9d14_14 e cs
example : tests check_81b68c1c9d14_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第十三条（节选）　引导建筑风貌与海岸线景观环境融为一体，提升沿岸建筑景观水平，打造北方优质海岸线。
政策表述与事项
-/
def check_c2c9a1e27bee_13 : Rule := ⟨"", [.guide], .none, "建筑风貌与海岸线景观环境融为一体，提升沿岸建筑景观水平，打造北方优质海岸线"⟩
theorem rule_c2c9a1e27bee_13 (e : Evidence) (cs : List Claim) :
    review check_c2c9a1e27bee_13 e cs = .matchesText ↔ applies check_c2c9a1e27bee_13 e cs :=
  matches_iff check_c2c9a1e27bee_13 e cs
example : tests check_c2c9a1e27bee_13 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第二十条（节选）　本市鼓励发展绿色产业，实行以基准值为基础的碳排放抵消制度。
政策表述与事项
-/
def check_c2c9a1e27bee_20 : Rule := ⟨"本市", [.encourage], .none, "发展绿色产业，实行以基准值为基础的碳排放抵消制度"⟩
theorem rule_c2c9a1e27bee_20 (e : Evidence) (cs : List Claim) :
    review check_c2c9a1e27bee_20 e cs = .matchesText ↔ applies check_c2c9a1e27bee_20 e cs :=
  matches_iff check_c2c9a1e27bee_20 e cs
example : tests check_c2c9a1e27bee_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第二十四条（节选）　本市支持新一代信息技术在旅游业中的应用，加强现代网络建设，优化基础网络架构。
政策表述与事项
-/
def check_c2c9a1e27bee_24 : Rule := ⟨"本市", [.support], .none, "新一代信息技术在旅游业中的应用，加强现代网络建设，优化基础网络架构"⟩
theorem rule_c2c9a1e27bee_24 (e : Evidence) (cs : List Claim) :
    review check_c2c9a1e27bee_24 e cs = .matchesText ↔ applies check_c2c9a1e27bee_24 e cs :=
  matches_iff check_c2c9a1e27bee_24 e cs
example : tests check_c2c9a1e27bee_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第二十九条（节选）　鼓励旅游行业协会、旅游企业承担或者参与制定国际标准、国家标准和行业标准，参加国际国内标准推广活动。
政策表述与事项
-/
def check_c2c9a1e27bee_29 : Rule := ⟨"", [.encourage], .none, "旅游行业协会、旅游企业承担或者参与制定国际标准、国家标准和行业标准，参加国际国内标准推广活动"⟩
theorem rule_c2c9a1e27bee_29 (e : Evidence) (cs : List Claim) :
    review check_c2c9a1e27bee_29 e cs = .matchesText ↔ applies check_c2c9a1e27bee_29 e cs :=
  matches_iff check_c2c9a1e27bee_29 e cs
example : tests check_c2c9a1e27bee_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第四十七条（节选）　本市支持依托长城历史文化、葡萄酒文化、昌黎地秧歌民俗文化等文化旅游资源，开发文化创意、影视制作、演艺娱乐、文化会展、动漫游戏和电子竞技等文化产业项目，利用博物馆、音乐厅、开放广场等公共文化设施，举办国际文化交流活动。
政策表述与事项
-/
def check_c2c9a1e27bee_47 : Rule := ⟨"本市", [.support], .none, "依托长城历史文化、葡萄酒文化、昌黎地秧歌民俗文化等文化旅游资源，开发文化创意、影视制作、演艺娱乐、文化会展、动漫游戏和电子竞技等文化产业项目，利用博物馆、音乐厅、开放广场等公共文化设施，举办国际文化交流活动"⟩
theorem rule_c2c9a1e27bee_47 (e : Evidence) (cs : List Claim) :
    review check_c2c9a1e27bee_47 e cs = .matchesText ↔ applies check_c2c9a1e27bee_47 e cs :=
  matches_iff check_c2c9a1e27bee_47 e cs
example : tests check_c2c9a1e27bee_47 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文节选
第七条（节选）　鼓励公民、法人和其他组织依法通过捐赠、设立基金、成立研究机构、开展志愿服务等方式，参与山海关古城保护工作。
政策表述与事项
-/
def check_0dc296fb761a_7 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织依法通过捐赠、设立基金、成立研究机构、开展志愿服务等方式，参与山海关古城保护工作"⟩
theorem rule_0dc296fb761a_7 (e : Evidence) (cs : List Claim) :
    review check_0dc296fb761a_7 e cs = .matchesText ↔ applies check_0dc296fb761a_7 e cs :=
  matches_iff check_0dc296fb761a_7 e cs
example : tests check_0dc296fb761a_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市碣石山葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c
原文节选
第十一条（节选）　鼓励产区内的葡萄酒企业通过租赁、承包、股份合作、协议委托等方式，开发建设规模化、标准化的酿酒葡萄种植基地，并对基地的酿酒葡萄种植进行指导。
政策表述与事项
-/
def check_f0eaa9326ff2_11 : Rule := ⟨"", [.encourage], .none, "产区内的葡萄酒企业通过租赁、承包、股份合作、协议委托等方式，开发建设规模化、标准化的酿酒葡萄种植基地，并对基地的酿酒葡萄种植进行指导"⟩
theorem rule_f0eaa9326ff2_11 (e : Evidence) (cs : List Claim) :
    review check_f0eaa9326ff2_11 e cs = .matchesText ↔ applies check_f0eaa9326ff2_11 e cs :=
  matches_iff check_f0eaa9326ff2_11 e cs
example : tests check_f0eaa9326ff2_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市碣石山葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c
原文节选
第二十三条（节选）　鼓励和支持开展葡萄酒产区旅游，开发葡萄酒特色旅游线路和产品，开展葡萄酒产区内旅游景区质量等级评定，推动旅游业和葡萄酒产业融合发展，促进区域旅游合作。
政策表述与事项
-/
def check_f0eaa9326ff2_23 : Rule := ⟨"", [.encourage, .support], .none, "开展葡萄酒产区旅游，开发葡萄酒特色旅游线路和产品，开展葡萄酒产区内旅游景区质量等级评定，推动旅游业和葡萄酒产业融合发展，促进区域旅游合作"⟩
theorem rule_f0eaa9326ff2_23 (e : Evidence) (cs : List Claim) :
    review check_f0eaa9326ff2_23 e cs = .matchesText ↔ applies check_f0eaa9326ff2_23 e cs :=
  matches_iff check_f0eaa9326ff2_23 e cs
example : tests check_f0eaa9326ff2_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文节选
第九条（节选）　鼓励和支持通过净菜上市、改进餐饮加工工艺和文明用餐等方式，减少餐厨废弃物的产生。
政策表述与方式
-/
def check_20ee58507ca0_9 : Rule := ⟨"", [.encourage, .support], .method "通过净菜上市、改进餐饮加工工艺和文明用餐等方式", "减少餐厨废弃物的产生"⟩
theorem rule_20ee58507ca0_9 (e : Evidence) (cs : List Claim) :
    review check_20ee58507ca0_9 e cs = .matchesText ↔ applies check_20ee58507ca0_9 e cs :=
  matches_iff check_20ee58507ca0_9 e cs
example : tests check_20ee58507ca0_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
