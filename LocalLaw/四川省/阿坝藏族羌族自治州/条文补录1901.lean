import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第二十五条（节选）　自治州倡导和鼓励文艺工作者和科研人员，使用藏语言文字从事文艺创作、科学研究、论文撰写。
政策表述与事项
-/
def check_13bff76714e9_25 : Rule := ⟨"自治州", [.advocate, .encourage], .none, "文艺工作者和科研人员，使用藏语言文字从事文艺创作、科学研究、论文撰写"⟩
theorem rule_13bff76714e9_25 (e : Evidence) (cs : List Claim) :
    review check_13bff76714e9_25 e cs = .matchesText ↔ applies check_13bff76714e9_25 e cs :=
  matches_iff check_13bff76714e9_25 e cs
example : tests check_13bff76714e9_25 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第二十八条（节选）　自治州鼓励和支持藏语言文字与其他民族语言文字互译工作，开展翻译学术活动。
政策表述与事项
-/
def check_13bff76714e9_28 : Rule := ⟨"自治州", [.encourage, .support], .none, "藏语言文字与其他民族语言文字互译工作，开展翻译学术活动"⟩
theorem rule_13bff76714e9_28 (e : Evidence) (cs : List Claim) :
    review check_13bff76714e9_28 e cs = .matchesText ↔ applies check_13bff76714e9_28 e cs :=
  matches_iff check_13bff76714e9_28 e cs
example : tests check_13bff76714e9_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
