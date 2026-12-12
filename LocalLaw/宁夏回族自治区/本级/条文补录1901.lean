import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第三十七条（节选）　鼓励村集体经济组织出资新建住房、收购改建空置房屋，提供给农村住房救助对象居住。
政策表述与事项
-/
def check_719fa6e5c2d3_37 : Rule := ⟨"", [.encourage], .none, "村集体经济组织出资新建住房、收购改建空置房屋，提供给农村住房救助对象居住"⟩
theorem rule_719fa6e5c2d3_37 (e : Evidence) (cs : List Claim) :
    review check_719fa6e5c2d3_37 e cs = .matchesText ↔ applies check_719fa6e5c2d3_37 e cs :=
  matches_iff check_719fa6e5c2d3_37 e cs
example : tests check_719fa6e5c2d3_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第六十二条（节选）　鼓励、支持志愿者、志愿服务组织和其他组织自愿、无偿参与社会救助，发挥行业特点和专业技能优势，为社会救助对象提供生活照料、送医陪护、助残助学、心理疏导、精神慰藉等服务。
政策表述与事项
-/
def check_719fa6e5c2d3_62 : Rule := ⟨"", [.encourage, .support], .none, "志愿者、志愿服务组织和其他组织自愿、无偿参与社会救助，发挥行业特点和专业技能优势，为社会救助对象提供生活照料、送医陪护、助残助学、心理疏导、精神慰藉等服务"⟩
theorem rule_719fa6e5c2d3_62 (e : Evidence) (cs : List Claim) :
    review check_719fa6e5c2d3_62 e cs = .matchesText ↔ applies check_719fa6e5c2d3_62 e cs :=
  matches_iff check_719fa6e5c2d3_62 e cs
example : tests check_719fa6e5c2d3_62 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
