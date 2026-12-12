import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文节选
第十九条（节选）　鼓励建设单位在工程开工前，投保工程质量潜在缺陷责任保险。
政策表述与事项
-/
def check_8dc7d9afe504_19 : Rule := ⟨"", [.encourage], .none, "建设单位在工程开工前，投保工程质量潜在缺陷责任保险"⟩
theorem rule_8dc7d9afe504_19 (e : Evidence) (cs : List Claim) :
    review check_8dc7d9afe504_19 e cs = .matchesText ↔ applies check_8dc7d9afe504_19 e cs :=
  matches_iff check_8dc7d9afe504_19 e cs
example : tests check_8dc7d9afe504_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文节选
第二十八条（节选）　倡导采用节地生态安葬方式处理骨灰。
政策表述与事项
-/
def check_dad7e0fe9aa0_28 : Rule := ⟨"", [.advocate], .none, "采用节地生态安葬方式处理骨灰"⟩
theorem rule_dad7e0fe9aa0_28 (e : Evidence) (cs : List Claim) :
    review check_dad7e0fe9aa0_28 e cs = .matchesText ↔ applies check_dad7e0fe9aa0_28 e cs :=
  matches_iff check_dad7e0fe9aa0_28 e cs
example : tests check_dad7e0fe9aa0_28 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文节选
第二十九条（节选）　鼓励和倡导文明、绿色祭祀，合理设置祭祀区域，推广网上祭祀、集体共祭、敬献鲜花、植树绿化、家庭追思会等文明低碳祭祀方式。
政策表述与事项
-/
def check_dad7e0fe9aa0_29 : Rule := ⟨"", [.encourage, .advocate], .none, "文明、绿色祭祀，合理设置祭祀区域，推广网上祭祀、集体共祭、敬献鲜花、植树绿化、家庭追思会等文明低碳祭祀方式"⟩
theorem rule_dad7e0fe9aa0_29 (e : Evidence) (cs : List Claim) :
    review check_dad7e0fe9aa0_29 e cs = .matchesText ↔ applies check_dad7e0fe9aa0_29 e cs :=
  matches_iff check_dad7e0fe9aa0_29 e cs
example : tests check_dad7e0fe9aa0_29 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第二十九条（节选）　鼓励广播、电视、报纸、电信等媒体播发或者刊登气象防灾减灾公益广告，设置科普宣传栏目，宣传气象灾害防御法律、法规、规章和科学知识。
政策表述与事项
-/
def check_5f91d40d7d95_29 : Rule := ⟨"", [.encourage], .none, "广播、电视、报纸、电信等媒体播发或者刊登气象防灾减灾公益广告，设置科普宣传栏目，宣传气象灾害防御法律、法规、规章和科学知识"⟩
theorem rule_5f91d40d7d95_29 (e : Evidence) (cs : List Claim) :
    review check_5f91d40d7d95_29 e cs = .matchesText ↔ applies check_5f91d40d7d95_29 e cs :=
  matches_iff check_5f91d40d7d95_29 e cs
example : tests check_5f91d40d7d95_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第三十一条（节选）　鼓励和支持保险机构开发巨灾保险、政策性农业保险、气象指数保险等气象保险相关产品和服务，提升社会灾害救助能力。
政策表述与事项
-/
def check_5f91d40d7d95_31 : Rule := ⟨"", [.encourage, .support], .none, "保险机构开发巨灾保险、政策性农业保险、气象指数保险等气象保险相关产品和服务，提升社会灾害救助能力"⟩
theorem rule_5f91d40d7d95_31 (e : Evidence) (cs : List Claim) :
    review check_5f91d40d7d95_31 e cs = .matchesText ↔ applies check_5f91d40d7d95_31 e cs :=
  matches_iff check_5f91d40d7d95_31 e cs
example : tests check_5f91d40d7d95_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
