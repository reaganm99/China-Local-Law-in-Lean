import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第三十五条（节选）　支持中小学校在保证教学的情况下，开展勤工俭学活动，其收入应安排适当比例用于改善办学条件。
政策表述与事项
-/
def check_32b7abce4e02_35 : Rule := ⟨"", [.support], .none, "中小学校在保证教学的情况下，开展勤工俭学活动，其收入应安排适当比例用于改善办学条件"⟩
theorem rule_32b7abce4e02_35 (e : Evidence) (cs : List Claim) :
    review check_32b7abce4e02_35 e cs = .matchesText ↔ applies check_32b7abce4e02_35 e cs :=
  matches_iff check_32b7abce4e02_35 e cs
example : tests check_32b7abce4e02_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
