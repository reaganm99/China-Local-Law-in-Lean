import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
原文节选
第二十二条（节选）　支持在本市居住的台湾同胞投资者和合法就业的台湾同胞参与社区公益活动，保障其依法享有社区公共事务的知情权、建议权和参与权。
政策表述与事项
-/
def check_be7c0a20b66a_22 : Rule := ⟨"", [.support], .none, "在本市居住的台湾同胞投资者和合法就业的台湾同胞参与社区公益活动，保障其依法享有社区公共事务的知情权、建议权和参与权"⟩
theorem rule_be7c0a20b66a_22 (e : Evidence) (cs : List Claim) :
    review check_be7c0a20b66a_22 e cs = .matchesText ↔ applies check_be7c0a20b66a_22 e cs :=
  matches_iff check_be7c0a20b66a_22 e cs
example : tests check_be7c0a20b66a_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
