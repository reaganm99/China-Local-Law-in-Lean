import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文节选
第二十五条（节选）　鼓励单位和个人检举假冒他人专利或者冒充专利的行为。
政策表述与事项
-/
def check_459260f1d5f9_25 : Rule := ⟨"", [.encourage], .none, "单位和个人检举假冒他人专利或者冒充专利的行为"⟩
theorem rule_459260f1d5f9_25 (e : Evidence) (cs : List Claim) :
    review check_459260f1d5f9_25 e cs = .matchesText ↔ applies check_459260f1d5f9_25 e cs :=
  matches_iff check_459260f1d5f9_25 e cs
example : tests check_459260f1d5f9_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
