import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《伊春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f
原文节选
第十五条（节选）　鼓励国家机关、企事业单位和其他组织设立爱心服务站（点），向社会免费开放停车场所。
政策表述与事项
-/
def check_4fdea2e1b9e2_15 : Rule := ⟨"", [.encourage], .none, "国家机关、企事业单位和其他组织设立爱心服务站（点），向社会免费开放停车场所"⟩
theorem rule_4fdea2e1b9e2_15 (e : Evidence) (cs : List Claim) :
    review check_4fdea2e1b9e2_15 e cs = .matchesText ↔ applies check_4fdea2e1b9e2_15 e cs :=
  matches_iff check_4fdea2e1b9e2_15 e cs
example : tests check_4fdea2e1b9e2_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《伊春市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e5cd9c054cf
原文节选
第六条（节选）　鼓励和支持对餐厨废弃物收运、处置的科研创新与技术推广，促进餐厨废弃物无害化处理和资源化利用。
政策表述与事项
-/
def check_7e07b7ef9d38_6 : Rule := ⟨"", [.encourage, .support], .none, "对餐厨废弃物收运、处置的科研创新与技术推广，促进餐厨废弃物无害化处理和资源化利用"⟩
theorem rule_7e07b7ef9d38_6 (e : Evidence) (cs : List Claim) :
    review check_7e07b7ef9d38_6 e cs = .matchesText ↔ applies check_7e07b7ef9d38_6 e cs :=
  matches_iff check_7e07b7ef9d38_6 e cs
example : tests check_7e07b7ef9d38_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
