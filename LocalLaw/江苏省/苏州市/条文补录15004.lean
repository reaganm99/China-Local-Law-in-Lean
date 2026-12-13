import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第三十二条（节选）　支持应用人工智能推动冶金、化工、轻工、纺织等传统产业改造升级，提升装备智能化和工艺现代化水平。
政策表述与事项
-/
def check_0bcad175eeac_32 : Rule := ⟨"", [.support], .none, "应用人工智能推动冶金、化工、轻工、纺织等传统产业改造升级，提升装备智能化和工艺现代化水平"⟩
theorem rule_0bcad175eeac_32 (e : Evidence) (cs : List Claim) :
    review check_0bcad175eeac_32 e cs = .matchesText ↔ applies check_0bcad175eeac_32 e cs :=
  matches_iff check_0bcad175eeac_32 e cs
example : tests check_0bcad175eeac_32 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
