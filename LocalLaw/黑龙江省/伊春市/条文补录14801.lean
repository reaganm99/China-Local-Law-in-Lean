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
第十四条（节选）　鼓励和支持慈善公益事业、志愿服务活动、见义勇为行为、拾金不昧行为。
政策表述与事项
-/
def check_4fdea2e1b9e2_14 : Rule := ⟨"", [.encourage, .support], .none, "慈善公益事业、志愿服务活动、见义勇为行为、拾金不昧行为"⟩
theorem rule_4fdea2e1b9e2_14 (e : Evidence) (cs : List Claim) :
    review check_4fdea2e1b9e2_14 e cs = .matchesText ↔ applies check_4fdea2e1b9e2_14 e cs :=
  matches_iff check_4fdea2e1b9e2_14 e cs
example : tests check_4fdea2e1b9e2_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
