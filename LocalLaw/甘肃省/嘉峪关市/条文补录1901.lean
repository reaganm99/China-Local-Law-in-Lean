import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第二十条（节选）　鼓励和支持老旧小区实施绿化提升改造，改善绿地景观环境，完善绿地服务功能。
政策表述与事项
-/
def check_8abb29f24d27_20 : Rule := ⟨"", [.encourage, .support], .none, "老旧小区实施绿化提升改造，改善绿地景观环境，完善绿地服务功能"⟩
theorem rule_8abb29f24d27_20 (e : Evidence) (cs : List Claim) :
    review check_8abb29f24d27_20 e cs = .matchesText ↔ applies check_8abb29f24d27_20 e cs :=
  matches_iff check_8abb29f24d27_20 e cs
example : tests check_8abb29f24d27_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
