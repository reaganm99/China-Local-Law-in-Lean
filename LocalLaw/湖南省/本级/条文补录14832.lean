import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《湖南省开放型经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b24a5c8d46d65
原文节选
第四十条（节选）　鼓励和支持各地区、各部门结合实际情况，在法治框架内积极探索原创性、差异化的开放型经济促进措施。
政策表述与事项
-/
def check_30369ea3c088_40 : Rule := ⟨"", [.encourage, .support], .none, "各地区、各部门结合实际情况，在法治框架内积极探索原创性、差异化的开放型经济促进措施"⟩
theorem rule_30369ea3c088_40 (e : Evidence) (cs : List Claim) :
    review check_30369ea3c088_40 e cs = .matchesText ↔ applies check_30369ea3c088_40 e cs :=
  matches_iff check_30369ea3c088_40 e cs
example : tests check_30369ea3c088_40 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
