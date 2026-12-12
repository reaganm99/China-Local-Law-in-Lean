import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第七条（节选）　鼓励出租汽车客运经营者实行规模化、集约化、公司化、绿色化、智能化经营，使用符合国家标准的节能和新能源汽车等从事出租汽车客运经营活动，建立、完善指挥调度和监督管理系统。
政策表述与事项
-/
def check_c6581baf50d3_7 : Rule := ⟨"", [.encourage], .none, "出租汽车客运经营者实行规模化、集约化、公司化、绿色化、智能化经营，使用符合国家标准的节能和新能源汽车等从事出租汽车客运经营活动，建立、完善指挥调度和监督管理系统"⟩
theorem rule_c6581baf50d3_7 (e : Evidence) (cs : List Claim) :
    review check_c6581baf50d3_7 e cs = .matchesText ↔ applies check_c6581baf50d3_7 e cs :=
  matches_iff check_c6581baf50d3_7 e cs
example : tests check_c6581baf50d3_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第八条（节选）　鼓励单位和个人通过捐赠、资助、投资、成立公益性组织、提供技术或者志愿服务等方式，依法参与历史文化名城保护工作。
政策表述与事项
-/
def check_ce53811ab09c_8 : Rule := ⟨"", [.encourage], .none, "单位和个人通过捐赠、资助、投资、成立公益性组织、提供技术或者志愿服务等方式，依法参与历史文化名城保护工作"⟩
theorem rule_ce53811ab09c_8 (e : Evidence) (cs : List Claim) :
    review check_ce53811ab09c_8 e cs = .matchesText ↔ applies check_ce53811ab09c_8 e cs :=
  matches_iff check_ce53811ab09c_8 e cs
example : tests check_ce53811ab09c_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第八条（节选）　鼓励、支持和引导社会资本依法参与城市地下空间开发利用。
政策表述与事项
-/
def check_54790fd5b64a_8 : Rule := ⟨"", [.encourage, .support, .guide], .none, "社会资本依法参与城市地下空间开发利用"⟩
theorem rule_54790fd5b64a_8 (e : Evidence) (cs : List Claim) :
    review check_54790fd5b64a_8 e cs = .matchesText ↔ applies check_54790fd5b64a_8 e cs :=
  matches_iff check_54790fd5b64a_8 e cs
example : tests check_54790fd5b64a_8 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第十五条（节选）　鼓励在城市轨道交通站点地区推进立体枢纽建设和土地综合开发，实施以公共交通为导向的地下空间开发利用，发挥城市轨道交通对地下空间开发的带动和促进作用。
政策表述与事项
-/
def check_54790fd5b64a_15 : Rule := ⟨"", [.encourage], .none, "在城市轨道交通站点地区推进立体枢纽建设和土地综合开发，实施以公共交通为导向的地下空间开发利用，发挥城市轨道交通对地下空间开发的带动和促进作用"⟩
theorem rule_54790fd5b64a_15 (e : Evidence) (cs : List Claim) :
    review check_54790fd5b64a_15 e cs = .matchesText ↔ applies check_54790fd5b64a_15 e cs :=
  matches_iff check_54790fd5b64a_15 e cs
example : tests check_54790fd5b64a_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第五条（节选）　鼓励单位和个人以投资、捐资、认养等方式，参与城市绿化建设和养护工作。
政策表述与事项
-/
def check_8d4a2f4ec2d1_5 : Rule := ⟨"", [.encourage], .none, "单位和个人以投资、捐资、认养等方式，参与城市绿化建设和养护工作"⟩
theorem rule_8d4a2f4ec2d1_5 (e : Evidence) (cs : List Claim) :
    review check_8d4a2f4ec2d1_5 e cs = .matchesText ↔ applies check_8d4a2f4ec2d1_5 e cs :=
  matches_iff check_8d4a2f4ec2d1_5 e cs
example : tests check_8d4a2f4ec2d1_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第十四条（节选）　鼓励对符合建筑规范和安全要求的建筑物、构筑物以及其他场所，实施立体绿化、开放式绿化，具体办法由市人民政府制定。
政策表述与事项
-/
def check_8d4a2f4ec2d1_14 : Rule := ⟨"", [.encourage], .none, "对符合建筑规范和安全要求的建筑物、构筑物以及其他场所，实施立体绿化、开放式绿化，具体办法由市人民政府制定"⟩
theorem rule_8d4a2f4ec2d1_14 (e : Evidence) (cs : List Claim) :
    review check_8d4a2f4ec2d1_14 e cs = .matchesText ↔ applies check_8d4a2f4ec2d1_14 e cs :=
  matches_iff check_8d4a2f4ec2d1_14 e cs
example : tests check_8d4a2f4ec2d1_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第七条（节选）　鼓励和支持安全生产科学技术研究和安全生产先进技术、装备、工艺、材料的推广应用，提升本质安全水平。
政策表述与事项
-/
def check_5de143724a26_7 : Rule := ⟨"", [.encourage, .support], .none, "安全生产科学技术研究和安全生产先进技术、装备、工艺、材料的推广应用，提升本质安全水平"⟩
theorem rule_5de143724a26_7 (e : Evidence) (cs : List Claim) :
    review check_5de143724a26_7 e cs = .matchesText ↔ applies check_5de143724a26_7 e cs :=
  matches_iff check_5de143724a26_7 e cs
example : tests check_5de143724a26_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第十二条（节选）　鼓励快递业与制造业、农业、商贸业等行业建立协同发展机制，推动快递业与电子商务融合发展，加强信息沟通，共享设施和网络资源。
政策表述与事项
-/
def check_6d93102ff9e3_12 : Rule := ⟨"", [.encourage], .none, "快递业与制造业、农业、商贸业等行业建立协同发展机制，推动快递业与电子商务融合发展，加强信息沟通，共享设施和网络资源"⟩
theorem rule_6d93102ff9e3_12 (e : Evidence) (cs : List Claim) :
    review check_6d93102ff9e3_12 e cs = .matchesText ↔ applies check_6d93102ff9e3_12 e cs :=
  matches_iff check_6d93102ff9e3_12 e cs
example : tests check_6d93102ff9e3_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第十三条（节选）　鼓励经营快递业务的企业依法利用城郊结合地区的旧厂房、仓库、存量土地等场地，在符合国土空间规划的条件下，建设快递经营所需的集散、分拣中心。
政策表述与事项
-/
def check_6d93102ff9e3_13 : Rule := ⟨"", [.encourage], .none, "经营快递业务的企业依法利用城郊结合地区的旧厂房、仓库、存量土地等场地，在符合国土空间规划的条件下，建设快递经营所需的集散、分拣中心"⟩
theorem rule_6d93102ff9e3_13 (e : Evidence) (cs : List Claim) :
    review check_6d93102ff9e3_13 e cs = .matchesText ↔ applies check_6d93102ff9e3_13 e cs :=
  matches_iff check_6d93102ff9e3_13 e cs
example : tests check_6d93102ff9e3_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第十六条（节选）　支持和引导经营快递业务的企业优化快递服务网络布局，在大型车站、码头、机场等交通枢纽配套建设快件运输通道和接驳场所。
政策表述与事项
-/
def check_6d93102ff9e3_16 : Rule := ⟨"", [.support, .guide], .none, "经营快递业务的企业优化快递服务网络布局，在大型车站、码头、机场等交通枢纽配套建设快件运输通道和接驳场所"⟩
theorem rule_6d93102ff9e3_16 (e : Evidence) (cs : List Claim) :
    review check_6d93102ff9e3_16 e cs = .matchesText ↔ applies check_6d93102ff9e3_16 e cs :=
  matches_iff check_6d93102ff9e3_16 e cs
example : tests check_6d93102ff9e3_16 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第十七条（节选）　鼓励在商业区、办公楼、学校、医院等区域，推进快递末端服务设施的建设和运营管理。
政策表述与事项
-/
def check_6d93102ff9e3_17 : Rule := ⟨"", [.encourage], .none, "在商业区、办公楼、学校、医院等区域，推进快递末端服务设施的建设和运营管理"⟩
theorem rule_6d93102ff9e3_17 (e : Evidence) (cs : List Claim) :
    review check_6d93102ff9e3_17 e cs = .matchesText ↔ applies check_6d93102ff9e3_17 e cs :=
  matches_iff check_6d93102ff9e3_17 e cs
example : tests check_6d93102ff9e3_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
原文节选
第二十三条（节选）　支持和引导经营快递业务的企业采用节能型绿色仓储设施，使用节能环保车辆，降低资源消耗。
政策表述与事项
-/
def check_6d93102ff9e3_23 : Rule := ⟨"", [.support, .guide], .none, "经营快递业务的企业采用节能型绿色仓储设施，使用节能环保车辆，降低资源消耗"⟩
theorem rule_6d93102ff9e3_23 (e : Evidence) (cs : List Claim) :
    review check_6d93102ff9e3_23 e cs = .matchesText ↔ applies check_6d93102ff9e3_23 e cs :=
  matches_iff check_6d93102ff9e3_23 e cs
example : tests check_6d93102ff9e3_23 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第十一条（节选）　鼓励和支持有关企业和行业协会制定、实施扬尘污染防治规范，加强自律管理。
政策表述与事项
-/
def check_daf7360b461e_11 : Rule := ⟨"", [.encourage, .support], .none, "有关企业和行业协会制定、实施扬尘污染防治规范，加强自律管理"⟩
theorem rule_daf7360b461e_11 (e : Evidence) (cs : List Claim) :
    review check_daf7360b461e_11 e cs = .matchesText ↔ applies check_daf7360b461e_11 e cs :=
  matches_iff check_daf7360b461e_11 e cs
example : tests check_daf7360b461e_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第十二条（节选）　鼓励和支持扬尘污染防治的科学研究和技术开发，推广应用扬尘污染防治的新技术、新装备和新材料。
政策表述与事项
-/
def check_daf7360b461e_12 : Rule := ⟨"", [.encourage, .support], .none, "扬尘污染防治的科学研究和技术开发，推广应用扬尘污染防治的新技术、新装备和新材料"⟩
theorem rule_daf7360b461e_12 (e : Evidence) (cs : List Claim) :
    review check_daf7360b461e_12 e cs = .matchesText ↔ applies check_daf7360b461e_12 e cs :=
  matches_iff check_daf7360b461e_12 e cs
example : tests check_daf7360b461e_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第三十五条（节选）　鼓励科研机构、行业协会、行业龙头企业等加强产业链上下游数据协作，共建行业级可信数据空间、行业共性数据资源库，统一数据接入标准、安全责任和治理规则，促进数据可信交互、融合利用，推动跨行业跨领域数据互通共享。
政策表述与事项
-/
def check_bbd1aecc70a7_35 : Rule := ⟨"", [.encourage], .none, "科研机构、行业协会、行业龙头企业等加强产业链上下游数据协作，共建行业级可信数据空间、行业共性数据资源库，统一数据接入标准、安全责任和治理规则，促进数据可信交互、融合利用，推动跨行业跨领域数据互通共享"⟩
theorem rule_bbd1aecc70a7_35 (e : Evidence) (cs : List Claim) :
    review check_bbd1aecc70a7_35 e cs = .matchesText ↔ applies check_bbd1aecc70a7_35 e cs :=
  matches_iff check_bbd1aecc70a7_35 e cs
example : tests check_bbd1aecc70a7_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第四十条（节选）　支持数据安全检测评估、认证等专业机构依法开展服务，在数据安全风险评估、防范和处置方面加强协作。
政策表述与事项
-/
def check_bbd1aecc70a7_40 : Rule := ⟨"", [.support], .none, "数据安全检测评估、认证等专业机构依法开展服务，在数据安全风险评估、防范和处置方面加强协作"⟩
theorem rule_bbd1aecc70a7_40 (e : Evidence) (cs : List Claim) :
    review check_bbd1aecc70a7_40 e cs = .matchesText ↔ applies check_bbd1aecc70a7_40 e cs :=
  matches_iff check_bbd1aecc70a7_40 e cs
example : tests check_bbd1aecc70a7_40 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第四十四条（节选）　鼓励和支持相关企业制定企业数据流通的技术标准和安全规范，促进企业数据流通的安全性和可靠性。
政策表述与事项
-/
def check_bbd1aecc70a7_44 : Rule := ⟨"", [.encourage, .support], .none, "相关企业制定企业数据流通的技术标准和安全规范，促进企业数据流通的安全性和可靠性"⟩
theorem rule_bbd1aecc70a7_44 (e : Evidence) (cs : List Claim) :
    review check_bbd1aecc70a7_44 e cs = .matchesText ↔ applies check_bbd1aecc70a7_44 e cs :=
  matches_iff check_bbd1aecc70a7_44 e cs
example : tests check_bbd1aecc70a7_44 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第四十六条（节选）　鼓励企业设立首席数据官，发挥首席数据官在数据开发利用、数据资产管理、数据安全治理等方面的作用。
政策表述与事项
-/
def check_bbd1aecc70a7_46 : Rule := ⟨"", [.encourage], .none, "企业设立首席数据官，发挥首席数据官在数据开发利用、数据资产管理、数据安全治理等方面的作用"⟩
theorem rule_bbd1aecc70a7_46 (e : Evidence) (cs : List Claim) :
    review check_bbd1aecc70a7_46 e cs = .matchesText ↔ applies check_bbd1aecc70a7_46 e cs :=
  matches_iff check_bbd1aecc70a7_46 e cs
example : tests check_bbd1aecc70a7_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第二十八条（节选）　鼓励国家机关、企业事业单位和其他组织利用爱心公园、好人广场、荣誉墙、公益广告栏等场所和设施，开展公民道德修养、法治意识、身心健康主题宣传教育。
政策表述与事项
-/
def check_ff3fe3fcde9a_28 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位和其他组织利用爱心公园、好人广场、荣誉墙、公益广告栏等场所和设施，开展公民道德修养、法治意识、身心健康主题宣传教育"⟩
theorem rule_ff3fe3fcde9a_28 (e : Evidence) (cs : List Claim) :
    review check_ff3fe3fcde9a_28 e cs = .matchesText ↔ applies check_ff3fe3fcde9a_28 e cs :=
  matches_iff check_ff3fe3fcde9a_28 e cs
example : tests check_ff3fe3fcde9a_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第八条（节选）　支持有关研究机构、高校、社会团体等组织和个人，发掘旅游资源的文化内涵。
政策表述与事项
-/
def check_fd78f67ece92_8 : Rule := ⟨"", [.support], .none, "有关研究机构、高校、社会团体等组织和个人，发掘旅游资源的文化内涵"⟩
theorem rule_fd78f67ece92_8 (e : Evidence) (cs : List Claim) :
    review check_fd78f67ece92_8 e cs = .matchesText ↔ applies check_fd78f67ece92_8 e cs :=
  matches_iff check_fd78f67ece92_8 e cs
example : tests check_fd78f67ece92_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第二十条（节选）　鼓励旅游景区聘请专家学者和社会知名人士担任讲解员，开办文化专题讲座，提升旅游景区文化品质。
政策表述与事项
-/
def check_fd78f67ece92_20 : Rule := ⟨"", [.encourage], .none, "旅游景区聘请专家学者和社会知名人士担任讲解员，开办文化专题讲座，提升旅游景区文化品质"⟩
theorem rule_fd78f67ece92_20 (e : Evidence) (cs : List Claim) :
    review check_fd78f67ece92_20 e cs = .matchesText ↔ applies check_fd78f67ece92_20 e cs :=
  matches_iff check_fd78f67ece92_20 e cs
example : tests check_fd78f67ece92_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
原文节选
第十三条（节选）　鼓励稀有血型的公民向采供血机构提供个人血型信息，通过采供血机构建立的稀有血型献血者信息库实现自愿互助献血。
政策表述与事项
-/
def check_5990905d99be_13 : Rule := ⟨"", [.encourage], .none, "稀有血型的公民向采供血机构提供个人血型信息，通过采供血机构建立的稀有血型献血者信息库实现自愿互助献血"⟩
theorem rule_5990905d99be_13 (e : Evidence) (cs : List Claim) :
    review check_5990905d99be_13 e cs = .matchesText ↔ applies check_5990905d99be_13 e cs :=
  matches_iff check_5990905d99be_13 e cs
example : tests check_5990905d99be_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第四十条（节选）　鼓励企业构建覆盖多式联运全链条的第三方信息服务平台，提升多式联运信息服务水平。
政策表述与事项
-/
def check_ce61188afabf_40 : Rule := ⟨"", [.encourage], .none, "企业构建覆盖多式联运全链条的第三方信息服务平台，提升多式联运信息服务水平"⟩
theorem rule_ce61188afabf_40 (e : Evidence) (cs : List Claim) :
    review check_ce61188afabf_40 e cs = .matchesText ↔ applies check_ce61188afabf_40 e cs :=
  matches_iff check_ce61188afabf_40 e cs
example : tests check_ce61188afabf_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第十八条（节选）　鼓励大型商业综合体，建筑高度一百米以上的民用建筑，以及冶金、医药等特殊类型的厂区建筑建设消防救援专用数字无线对讲通信基础设施。
政策表述与事项
-/
def check_352ab8a51149_18 : Rule := ⟨"", [.encourage], .none, "大型商业综合体，建筑高度一百米以上的民用建筑，以及冶金、医药等特殊类型的厂区建筑建设消防救援专用数字无线对讲通信基础设施"⟩
theorem rule_352ab8a51149_18 (e : Evidence) (cs : List Claim) :
    review check_352ab8a51149_18 e cs = .matchesText ↔ applies check_352ab8a51149_18 e cs :=
  matches_iff check_352ab8a51149_18 e cs
example : tests check_352ab8a51149_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第四十三条（节选）　鼓励有关部门和单位利用区域淮海战役红色资源组建淮海战役红色教育联盟，开展党史学习教育、爱国主义教育、理想信念教育、铸牢中华民族共同体意识教育，进行现场教学、红色寻访、社会实践等活动。
政策表述与事项
-/
def check_735915ceab09_43 : Rule := ⟨"", [.encourage], .none, "有关部门和单位利用区域淮海战役红色资源组建淮海战役红色教育联盟，开展党史学习教育、爱国主义教育、理想信念教育、铸牢中华民族共同体意识教育，进行现场教学、红色寻访、社会实践等活动"⟩
theorem rule_735915ceab09_43 (e : Evidence) (cs : List Claim) :
    review check_735915ceab09_43 e cs = .matchesText ↔ applies check_735915ceab09_43 e cs :=
  matches_iff check_735915ceab09_43 e cs
example : tests check_735915ceab09_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第二十条（节选）　鼓励采用押金、以旧换新、积分兑换、网购送货时回收包装物等方式，开展回收服务。
政策表述与事项
-/
def check_ccf36245318f_20 : Rule := ⟨"", [.encourage], .none, "采用押金、以旧换新、积分兑换、网购送货时回收包装物等方式，开展回收服务"⟩
theorem rule_ccf36245318f_20 (e : Evidence) (cs : List Claim) :
    review check_ccf36245318f_20 e cs = .matchesText ↔ applies check_ccf36245318f_20 e cs :=
  matches_iff check_ccf36245318f_20 e cs
example : tests check_ccf36245318f_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第六条（节选）　鼓励电梯制造、使用、维护保养单位以及电梯检验机构等按照国家、省有关规定参加电梯安全责任保险，提高事故赔付能力。
政策表述与事项
-/
def check_5df0436db855_6 : Rule := ⟨"", [.encourage], .none, "电梯制造、使用、维护保养单位以及电梯检验机构等按照国家、省有关规定参加电梯安全责任保险，提高事故赔付能力"⟩
theorem rule_5df0436db855_6 (e : Evidence) (cs : List Claim) :
    review check_5df0436db855_6 e cs = .matchesText ↔ applies check_5df0436db855_6 e cs :=
  matches_iff check_5df0436db855_6 e cs
example : tests check_5df0436db855_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第十二条（节选）　引导企事业单位加强品牌文化建设，提升品牌研究、设计、策划营销能力，建立品牌管理体系。
政策表述与事项
-/
def check_aa4c9ac8c224_12 : Rule := ⟨"", [.guide], .none, "企事业单位加强品牌文化建设，提升品牌研究、设计、策划营销能力，建立品牌管理体系"⟩
theorem rule_aa4c9ac8c224_12 (e : Evidence) (cs : List Claim) :
    review check_aa4c9ac8c224_12 e cs = .matchesText ↔ applies check_aa4c9ac8c224_12 e cs :=
  matches_iff check_aa4c9ac8c224_12 e cs
example : tests check_aa4c9ac8c224_12 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第十五条（节选）　鼓励企事业单位开展质量信用承诺，发布质量信息，自觉接受社会监督。
政策表述与事项
-/
def check_aa4c9ac8c224_15 : Rule := ⟨"", [.encourage], .none, "企事业单位开展质量信用承诺，发布质量信息，自觉接受社会监督"⟩
theorem rule_aa4c9ac8c224_15 (e : Evidence) (cs : List Claim) :
    review check_aa4c9ac8c224_15 e cs = .matchesText ↔ applies check_aa4c9ac8c224_15 e cs :=
  matches_iff check_aa4c9ac8c224_15 e cs
example : tests check_aa4c9ac8c224_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第二十三条（节选）　鼓励企事业单位建设国家、省级质检中心等公共技术服务平台，推进淮海经济区检验检测认证公共服务平台建设。
政策表述与事项
-/
def check_aa4c9ac8c224_23 : Rule := ⟨"", [.encourage], .none, "企事业单位建设国家、省级质检中心等公共技术服务平台，推进淮海经济区检验检测认证公共服务平台建设"⟩
theorem rule_aa4c9ac8c224_23 (e : Evidence) (cs : List Claim) :
    review check_aa4c9ac8c224_23 e cs = .matchesText ↔ applies check_aa4c9ac8c224_23 e cs :=
  matches_iff check_aa4c9ac8c224_23 e cs
example : tests check_aa4c9ac8c224_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第六条（节选）　鼓励公民、法人和其他组织依法投资轨道交通的建设和运营，投资者的合法权益受法律保护。
政策表述与事项
-/
def check_9394495c249c_6 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织依法投资轨道交通的建设和运营，投资者的合法权益受法律保护"⟩
theorem rule_9394495c249c_6 (e : Evidence) (cs : List Claim) :
    review check_9394495c249c_6 e cs = .matchesText ↔ applies check_9394495c249c_6 e cs :=
  matches_iff check_9394495c249c_6 e cs
example : tests check_9394495c249c_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第二十二条（节选）　支持银行业金融机构、融资担保机构开发适配青年创业的金融产品，为青年创业提供投资、信贷、担保等服务。
政策表述与事项
-/
def check_2dc5c7b23265_22 : Rule := ⟨"", [.support], .none, "银行业金融机构、融资担保机构开发适配青年创业的金融产品，为青年创业提供投资、信贷、担保等服务"⟩
theorem rule_2dc5c7b23265_22 (e : Evidence) (cs : List Claim) :
    review check_2dc5c7b23265_22 e cs = .matchesText ↔ applies check_2dc5c7b23265_22 e cs :=
  matches_iff check_2dc5c7b23265_22 e cs
example : tests check_2dc5c7b23265_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第三十四条（节选）　鼓励青年与老年父母就近居住或者共同生活，履行法定赡养、扶助和保护的义务。
政策表述与事项
-/
def check_2dc5c7b23265_34 : Rule := ⟨"", [.encourage], .none, "青年与老年父母就近居住或者共同生活，履行法定赡养、扶助和保护的义务"⟩
theorem rule_2dc5c7b23265_34 (e : Evidence) (cs : List Claim) :
    review check_2dc5c7b23265_34 e cs = .matchesText ↔ applies check_2dc5c7b23265_34 e cs :=
  matches_iff check_2dc5c7b23265_34 e cs
example : tests check_2dc5c7b23265_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
