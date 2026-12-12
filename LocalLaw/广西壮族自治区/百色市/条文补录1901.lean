import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文节选
第五条（节选）　鼓励单位和个人参与园林城镇、园林单位、园林小区、优质园林工程等园林创建活动，推动城市绿化事业的发展。
政策表述与事项
-/
def check_b254d3e25eaa_5 : Rule := ⟨"", [.encourage], .none, "单位和个人参与园林城镇、园林单位、园林小区、优质园林工程等园林创建活动，推动城市绿化事业的发展"⟩
theorem rule_b254d3e25eaa_5 (e : Evidence) (cs : List Claim) :
    review check_b254d3e25eaa_5 e cs = .matchesText ↔ applies check_b254d3e25eaa_5 e cs :=
  matches_iff check_b254d3e25eaa_5 e cs
example : tests check_b254d3e25eaa_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文节选
第十四条（节选）　鼓励在确保建（构）筑物安全和公共安全的前提下，发展屋顶绿化、垂直绿化等多种形式的立体绿化。
政策表述与事项
-/
def check_b254d3e25eaa_14 : Rule := ⟨"", [.encourage], .none, "在确保建（构）筑物安全和公共安全的前提下，发展屋顶绿化、垂直绿化等多种形式的立体绿化"⟩
theorem rule_b254d3e25eaa_14 (e : Evidence) (cs : List Claim) :
    review check_b254d3e25eaa_14 e cs = .matchesText ↔ applies check_b254d3e25eaa_14 e cs :=
  matches_iff check_b254d3e25eaa_14 e cs
example : tests check_b254d3e25eaa_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《百色市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a255dc4127fb9
原文节选
第四条（节选）　鼓励和引导社会资本参与海绵城市建设和运行维护。
政策表述与事项
-/
def check_0201aaa4c06d_4 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本参与海绵城市建设和运行维护"⟩
theorem rule_0201aaa4c06d_4 (e : Evidence) (cs : List Claim) :
    review check_0201aaa4c06d_4 e cs = .matchesText ↔ applies check_0201aaa4c06d_4 e cs :=
  matches_iff check_0201aaa4c06d_4 e cs
example : tests check_0201aaa4c06d_4 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第三十七条（节选）　鼓励和支持农民专业合作社（联合社）制定合作社（联合社）生产经营规范，为社员提供统一技术标准、物资供应、产品销售等服务。
政策表述与事项
-/
def check_ce0ed6dd129c_37 : Rule := ⟨"", [.encourage, .support], .none, "农民专业合作社（联合社）制定合作社（联合社）生产经营规范，为社员提供统一技术标准、物资供应、产品销售等服务"⟩
theorem rule_ce0ed6dd129c_37 (e : Evidence) (cs : List Claim) :
    review check_ce0ed6dd129c_37 e cs = .matchesText ↔ applies check_ce0ed6dd129c_37 e cs :=
  matches_iff check_ce0ed6dd129c_37 e cs
example : tests check_ce0ed6dd129c_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第十九条（节选）　鼓励和引导金融机构为实施生产性保护的公民、法人和非法人组织提供金融服务。
政策表述与事项
-/
def check_7c6bd195432b_19 : Rule := ⟨"", [.encourage, .guide], .none, "金融机构为实施生产性保护的公民、法人和非法人组织提供金融服务"⟩
theorem rule_7c6bd195432b_19 (e : Evidence) (cs : List Claim) :
    review check_7c6bd195432b_19 e cs = .matchesText ↔ applies check_7c6bd195432b_19 e cs :=
  matches_iff check_7c6bd195432b_19 e cs
example : tests check_7c6bd195432b_19 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第二十二条（节选）　鼓励和支持公民、法人和非法人组织合理利用非物质文化遗产代表性项目开发具有地方特色适应时代需求的文化产品和文化服务，促进非物质文化遗产融入现代生活。
政策表述与事项
-/
def check_7c6bd195432b_22 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和非法人组织合理利用非物质文化遗产代表性项目开发具有地方特色适应时代需求的文化产品和文化服务，促进非物质文化遗产融入现代生活"⟩
theorem rule_7c6bd195432b_22 (e : Evidence) (cs : List Claim) :
    review check_7c6bd195432b_22 e cs = .matchesText ↔ applies check_7c6bd195432b_22 e cs :=
  matches_iff check_7c6bd195432b_22 e cs
example : tests check_7c6bd195432b_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
