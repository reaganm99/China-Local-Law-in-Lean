import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第十九条（节选）　支持巴音布鲁克羊产业龙头企业壮大企业规模和实力，发挥引领作用，推动养殖、加工、销售等环节协同发展，完善产业链条，提升产业整体效益。
政策表述与事项
-/
def check_07393a494025_19 : Rule := ⟨"", [.support], .none, "巴音布鲁克羊产业龙头企业壮大企业规模和实力，发挥引领作用，推动养殖、加工、销售等环节协同发展，完善产业链条，提升产业整体效益"⟩
theorem rule_07393a494025_19 (e : Evidence) (cs : List Claim) :
    review check_07393a494025_19 e cs = .matchesText ↔ applies check_07393a494025_19 e cs :=
  matches_iff check_07393a494025_19 e cs
example : tests check_07393a494025_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
