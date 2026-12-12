import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第十条（节选）　倡导适龄健康公民自愿献血。
政策表述与事项
-/
def check_dddb7f1c173c_10 : Rule := ⟨"", [.advocate], .none, "适龄健康公民自愿献血"⟩
theorem rule_dddb7f1c173c_10 (e : Evidence) (cs : List Claim) :
    review check_dddb7f1c173c_10 e cs = .matchesText ↔ applies check_dddb7f1c173c_10 e cs :=
  matches_iff check_dddb7f1c173c_10 e cs
example : tests check_dddb7f1c173c_10 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第二十八条（节选）　鼓励公民、法人和其他组织将收藏的红色文化文献资料、实物，捐赠或者出借给国有收藏研究机构。
政策表述与事项
-/
def check_a2f0d393d55a_28 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织将收藏的红色文化文献资料、实物，捐赠或者出借给国有收藏研究机构"⟩
theorem rule_a2f0d393d55a_28 (e : Evidence) (cs : List Claim) :
    review check_a2f0d393d55a_28 e cs = .matchesText ↔ applies check_a2f0d393d55a_28 e cs :=
  matches_iff check_a2f0d393d55a_28 e cs
example : tests check_a2f0d393d55a_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
