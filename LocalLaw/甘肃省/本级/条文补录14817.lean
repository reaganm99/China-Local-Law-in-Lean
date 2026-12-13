import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第八条（节选）　鼓励和支持社会各方参与社会信用体系建设，增强诚信意识，弘扬诚信文化，积极参与诚信教育和信用监督活动，共同提升社会信用水平。
政策表述与事项
-/
def check_8569de9331d4_8 : Rule := ⟨"", [.encourage, .support], .none, "社会各方参与社会信用体系建设，增强诚信意识，弘扬诚信文化，积极参与诚信教育和信用监督活动，共同提升社会信用水平"⟩
theorem rule_8569de9331d4_8 (e : Evidence) (cs : List Claim) :
    review check_8569de9331d4_8 e cs = .matchesText ↔ applies check_8569de9331d4_8 e cs :=
  matches_iff check_8569de9331d4_8 e cs
example : tests check_8569de9331d4_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
